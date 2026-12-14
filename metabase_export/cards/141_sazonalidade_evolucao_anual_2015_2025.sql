-- Card ID: 141
-- Name: Sazonalidade — Evolução Anual (2015–2025)
-- Display: table
-- Collection ID: None

WITH opp AS (
  SELECT
    EXTRACT(YEAR FROM COALESCE(registration_from, create_timestamp))::int AS ano,
    COUNT(*) AS oportunidades
  FROM opportunity
  WHERE COALESCE(registration_from, create_timestamp) BETWEEN '2015-01-01' AND '2025-12-31'
  GROUP BY 1
),
reg AS (
  SELECT
    EXTRACT(YEAR FROM COALESCE(sent_timestamp, create_timestamp))::int AS ano,
    COUNT(*) AS inscricoes
  FROM registration
  WHERE COALESCE(sent_timestamp, create_timestamp) BETWEEN '2015-01-01' AND '2025-12-31'
  GROUP BY 1
)
SELECT
  COALESCE(o.ano, r.ano)::text AS ano,
  COALESCE(o.oportunidades, 0) AS oportunidades,
  COALESCE(r.inscricoes, 0) AS inscricoes,
  ROUND(COALESCE(r.inscricoes, 0)::numeric / NULLIF(o.oportunidades, 0), 1) AS media_inscricoes_por_oportunidade
FROM opp o
FULL OUTER JOIN reg r ON r.ano = o.ano
ORDER BY COALESCE(o.ano, r.ano) ASC;
