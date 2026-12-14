-- Card ID: 195
-- Name: Pessoas com Deficiência
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(am.value),''),'Não informado') AS pcd, COUNT(DISTINCT a.id) AS count FROM public.agent a LEFT JOIN public.agent_meta am ON am.object_id=a.id AND am.key='possuiDeficiencia' WHERE a.status=1 GROUP BY 1 ORDER BY 2 DESC;
