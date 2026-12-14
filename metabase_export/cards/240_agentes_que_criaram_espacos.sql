-- Card ID: 240
-- Name: Agentes que Criaram Espaços
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(DISTINCT agent_id) AS count FROM public.space WHERE status > 0;
