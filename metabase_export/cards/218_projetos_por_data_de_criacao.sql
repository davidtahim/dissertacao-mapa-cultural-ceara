-- Card ID: 218
-- Name: Projetos por Data de Criação
-- Display: line
-- Collection ID: 5

SELECT DATE_TRUNC('month', create_timestamp)::date AS mes, COUNT(*) AS count FROM public.project WHERE status>0 GROUP BY 1 ORDER BY 1;
