-- Card ID: 112
-- Name: Hotjar — Resumo Geral (Indicadores)
-- Display: table
-- Collection ID: None

SELECT
  COUNT(*) AS total_respostas,
  ROUND(AVG(q1_avaliacao_1a5)::numeric, 2) AS media_experiencia,
  COUNT(*) FILTER (WHERE q2_comentario IS NOT NULL AND TRIM(q2_comentario) <> '') AS com_relato,
  MIN(data_hora_fortaleza)::date AS inicio,
  MAX(data_hora_fortaleza)::date AS fim
FROM hotjar.respostas_v3;
