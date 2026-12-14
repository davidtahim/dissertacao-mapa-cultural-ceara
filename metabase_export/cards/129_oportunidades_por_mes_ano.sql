-- Card ID: 129
-- Name: Oportunidades por Mês/Ano
-- Display: table
-- Collection ID: None

SELECT
  DATE_TRUNC('month', create_timestamp)::date AS mes,
  COUNT(*) AS total_oportunidades
FROM opportunity
GROUP BY 1
ORDER BY 1 ASC;
