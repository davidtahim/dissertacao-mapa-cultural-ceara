-- Card ID: 238
-- Name: Agentes que Criaram Projetos
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(DISTINCT agent_id) AS count FROM public.project WHERE status > 0;
