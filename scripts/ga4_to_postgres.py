"""Extrai relatórios agregados do Google Analytics 4 (GA4) via Data API v1beta (REST)
e carrega no PostgreSQL local para consumo no Metabase.

Usa apenas bibliotecas puras em Python + requests + psycopg2 (sem dependências
nativas de gRPC ou cryptography/_rust, evitando bloqueios do Controle de Aplicativo).
"""

from __future__ import annotations

import argparse
import base64
import hashlib
import http.server
import json
import os
import secrets
import threading
import time
import urllib.parse
import webbrowser
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Sequence

import psycopg2
import requests
from psycopg2.extras import execute_values

GA4_SCOPE = "https://www.googleapis.com/auth/analytics.readonly"
GOOGLE_AUTH_URL = "https://accounts.google.com/o/oauth2/v2/auth"
GOOGLE_TOKEN_URL = "https://oauth2.googleapis.com/token"
GA4_REPORT_URL = "https://analyticsdata.googleapis.com/v1beta/properties/{property_id}:runReport"


@dataclass(frozen=True)
class ReportSpec:
    """Especificação declarativa de um relatório GA4 e sua tabela destino."""

    table_name: str
    dimensions: tuple[str, ...]
    metrics: tuple[tuple[str, str], ...]  # (api_name, pg_type)


REPORTS: tuple[ReportSpec, ...] = (
    ReportSpec(
        table_name="aquisicao_canais",
        dimensions=("sessionDefaultChannelGroup",),
        metrics=(
            ("totalUsers", "INTEGER"),
            ("newUsers", "INTEGER"),
            ("sessions", "INTEGER"),
            ("engagedSessions", "INTEGER"),
            ("engagementRate", "DOUBLE PRECISION"),
            ("bounceRate", "DOUBLE PRECISION"),
            ("averageSessionDuration", "DOUBLE PRECISION"),
        ),
    ),
    ReportSpec(
        table_name="aquisicao_canais_mensal",
        dimensions=("yearMonth", "sessionDefaultChannelGroup"),
        metrics=(
            ("totalUsers", "INTEGER"),
            ("newUsers", "INTEGER"),
            ("sessions", "INTEGER"),
            ("engagedSessions", "INTEGER"),
        ),
    ),
    ReportSpec(
        table_name="dispositivos_navegadores",
        dimensions=("deviceCategory", "browser", "operatingSystem"),
        metrics=(
            ("activeUsers", "INTEGER"),
            ("sessions", "INTEGER"),
            ("engagedSessions", "INTEGER"),
            ("engagementRate", "DOUBLE PRECISION"),
            ("bounceRate", "DOUBLE PRECISION"),
            ("averageSessionDuration", "DOUBLE PRECISION"),
            ("screenPageViews", "INTEGER"),
        ),
    ),
    ReportSpec(
        table_name="geografia",
        dimensions=("country", "region", "city"),
        metrics=(
            ("activeUsers", "INTEGER"),
            ("newUsers", "INTEGER"),
            ("sessions", "INTEGER"),
            ("engagedSessions", "INTEGER"),
            ("engagementRate", "DOUBLE PRECISION"),
        ),
    ),
    ReportSpec(
        table_name="serie_diaria",
        dimensions=("date",),
        metrics=(
            ("activeUsers", "INTEGER"),
            ("newUsers", "INTEGER"),
            ("sessions", "INTEGER"),
            ("engagedSessions", "INTEGER"),
            ("screenPageViews", "INTEGER"),
            ("averageSessionDuration", "DOUBLE PRECISION"),
        ),
    ),
)


def load_dotenv(env_path: Path) -> None:
    """Carrega variáveis simples KEY=VALUE de um arquivo .env sem sobrescrever o ambiente."""
    if not env_path.is_file():
        return
    for raw_line in env_path.read_text(encoding="utf-8").splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        os.environ.setdefault(key.strip(), value.strip().strip('"').strip("'"))


def load_oauth_client_config(secret_path: Path) -> dict[str, str]:
    """Lê client_id, client_secret e token_uri de um JSON OAuth Desktop do Google Cloud."""
    data = json.loads(secret_path.read_text(encoding="utf-8"))
    cfg = data.get("installed") or data.get("web")
    if not cfg or "client_id" not in cfg or "client_secret" not in cfg:
        raise SystemExit(
            f"Erro: '{secret_path}' não parece ser um JSON válido de Cliente OAuth 2.0."
        )
    return {
        "client_id": cfg["client_id"],
        "client_secret": cfg["client_secret"],
        "token_uri": cfg.get("token_uri", GOOGLE_TOKEN_URL),
    }


def _generate_pkce_pair() -> tuple[str, str]:
    """Gera par (code_verifier, code_challenge) PKCE S256."""
    verifier = secrets.token_urlsafe(64)
    digest = hashlib.sha256(verifier.encode("ascii")).digest()
    challenge = base64.urlsafe_b64encode(digest).decode("ascii").rstrip("=")
    return verifier, challenge


def _run_local_oauth_flow(client_cfg: dict[str, str]) -> dict[str, Any]:
    """Executa fluxo OAuth 2.0 Installed App via servidor HTTP local e navegador."""
    result: dict[str, str | None] = {"code": None, "error": None, "state": None}
    expected_state = secrets.token_urlsafe(24)
    verifier, challenge = _generate_pkce_pair()
    done_event = threading.Event()

    class CallbackHandler(http.server.BaseHTTPRequestHandler):
        def do_GET(self) -> None:  # noqa: N802
            parsed = urllib.parse.urlparse(self.path)
            qs = urllib.parse.parse_qs(parsed.query)
            result["code"] = (qs.get("code") or [None])[0]
            result["error"] = (qs.get("error") or [None])[0]
            result["state"] = (qs.get("state") or [None])[0]

            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.end_headers()
            if result["error"]:
                msg = f"<h2>Erro na autorização: {result['error']}</h2><p>Você pode fechar esta aba.</p>"
            else:
                msg = "<h2>Autorização concluída!</h2><p>Pode fechar esta aba e voltar ao terminal.</p>"
            self.wfile.write(msg.encode("utf-8"))
            done_event.set()

        def log_message(self, format: str, *args: object) -> None:  # noqa: A002
            return

    server = http.server.HTTPServer(("127.0.0.1", 0), CallbackHandler)
    port = server.server_address[1]
    redirect_uri = f"http://127.0.0.1:{port}/"

    params = {
        "client_id": client_cfg["client_id"],
        "redirect_uri": redirect_uri,
        "response_type": "code",
        "scope": GA4_SCOPE,
        "state": expected_state,
        "code_challenge": challenge,
        "code_challenge_method": "S256",
        "access_type": "offline",
        "prompt": "consent",
    }
    auth_url = f"{GOOGLE_AUTH_URL}?{urllib.parse.urlencode(params)}"

    thread = threading.Thread(target=server.handle_request, daemon=True)
    thread.start()

    print("Abrindo o navegador para autorizar acesso somente leitura ao GA4...")
    print(f"Se não abrir automaticamente, acesse:\n{auth_url}\n")
    webbrowser.open(auth_url)

    if not done_event.wait(timeout=300):
        server.server_close()
        raise SystemExit("Tempo esgotado aguardando autorização OAuth no navegador.")
    server.server_close()

    if result["error"]:
        raise SystemExit(f"Autorização OAuth recusada/erro: {result['error']}")
    if result["state"] != expected_state or not result["code"]:
        raise SystemExit("Falha na validação do retorno OAuth (state/code inválido).")

    resp = requests.post(
        client_cfg["token_uri"],
        data={
            "client_id": client_cfg["client_id"],
            "client_secret": client_cfg["client_secret"],
            "code": result["code"],
            "code_verifier": verifier,
            "grant_type": "authorization_code",
            "redirect_uri": redirect_uri,
        },
        timeout=30,
    )
    resp.raise_for_status()
    token_data = resp.json()
    token_data["expires_at"] = time.time() + int(token_data.get("expires_in", 3600))
    return token_data


def get_access_token(secret_path: Path, token_path: Path) -> str:
    """Obtém access_token válido a partir do cache local, refresh token ou novo login."""
    client_cfg = load_oauth_client_config(secret_path)
    token_data: dict[str, Any] | None = None

    if token_path.is_file():
        token_data = json.loads(token_path.read_text(encoding="utf-8"))

    if token_data and float(token_data.get("expires_at", 0)) > time.time() + 60:
        return str(token_data["access_token"])

    if token_data and token_data.get("refresh_token"):
        resp = requests.post(
            client_cfg["token_uri"],
            data={
                "client_id": client_cfg["client_id"],
                "client_secret": client_cfg["client_secret"],
                "refresh_token": token_data["refresh_token"],
                "grant_type": "refresh_token",
            },
            timeout=30,
        )
        if resp.ok:
            refreshed = resp.json()
            token_data["access_token"] = refreshed["access_token"]
            token_data["expires_at"] = time.time() + int(refreshed.get("expires_in", 3600))
            token_path.parent.mkdir(parents=True, exist_ok=True)
            token_path.write_text(json.dumps(token_data, indent=2), encoding="utf-8")
            return str(token_data["access_token"])

    token_data = _run_local_oauth_flow(client_cfg)
    token_path.parent.mkdir(parents=True, exist_ok=True)
    token_path.write_text(json.dumps(token_data, indent=2), encoding="utf-8")
    return str(token_data["access_token"])


def to_snake_case(camel: str) -> str:
    """Converte nomes camelCase da API do GA4 para snake_case no PostgreSQL."""
    chars: list[str] = []
    for ch in camel:
        chars.append("_" + ch.lower() if ch.isupper() else ch)
    return "".join(chars).lstrip("_")


def parse_metric_value(raw: str, pg_type: str) -> int | float:
    """Converte o valor textual retornado pela GA4 API para o tipo numérico alvo."""
    if pg_type == "INTEGER":
        return int(float(raw or 0))
    return float(raw or 0.0)


def fetch_ga4_report(
    access_token: str,
    property_id: str,
    spec: ReportSpec,
    start_date: str,
    end_date: str,
    page_size: int = 100_000,
) -> list[tuple[object, ...]]:
    """Executa a consulta paginada na GA4 Data API v1beta (REST) e converte as linhas."""
    url = GA4_REPORT_URL.format(property_id=property_id)
    headers = {"Authorization": f"Bearer {access_token}"}
    rows: list[tuple[object, ...]] = []
    offset = 0

    while True:
        payload = {
            "dimensions": [{"name": d} for d in spec.dimensions],
            "metrics": [{"name": m} for m, _ in spec.metrics],
            "dateRanges": [{"startDate": start_date, "endDate": end_date}],
            "limit": page_size,
            "offset": offset,
        }
        resp = requests.post(url, headers=headers, json=payload, timeout=60)
        if not resp.ok:
            raise SystemExit(
                f"Erro na GA4 Data API ({resp.status_code}): {resp.text}"
            )
        data = resp.json()
        raw_rows = data.get("rows") or []
        if not raw_rows:
            break

        for row in raw_rows:
            dim_vals = []
            for name, v in zip(spec.dimensions, row.dimension_values if hasattr(row, "dimension_values") else row.get("dimensionValues", [])):
                raw_v = v["value"] if isinstance(v, dict) else v.value
                if name == "date":
                    dim_vals.append(datetime.strptime(raw_v, "%Y%m%d").date())
                elif name == "yearMonth":
                    dim_vals.append(datetime.strptime(raw_v + "01", "%Y%m%d").date())
                else:
                    dim_vals.append(raw_v)
            met_vals = [
                parse_metric_value(v["value"], pg_type)
                for (_, pg_type), v in zip(spec.metrics, row.get("metricValues", []))
            ]
            rows.append((*dim_vals, *met_vals))

        if len(raw_rows) < page_size:
            break
        offset += page_size

    return rows


def save_report_to_postgres(
    conn: psycopg2.extensions.connection,
    schema: str,
    spec: ReportSpec,
    rows: Sequence[tuple[object, ...]],
    start_date: str,
    end_date: str,
    extracted_at: datetime,
) -> None:
    """Recria a tabela no PostgreSQL e insere os registros extraídos em transação única."""
    dim_cols = [
        (to_snake_case(d), "DATE" if d in ("date", "yearMonth") else "TEXT")
        for d in spec.dimensions
    ]
    met_cols = [(to_snake_case(m), pg_type) for m, pg_type in spec.metrics]
    meta_cols = [
        ("periodo_inicio", "DATE"),
        ("periodo_fim", "DATE"),
        ("extraido_em", "TIMESTAMPTZ"),
    ]
    all_cols = dim_cols + met_cols + meta_cols

    col_defs = ", ".join(f"{name} {dtype}" for name, dtype in all_cols)
    col_names = ", ".join(name for name, _ in all_cols)
    full_table = f"{schema}.{spec.table_name}"

    enriched_rows = [(*r, start_date, end_date, extracted_at) for r in rows]

    with conn.cursor() as cur:
        cur.execute(f"CREATE SCHEMA IF NOT EXISTS {schema};")
        cur.execute(f"DROP TABLE IF EXISTS {full_table};")
        cur.execute(f"CREATE TABLE {full_table} ({col_defs});")
        if enriched_rows:
            execute_values(
                cur,
                f"INSERT INTO {full_table} ({col_names}) VALUES %s",
                enriched_rows,
                page_size=1000,
            )


def build_arg_parser() -> argparse.ArgumentParser:
    """Define os argumentos opcionais de linha de comando."""
    parser = argparse.ArgumentParser(
        description="Extrai dados do GA4 (via OAuth 2.0 REST) para o PostgreSQL local do Metabase."
    )
    parser.add_argument("--property-id", default=None, help="ID numérico da propriedade GA4.")
    parser.add_argument("--client-secret", default=None, help="Caminho para o client_secret.json (OAuth 2.0).")
    parser.add_argument("--token-file", default=None, help="Caminho para salvar/ler o token OAuth (token_ga4.json).")
    parser.add_argument("--start-date", default=None, help="Data inicial (YYYY-MM-DD).")
    parser.add_argument("--end-date", default=None, help="Data final (YYYY-MM-DD).")
    parser.add_argument("--schema", default="ga4", help="Schema de destino no PostgreSQL (padrão: ga4).")
    return parser


def resolve_client_secret(raw_path: str | None) -> Path:
    """Resolve o caminho do client_secret.json (aceitando também .json.json ou Downloads)."""
    candidates: list[Path] = []
    if raw_path:
        p = Path(raw_path)
        candidates.extend([p, Path(str(p) + ".json")])
    candidates.extend([
        Path(r"c:\Dissertacao_David_Exportacao\ga4_credentials\client_secret.json"),
        Path.home() / "Downloads" / "ga4_credentials" / "client_secret.json",
        Path.home() / "Downloads" / "ga4_credentials" / "client_secret.json.json",
    ])
    for cand in candidates:
        if cand.is_file():
            return cand
    raise SystemExit(
        "Erro: client_secret.json não encontrado. Informe GA4_OAUTH_CLIENT_SECRET no .env ou --client-secret."
    )


def main() -> None:
    root_dir = Path(__file__).resolve().parent.parent
    load_dotenv(root_dir / ".env")

    args = build_arg_parser().parse_args()
    property_id = args.property_id or os.getenv("GA4_PROPERTY_ID")
    secret_path = resolve_client_secret(
        args.client_secret or os.getenv("GA4_OAUTH_CLIENT_SECRET")
    )
    token_path = Path(
        args.token_file
        or os.getenv("GA4_OAUTH_TOKEN")
        or secret_path.with_name("token_ga4.json")
    )
    start_date = args.start_date or os.getenv("GA4_START_DATE", "2024-02-01")
    end_date = args.end_date or os.getenv("GA4_END_DATE", "2026-02-28")

    if not property_id:
        raise SystemExit("Erro: defina GA4_PROPERTY_ID no .env ou passe --property-id.")

    access_token = get_access_token(secret_path, token_path)

    conn = psycopg2.connect(
        host=os.getenv("PG_HOST", "localhost"),
        port=int(os.getenv("PG_PORT", "5432")),
        dbname=os.getenv("PG_DB", "mapas"),
        user=os.getenv("PG_USER", "mapas"),
        password=os.getenv("PG_PASSWORD", "mapas"),
    )

    extracted_at = datetime.now(timezone.utc)
    try:
        for spec in REPORTS:
            print(f"Extraindo '{spec.table_name}' ({start_date} a {end_date})...")
            rows = fetch_ga4_report(access_token, property_id, spec, start_date, end_date)
            save_report_to_postgres(
                conn, args.schema, spec, rows, start_date, end_date, extracted_at
            )
            print(f"  -> {len(rows)} registros gravados em {args.schema}.{spec.table_name}")
        conn.commit()
        print("Carga concluída com sucesso. Sincronize o banco no Metabase.")
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


if __name__ == "__main__":
    main()
