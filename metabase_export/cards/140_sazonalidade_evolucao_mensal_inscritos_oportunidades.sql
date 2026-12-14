-- Card ID: 140
-- Name: Sazonalidade — Evolução Mensal (Inscritos × Oportunidades)
-- Display: line
-- Collection ID: None

WITH opp AS (
  SELECT
    DATE_TRUNC('month', COALESCE(registration_from, create_timestamp))::date AS mes,
    COUNT(*) AS oportunidades
  FROM opportunity
  WHERE COALESCE(registration_from, create_timestamp) BETWEEN '2015-01-01' AND '2025-12-31'
  GROUP BY 1
),
reg AS (
  SELECT
    DATE_TRUNC('month', COALESCE(sent_timestamp, create_timestamp))::date AS mes,
    COUNT(*) AS inscricoes
  FROM registration
  WHERE COALESCE(sent_timestamp, create_timestamp) BETWEEN '2015-01-01' AND '2025-12-31'
  GROUP BY 1
)
SELECT
  COALESCE(o.mes, r.mes) AS mes,
  COALESCE(o.oportunidades, 0) AS oportunidades,
  COALESCE(r.inscricoes, 0) AS inscricoes
FROM opp o
FULL OUTER JOIN reg r ON r.mes = o.mes
ORDER BY mes ASC;
