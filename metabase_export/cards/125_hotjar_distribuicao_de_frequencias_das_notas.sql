-- Card ID: 125
-- Name: Hotjar — Distribuição de Frequências (%) das Notas
-- Display: table
-- Collection ID: None

SELECT
  q1_avaliacao_1a5::text AS nota,
  COUNT(*) AS respostas,
  ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentual
FROM hotjar.respostas_v3
WHERE q1_avaliacao_1a5 IS NOT NULL
GROUP BY q1_avaliacao_1a5
ORDER BY q1_avaliacao_1a5 ASC;
