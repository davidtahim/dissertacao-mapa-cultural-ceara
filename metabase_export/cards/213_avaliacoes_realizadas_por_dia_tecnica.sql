-- Card ID: 213
-- Name: Avaliações Realizadas por Dia (Técnica)
-- Display: line
-- Collection ID: 5

SELECT create_timestamp::date AS dia, COUNT(*) AS count FROM public.registration_evaluation WHERE status > 0 GROUP BY 1 ORDER BY 1;
