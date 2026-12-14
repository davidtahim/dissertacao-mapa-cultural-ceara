-- Card ID: 114
-- Name: GA4 — Evolução Mensal de Usuários Ativos e Sessões
-- Display: line
-- Collection ID: None

SELECT
  DATE_TRUNC('month', date)::date AS mes,
  SUM(active_users) AS usuarios_ativos,
  SUM(sessions) AS sessoes
FROM ga4.serie_diaria
GROUP BY 1
ORDER BY 1 ASC;
