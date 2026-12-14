-- Card ID: 130
-- Name: Inscrições por Mês/Ano
-- Display: table
-- Collection ID: None

SELECT
  DATE_TRUNC('month', create_timestamp)::date AS mes,
  COUNT(*) AS total_inscricoes
FROM registration
GROUP BY 1
ORDER BY 1 ASC;
