-- Card ID: 171
-- Name: Usuários ativo por raça
-- Display: pie
-- Collection ID: 5

-- Distribuição de raça (agent_meta.key='raca') no universo LGPD ativo que totaliza 31.325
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
raca_por_usuario AS (
SELECT
ul.user_id,
COALESCE(
NULLIF(MAX(CASE WHEN am.key = 'raca' THEN am.value END), ''),
'Não Informar'
) AS "raça"
FROM usuarios_lgpd_ativos ul
LEFT JOIN agent a
ON a.user_id = ul.user_id
LEFT JOIN agent_meta am
ON am.object_id = a.id
AND am.key = 'raca'
GROUP BY ul.user_id
)
SELECT
r."raça" AS "raça",
COUNT(*) AS "count"
FROM raca_por_usuario r
GROUP BY r."raça"
ORDER BY r."raça" ASC;
