-- Card ID: 172
-- Name: Usuários ativo por tipo
-- Display: pie
-- Collection ID: 5

-- Distribuição por tipo de agente (Individual/Coletivo/Sem agente)
-- no universo LGPD ativo que totaliza 31.325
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
tipo_por_usuario AS (
SELECT
ul.user_id,
COALESCE(
MAX(
CASE
WHEN a.type = 1 THEN 'Individual'
WHEN a.type = 2 THEN 'Coletivo'
ELSE NULL
END
),
'Sem agente'
) AS tipoagente
FROM usuarios_lgpd_ativos ul
LEFT JOIN agent a
ON a.user_id = ul.user_id
GROUP BY ul.user_id
)
SELECT
t.tipoagente AS "tipoagente",
COUNT(*) AS "count"
FROM tipo_por_usuario t
GROUP BY t.tipoagente
ORDER BY t.tipoagente ASC;
