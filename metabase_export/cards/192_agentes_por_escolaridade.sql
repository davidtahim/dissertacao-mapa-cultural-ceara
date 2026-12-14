-- Card ID: 192
-- Name: Agentes por Escolaridade
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(am.value),''),'Não informado') AS escolaridade, COUNT(DISTINCT a.id) AS count FROM public.agent a LEFT JOIN public.agent_meta am ON am.object_id=a.id AND am.key='escolaridade' WHERE a.status=1 GROUP BY 1 ORDER BY 2 DESC;
