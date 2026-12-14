-- Card ID: 241
-- Name: Agentes que Publicaram Eventos
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(DISTINCT agent_id) AS count FROM public.event WHERE status > 0;
