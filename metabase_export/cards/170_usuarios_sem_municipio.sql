-- Card ID: 170
-- Name: Usuários Sem Município
-- Display: scalar
-- Collection ID: 5

-- SEM MUNICÍPIO (usuários LGPD ativos que NÃO têm nenhum En_Municipio preenchido em nenhum agente)
-- Usando o MESMO universo base que totaliza 31.325
-- Cutoff correto: u.create_timestamp < '2026-03-01 00:00:00' (inclui 28/02 inteiro)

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
)
SELECT COUNT(*) AS count
FROM usuarios_lgpd_ativos ul
WHERE NOT EXISTS (
SELECT 1
FROM agent a
JOIN agent_meta m
ON m.object_id = a.id
AND m.key = 'En_Municipio'
WHERE a.user_id = ul.user_id
AND m.value IS NOT NULL
AND m.value <> ''
);
