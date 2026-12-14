-- Card ID: 103
-- Name: Top 10 bairros com maior número de usuários em Fortaleza no Mapa Cultural do Ceará, 2026
-- Display: row
-- Collection ID: None

WITH aceites AS (
  SELECT DISTINCT
    u.id AS user_id,
    u.profile_id AS codigo_agente
  FROM usr u
  JOIN user_meta um1 ON um1.object_id = u.id AND um1.key = 'lgpd_termsOfUsage'
  JOIN user_meta um2 ON um2.object_id = u.id AND um2.key = 'lgpd_privacyPolicy'
  JOIN user_meta um3 ON um3.object_id = u.id AND um3.key = 'lgpd_termsUse'
  JOIN user_meta um4 ON um4.object_id = u.id AND um4.key = 'accountIsActive' AND um4.value = '1'
  WHERE u.create_timestamp < TIMESTAMP '2026-03-01 00:00:00'
),
mun_fort AS (
  SELECT DISTINCT object_id
  FROM agent_meta
  WHERE key = 'En_Municipio'
    AND UPPER(TRIM(value)) = 'FORTALEZA'
),
bairros AS (
  SELECT
    ac.user_id,
    INITCAP(LOWER(TRIM(am.value))) AS bairro
  FROM aceites ac
  JOIN mun_fort mf ON mf.object_id = ac.codigo_agente
  JOIN agent_meta am
    ON am.object_id = ac.codigo_agente
   AND am.key = 'En_Bairro'
  WHERE am.value IS NOT NULL
    AND TRIM(am.value) <> ''
)
SELECT
  bairro,
  COUNT(DISTINCT user_id) AS usuarios
FROM bairros
GROUP BY bairro
ORDER BY usuarios DESC
LIMIT 10;
