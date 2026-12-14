-- Card ID: 233
-- Name: Oportunidades por Município
-- Display: row
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(am.value),''),'Não informado') AS municipio, COUNT(DISTINCT o.id) AS count FROM public.opportunity o LEFT JOIN public.agent a ON a.id=o.agent_id LEFT JOIN public.agent_meta am ON am.object_id=a.id AND am.key='En_Municipio' WHERE o.status>0 GROUP BY 1 ORDER BY 2 DESC LIMIT 20;
