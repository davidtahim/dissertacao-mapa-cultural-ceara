-- Card ID: 117
-- Name: GA4 — Top 10 Cidades por Usuários Ativos
-- Display: row
-- Collection ID: None

SELECT
  city AS cidade,
  SUM(active_users) AS usuarios_ativos,
  SUM(sessions) AS sessoes
FROM ga4.geografia
WHERE city IS NOT NULL AND TRIM(city) <> '' AND city <> '(not set)'
GROUP BY 1
ORDER BY usuarios_ativos DESC
LIMIT 10;
