-- Card ID: 110
-- Name: Hotjar — Evolução Mensal das Respostas
-- Display: line
-- Collection ID: None

SELECT
  DATE_TRUNC('month', data_hora_fortaleza)::date AS mes,
  COUNT(*) AS total_respostas,
  ROUND(AVG(q1_avaliacao_1a5)::numeric, 2) AS nota_media
FROM hotjar.respostas_v3
WHERE data_hora_fortaleza IS NOT NULL
GROUP BY 1
ORDER BY 1 ASC;
