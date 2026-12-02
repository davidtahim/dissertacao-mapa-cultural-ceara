# Atividades do Projeto — Dissertação Mapa Cultural do Ceará

Atualizado em: 02/12/2026

---

## 1. Status da Versão Final da Dissertação (`Dissertação Mapa 020925 rev 02 dez.docx`)

### Concluído
- [x] Revisão conceitual (**acesso** ao fomento vs. **participação deliberativa**), atualização de Resumo/Abstract, Capítulos 1, 2, 3, 4 e 6 (Considerações Finais).
- [x] Correção histórica nacional e estadual (SPHAN/1937, Lei do Audiovisual/1993, Virgílio Távora/1966, Violeta Arraes/Tasso Jereissati 1987–1991, Lei Jereissati 12.464/1995 e Paulo Linhares 1995–1998), remoção de duplicação e atualização visual das **Figuras 2 e 3**.
- [x] Ampliação das citações e referências ABNT de **Alexandre Barbalho** (`2005`, `2007`, `2014`, `2016`, `2018`) e legislação citada.
- [x] Detalhamento técnico da extração SQL/LGPD (`usr`, `user_meta`, `agent`, `31.325` usuários) e reconciliação da ocorrência residual `31.250` → `31.325`.
- [x] Criação da nova **Seção 4.4** (*Framework de Indicadores para Tomada de Decisão Baseada em Dados* e *Limitações do Metabase / Verdade Real na Lei nº 18.012/2022*).
- [x] Inclusão de *onboarding* nas recomendações e substituição da agenda econométrica por estudos qualitativos diretos.
- [x] Upload para edição online no Google Docs (`Dissertação Mapa 020925 rev 02 dez`).

### Pendências Finais de Formatação e Entrega
- [ ] Atualizar os campos do **Sumário** e das **Listas** no Word/Google Docs para recalcular a numeração de páginas (incluindo subseções `4.4.1` e `4.4.2`).
- [ ] Conferir visualmente a nitidez/resolução dos gráficos do Metabase no Capítulo 4.
- [ ] Gerar e inserir a **Ficha Catalográfica** no sistema *Catalog!* da UFC.
- [ ] Submeter à validação final do orientador (Prof. Dr. José Carlos Lázaro da Silva Filho), colher assinaturas na Folha de Aprovação e protocolar o PDF definitivo no PPAC/MPAC.

---

## 2. Nova Atividade — Conexão ao Google Analytics 4 (GA4) para Extração de Dados e Integração ao Metabase

> **Observação arquitetural:** O Metabase (`metabase/metabase:latest` no `docker-compose.yml`) **não possui conector nativo direto para o Google Analytics 4 (GA4)** (o conector legado existente em versões antigas era apenas para o descontinuado *Universal Analytics*). Para analisar dados do GA4 dentro do Metabase local, a integração deve passar por um banco suportado pelo Metabase (**PostgreSQL local** ou **Google BigQuery**).

### Opção A — Recomendada para Série Histórica Retroativa (GA4 Data API → PostgreSQL Local → Metabase)
Ideal para buscar dados já passados (ex.: `01/02/2024` a `28/02/2026`) e cruzá-los com os dados do Mapa Cultural no PostgreSQL do `docker-compose.yml`:

- [x] **Passo 1 — Confirmar acesso e ID da propriedade GA4:**
  - Conta (`Account ID`): `91967446` (`Mapa Cultural do Ceará`)
  - Propriedade (`GA4_PROPERTY_ID`): **`383733847`** (`Mapa Cultural do Ceará - GA4`)
  - Fluxo web (`Measurement ID`): `G-MNTRB98G6M`
- [x] **Passo 2 — Configurar projeto e credencial OAuth 2.0 no Google Cloud (`dissertacao-mapa-ga4`):**
  1. Projeto `dissertacao-mapa-ga4` criado na conta `david.tahim@secult.ce.gov.br` com **Google Analytics Data API** (`analyticsdata.googleapis.com`) ativada.
  2. Cliente OAuth 2.0 (`Cliente de computador 1`, tipo *Computador*) criado no Google Auth Platform.
  3. Baixar o JSON do cliente OAuth (`Fazer o download do JSON`) e salvar em `c:\Dissertacao_David_Exportacao\ga4_credentials\client_secret.json`.
- [x] **Passo 3 — Extrair métricas/dimensões e carregar no PostgreSQL (`scripts/ga4_to_postgres.py`):**
  1. `.env` configurado com `GA4_PROPERTY_ID=383733847` e `PG_DB=mapasculturais`.
  2. Carga executada com sucesso em `mapasculturais.ga4` (`aquisicao_canais`, `aquisicao_canais_mensal`, `dispositivos_navegadores`, `geografia` e `serie_diaria` — série completa `2023-06-01` a `2026-12-02`).
- [x] **Passo 4 — Visualizar no Metabase local:**
  1. Esquema `ga4` sincronizado nos bancos **Mapa10** e **Mapas Mirror** (`http://localhost:3000`).
  2. Cartão salvo (com linha temporal completa `jun/2023`–`nov/2026` e filtros opcionais de data `mes_inicio` / `mes_fim`): **`Gráfico 9 – Aquisição de usuários e canais de acesso, 2026 (GA4)`** (`http://localhost:3000/question/107-grafico-9-aquisicao-de-usuarios-e-canais-de-acesso-2026-ga4`).

### Opção B — Padrão Nativo Contínuo para Eventos Futuros (GA4 → BigQuery → Metabase)
*Atenção: a vinculação nativa só envia eventos a partir do momento em que é ativada (não exporta histórico retroativo).*
- [ ] No GA4, ir em **Administrador → Vinculações de produtos → Vinculações do BigQuery** e conectar a um projeto Google Cloud com BigQuery ativo (exportação diária gratuita dentro da cota sandbox/free tier).
- [ ] No Metabase, ir em **Admin → Databases → Add a database**, escolher **Google BigQuery** e autenticar com a chave JSON da Service Account com permissão de leitura no dataset `analytics_<PROPERTY_ID>`.

### Opção C — Alternativa Rápida sem API (Exportação Manual CSV → Metabase / PostgreSQL)
- [ ] No painel web do GA4, selecionar o período desejado em **Relatórios → Aquisição / Tecnologia / Dados demográficos** e usar **Compartilhar este relatório → Fazer download do arquivo → Fazer download do CSV**.
- [ ] Subir o CSV diretamente no Metabase (se o upload de CSV para PostgreSQL estiver habilitado em *Admin → Settings → Uploads*) ou importar o CSV para uma tabela no PostgreSQL local.
