-- Card ID: 237
-- Name: Mapa das Inscrições Enviadas por Município do Agente Responsável
-- Display: map
-- Collection ID: 5

SELECT m.cd_geocodm AS ibge, m.nm_municip AS municipio, COUNT(DISTINCT r.id) AS count FROM public.registration r JOIN public.agent a ON a.id=r.agent_id JOIN public.agent_meta am ON am.object_id=a.id AND am.key='geoMunicipio' JOIN public._municipios m ON LOWER(TRIM(am.value))=LOWER(TRIM(m.nm_municip)) WHERE r.sent_timestamp IS NOT NULL GROUP BY 1,2 ORDER BY 3 DESC;
