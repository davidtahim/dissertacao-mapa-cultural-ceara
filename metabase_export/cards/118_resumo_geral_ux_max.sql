-- Card ID: 118
-- Name: Resumo Geral UX (MAX)
-- Display: table
-- Collection ID: None

SELECT
  COUNT(*) AS total_respostas,
  ROUND(AVG(q1_avaliacao_1a5)::numeric, 2) AS media_experiencia,
  COUNT(*) FILTER (WHERE q2_comentario IS NOT NULL AND TRIM(q2_comentario) <> '') AS com_relato,
  ROUND(100.0 * COUNT(*) FILTER (WHERE q2_comentario IS NOT NULL AND TRIM(q2_comentario) <> '') / NULLIF(COUNT(*), 0), 1) AS pct_com_relato
FROM hotjar.respostas_v3;
