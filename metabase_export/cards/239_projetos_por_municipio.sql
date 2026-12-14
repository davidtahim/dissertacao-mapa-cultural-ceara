-- Card ID: 239
-- Name: Projetos por Município
-- Display: row
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(am.value),''),'Não informado') AS municipio, COUNT(DISTINCT p.id) AS count FROM public.project p LEFT JOIN public.agent a ON a.id=p.agent_id LEFT JOIN public.agent_meta am ON am.object_id=a.id AND am.key='En_Municipio' WHERE p.status>0 GROUP BY 1 ORDER BY 2 DESC LIMIT 20;
