-- Card ID: 185
-- Name: Tipo
-- Display: row
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(pm.value), ''), 'Não informado') AS tipo_projeto, COUNT(DISTINCT p.id) AS count
FROM public.project p
LEFT JOIN public.project_meta pm ON pm.object_id = p.id AND pm.key = 'type'
WHERE p.status > 0
GROUP BY 1 ORDER BY 2 DESC LIMIT 15;
