-- Card ID: 231
-- Name: Eventos Verificados
-- Display: pie
-- Collection ID: 5

SELECT CASE WHEN is_verified THEN 'Verificado' ELSE 'Não verificado' END AS verificado, COUNT(*) AS count FROM public.event WHERE status>0 GROUP BY 1 ORDER BY 2 DESC;
