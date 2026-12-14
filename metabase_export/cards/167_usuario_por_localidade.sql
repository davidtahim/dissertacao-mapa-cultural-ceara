-- Card ID: 167
-- Name: Usuário por localidade
-- Display: bar
-- Collection ID: 5

-- Distribuição por município (agent_meta.key = 'geoMunicipio'), excluindo Fortaleza
-- Usando o MESMO universo base que totaliza 31.325
-- Cutoff correto para fechar fev/2026: u.create_timestamp < '2026-03-01 00:00:00'

WITH usuarios_lgpd AS (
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
SELECT
a.user_id,
NULLIF(MAX(CASE WHEN am.key = 'geoMunicipio' THEN am.value END), '') AS nomemunicípio
FROM agent a
JOIN usuarios_lgpd ul
ON ul.user_id = a.user_id
LEFT JOIN agent_meta am
ON am.object_id = a.id
WHERE a.type IN (1, 2)
AND a.user_id IS NOT NULL
GROUP BY a.user_id
)
SELECT
m.nomemunicípio,
COUNT(*) AS count
FROM municipio_por_usuario m
WHERE m.nomemunicípio IS NOT NULL
AND LOWER(TRIM(m.nomemunicípio)) <> 'fortaleza'
GROUP BY m.nomemunicípio
ORDER BY count DESC, m.nomemunicípio ASC;
