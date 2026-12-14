-- Card ID: 194
-- Name: Agentes por Comunidades Tradicionais
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(am.value),''),'Não informado') AS comunidade, COUNT(DISTINCT a.id) AS count FROM public.agent a LEFT JOIN public.agent_meta am ON am.object_id=a.id AND am.key='comunidadesTradicional' WHERE a.status=1 GROUP BY 1 ORDER BY 2 DESC;
