-- Card ID: 173
-- Name: Usuários em Fortaleza por Bairro
-- Display: pie
-- Collection ID: 5

-- Bairros de Fortaleza (En_Municipio = 'fortaleza') dentro do universo LGPD ativo que totaliza 31.325
-- Cutoff correto para fechar fev/2026: u.create_timestamp < '2026-03-01 00:00:00'
-- (inclui TODO o dia 28/02/2026)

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
usuarios_fortaleza AS (
SELECT DISTINCT a.user_id
FROM agent a
JOIN usuarios_lgpd_ativos ul ON ul.user_id = a.user_id
JOIN agent_meta municipio
ON municipio.object_id = a.id
AND municipio.key = 'En_Municipio'
WHERE a.user_id IS NOT NULL
AND municipio.value IS NOT NULL
AND municipio.value <> ''
AND LOWER(TRIM(municipio.value)) = 'fortaleza'
),
bairro_por_usuario AS (
SELECT
uf.user_id,
COALESCE(
NULLIF(MAX(CASE WHEN am.key = 'En_Bairro' THEN am.value END), ''),
NULLIF(MAX(CASE WHEN am.key = 'geoBairro' THEN am.value END), ''),
NULLIF(MAX(CASE WHEN am.key = 'geoSbr_bairro' THEN am.value END), ''),
'Sem bairro'
) AS bairro
FROM usuarios_fortaleza uf
LEFT JOIN agent a
ON a.user_id = uf.user_id
LEFT JOIN agent_meta am
ON am.object_id = a.id
AND am.key IN ('En_Bairro', 'geoBairro', 'geoSbr_bairro')
AND am.value IS NOT NULL
AND am.value <> ''
GROUP BY uf.user_id
)
SELECT bairro, COUNT(*) AS count
FROM bairro_por_usuario
GROUP BY bairro
ORDER BY count DESC, bairro ASC;
