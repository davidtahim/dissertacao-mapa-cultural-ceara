-- Card ID: 122
-- Name: Hotjar — Resumo Estatístico (Moda, Mediana e Média complementar)
-- Display: table
-- Collection ID: None

SELECT
  COUNT(*) AS total_respostas,
  COUNT(q1_avaliacao_1a5) AS respostas_com_nota,
  MODE() WITHIN GROUP (ORDER BY q1_avaliacao_1a5) AS moda_experiencia,
  PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY q1_avaliacao_1a5) AS mediana_experiencia,
  ROUND(AVG(q1_avaliacao_1a5)::numeric, 2) AS media_complementar,
  COUNT(*) FILTER (WHERE q2_comentario IS NOT NULL AND TRIM(q2_comentario) <> '') AS com_relato,
  MIN(data_hora_fortaleza)::date AS inicio,
  MAX(data_hora_fortaleza)::date AS fim
FROM hotjar.respostas_v3;
