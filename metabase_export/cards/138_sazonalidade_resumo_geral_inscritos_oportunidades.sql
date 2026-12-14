-- Card ID: 138
-- Name: Sazonalidade — Resumo Geral (Inscritos × Oportunidades)
-- Display: table
-- Collection ID: None

SELECT
  (SELECT COUNT(*) FROM registration) AS total_inscricoes,
  (SELECT COUNT(*) FROM registration WHERE sent_timestamp IS NOT NULL) AS inscricoes_enviadas,
  (SELECT COUNT(*) FROM opportunity) AS total_oportunidades,
  (SELECT MIN(create_timestamp)::date FROM opportunity) AS inicio_serie,
  (SELECT MAX(create_timestamp)::date FROM registration) AS fim_serie;
