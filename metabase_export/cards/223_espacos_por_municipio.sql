-- Card ID: 223
-- Name: Espaços por Município
-- Display: row
-- Collection ID: 5

SELECT COALESCE(NULLIF(TRIM(am.value),''),'Não informado') AS municipio, COUNT(DISTINCT s.id) AS count FROM public.space s LEFT JOIN public.space_meta am ON am.object_id=s.id AND am.key='En_Municipio' WHERE s.status>0 GROUP BY 1 ORDER BY 2 DESC LIMIT 20;
