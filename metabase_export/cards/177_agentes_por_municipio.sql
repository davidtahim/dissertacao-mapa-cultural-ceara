-- Card ID: 177
-- Name: Agentes por Município
-- Display: row
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(am.value), ''), 'Não informado') AS municipio, COUNT(DISTINCT a.id) AS count
FROM public.agent a
LEFT JOIN public.agent_meta am ON am.object_id = a.id AND am.key = 'En_Municipio'
WHERE a.status = 1
GROUP BY 1 ORDER BY 2 DESC LIMIT 20;
