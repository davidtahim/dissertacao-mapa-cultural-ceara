-- Card ID: 191
-- Name: Agentes Verificados
-- Display: pie
-- Collection ID: 5

SELECT CASE WHEN is_verified THEN 'Verificado' ELSE 'Não verificado' END AS verificado, COUNT(*) AS count FROM public.agent WHERE status = 1 GROUP BY 1 ORDER BY 2 DESC;
