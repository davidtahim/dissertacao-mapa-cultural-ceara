-- Card ID: 230
-- Name: Mapa de Publicação de Eventos
-- Display: map
-- Collection ID: 5

SELECT m.cd_geocodm AS ibge, m.nm_municip AS municipio, COUNT(DISTINCT e.id) AS count FROM public.event e JOIN public.event_occurrence eo ON eo.event_id=e.id JOIN public.space_meta sm ON sm.object_id=eo.space_id AND sm.key='geoMunicipio' JOIN public._municipios m ON LOWER(TRIM(sm.value))=LOWER(TRIM(m.nm_municip)) WHERE e.status>0 GROUP BY 1,2 ORDER BY 3 DESC;
