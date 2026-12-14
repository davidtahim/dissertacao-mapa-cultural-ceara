-- Card ID: 126
-- Name: Hotjar — Moda e Mediana por Ano
-- Display: table
-- Collection ID: None

SELECT
  EXTRACT(YEAR FROM data)::int AS ano,
  COUNT(*) AS total_respostas,
  MODE() WITHIN GROUP (ORDER BY q1_avaliacao_1a5) AS moda_experiencia,
  PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY q1_avaliacao_1a5) AS mediana_experiencia,
  ROUND(AVG(q1_avaliacao_1a5)::numeric, 2) AS media_complementar
FROM hotjar.respostas_v3
WHERE q1_avaliacao_1a5 IS NOT NULL
GROUP BY EXTRACT(YEAR FROM data)
ORDER BY ano ASC;
