-- Card ID: 178
-- Name: Mapa de Agentes por Município
-- Display: map
-- Collection ID: 5

SELECT m.cd_geocodm AS ibge, m.nm_municip AS municipio, COUNT(DISTINCT a.id) AS count
FROM public.agent a
JOIN public.agent_meta am ON am.object_id = a.id AND am.key = 'geoMunicipio'
JOIN public._municipios m ON LOWER(TRIM(am.value)) = LOWER(TRIM(m.nm_municip))
WHERE a.status = 1
GROUP BY 1, 2 ORDER BY 3 DESC;
