-- Card ID: 174
-- Name: Usuários por Bairro
-- Display: pie
-- Collection ID: 5

WITH usuarios_lgpd_ativos AS (
SELECT u.id AS user_id
FROM usr u
WHERE EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsOfUsage')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_privacyPolicy')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsUse')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'accountIsActive' AND um.value = '1')
),
usuarios_por_bairro AS (
SELECT
a.user_id,
NULLIF(TRIM(bairro.value), '') AS bairro
FROM agent a
JOIN usuarios_lgpd_ativos ul
ON ul.user_id = a.user_id
JOIN agent_meta municipio
ON municipio.object_id = a.id
AND municipio.key = 'En_Municipio'
AND LOWER(TRIM(municipio.value)) = 'fortaleza'
JOIN agent_meta bairro
ON bairro.object_id = a.id
AND bairro.key = 'En_Bairro'
JOIN term_relation tr
ON tr.object_id = a.id
AND tr.object_type = 'MapasCulturais\Entities\Agent'
JOIN term t
ON t.id = tr.term_id
WHERE t.term NOT LIKE '#%'
AND a.user_id IS NOT NULL
AND NULLIF(TRIM(bairro.value), '') IS NOT NULL
GROUP BY a.user_id, NULLIF(TRIM(bairro.value), '')
)
SELECT
LOWER(TRIM(bairro)) AS bairro,
COUNT(DISTINCT user_id) AS count
FROM usuarios_por_bairro
GROUP BY LOWER(TRIM(bairro))
ORDER BY bairro ASC;
