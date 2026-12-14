-- Card ID: 236
-- Name: Inscrições Enviadas por Município
-- Display: row
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(am.value),''),'Não informado') AS municipio, COUNT(DISTINCT r.id) AS count FROM public.registration r JOIN public.agent a ON a.id=r.agent_id LEFT JOIN public.agent_meta am ON am.object_id=a.id AND am.key='En_Municipio' WHERE r.sent_timestamp IS NOT NULL GROUP BY 1 ORDER BY 2 DESC LIMIT 20;
