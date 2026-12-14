-- Card ID: 169
-- Name: Usuários Ativos por Região Cariri
-- Display: row
-- Collection ID: 5

WITH usuarios_lgpd_ativos AS (
SELECT u.id AS user_id
FROM usr u
WHERE u.create_timestamp <= TIMESTAMP '2026-02-28 00:00:00'
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsOfUsage')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_privacyPolicy')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsUse')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'accountIsActive' AND um.value = '1')
),
municipio_por_usuario AS (
SELECT
ul.user_id,
NULLIF(MAX(CASE WHEN am.key = 'geoMunicipio' THEN am.value END), '') AS nomemunicipio
FROM usuarios_lgpd_ativos ul
LEFT JOIN agent a ON a.user_id = ul.user_id
LEFT JOIN agent_meta am
ON am.object_id = a.id
AND am.key = 'geoMunicipio'
GROUP BY ul.user_id
),
municipio_normalizado AS (
SELECT
user_id,
INITCAP(LOWER(TRIM(nomemunicipio))) AS municipio_norm
FROM municipio_por_usuario
WHERE nomemunicipio IS NOT NULL
),
cariri_nomes AS (
SELECT unnest(ARRAY[
'Abaiara','Altaneira','Antonina do Norte','Araripe','Assaré','Aurora','Barbalha','Barro','Brejo Santo',
'Campos Sales','Caririaçu','Crato','Farias Brito','Granjeiro','Jardim','Jati','Juazeiro do Norte',
'Mauriti','Milagres','Missão Velha','Nova Olinda','Penaforte','Porteiras','Potengi','Salitre',
'Santana do Cariri','Tarrafas'
]) AS municipio_norm
)
SELECT
mn.municipio_norm AS municipio,
COUNT(*) AS count
FROM municipio_normalizado mn
JOIN cariri_nomes c
ON c.municipio_norm = mn.municipio_norm
GROUP BY mn.municipio_norm
ORDER BY count DESC, municipio ASC;
