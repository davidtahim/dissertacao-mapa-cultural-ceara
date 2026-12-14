-- Card ID: 229
-- Name: Eventos por Município do Espaço de Publicação
-- Display: row
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(sm.value),''),'Não informado') AS municipio, COUNT(DISTINCT e.id) AS count FROM public.event e LEFT JOIN public.event_occurrence eo ON eo.event_id=e.id LEFT JOIN public.space_meta sm ON sm.object_id=eo.space_id AND sm.key='En_Municipio' WHERE e.status>0 GROUP BY 1 ORDER BY 2 DESC LIMIT 20;
