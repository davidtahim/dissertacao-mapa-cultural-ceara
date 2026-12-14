-- Card ID: 197
-- Name: Cronologia dos Agentes Culturais
-- Display: line
-- Collection ID: 5

SELECT DATE_TRUNC('month', create_timestamp)::date AS mes, COUNT(*) AS count FROM public.agent WHERE status=1 GROUP BY 1 ORDER BY 1;
