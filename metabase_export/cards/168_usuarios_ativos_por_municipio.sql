-- Card ID: 168
-- Name: Usuários Ativos por Município
-- Display: scalar
-- Collection ID: 5

-- Distribuição por código do município (public._municipios.cd_geocodm)
-- baseado em agent_meta.key = 'geoMunicipio'
-- Usando o universo LGPD ativo que totaliza 31.325 (cutoff até fev/2026, inclui 28/02 inteiro)

WITH usuarios_lgpd_ativos AS (
SELECT DISTINCT u.id AS user_id
FROM usr u
JOIN user_meta um1
ON um1.object_id = u.id AND um1.key = 'lgpd_termsOfUsage'
JOIN user_meta um2
ON um2.object_id = u.id AND um2.key = 'lgpd_privacyPolicy'
JOIN user_meta um3
ON um3.object_id = u.id AND um3.key = 'lgpd_termsUse'
JOIN user_meta um4
ON um4.object_id = u.id AND um4.key = 'accountIsActive' AND um4.value = '1'
WHERE u.create_timestamp < TIMESTAMP '2026-03-01 00:00:00'
),
municipio_por_usuario AS (
-- 1 município por usuário LGPD ativo (pega do geoMunicipio em qualquer agente do usuário)
SELECT
ul.user_id,
NULLIF(MAX(CASE WHEN am.key = 'geoMunicipio' THEN am.value END), '') AS nomemunicípio
FROM usuarios_lgpd_ativos ul
LEFT JOIN agent a
ON a.user_id = ul.user_id
LEFT JOIN agent_meta am
ON am.object_id = a.id
AND am.key = 'geoMunicipio'
GROUP BY ul.user_id
)
SELECT
mgeo.cd_geocodm AS "Municipios - geomunicipio__cd_geocodm",
COUNT(*) AS "count"
FROM municipio_por_usuario mp
LEFT JOIN public._municipios mgeo
ON mp.nomemunicípio = mgeo.nm_municip
WHERE mp.nomemunicípio IS NOT NULL
GROUP BY mgeo.cd_geocodm
ORDER BY mgeo.cd_geocodm ASC;
