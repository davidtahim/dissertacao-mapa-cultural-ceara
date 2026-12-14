-- Card ID: 234
-- Name: Mapa Oportunidades por Município do Agente de Criação
-- Display: map
-- Collection ID: 5

SELECT m.cd_geocodm AS ibge, m.nm_municip AS municipio, COUNT(DISTINCT o.id) AS count FROM public.opportunity o JOIN public.agent a ON a.id=o.agent_id JOIN public.agent_meta am ON am.object_id=a.id AND am.key='geoMunicipio' JOIN public._municipios m ON LOWER(TRIM(am.value))=LOWER(TRIM(m.nm_municip)) WHERE o.status>0 GROUP BY 1,2 ORDER BY 3 DESC;
