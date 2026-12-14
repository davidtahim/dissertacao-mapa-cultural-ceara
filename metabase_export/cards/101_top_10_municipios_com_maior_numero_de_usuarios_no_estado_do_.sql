-- Card ID: 101
-- Name: Top 10 municípios com maior número de usuários no estado do Ceará no Mapa Cultural do Ceará, 2026 (exceto Fortaleza)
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
mun_raw AS (
  SELECT DISTINCT ON (ac.user_id)
    ac.user_id,
    INITCAP(LOWER(TRIM(
      REGEXP_REPLACE(
        REGEXP_REPLACE(
          REGEXP_REPLACE(am.value, '\.+$', '', 'g'),
          '\s*(/|-|,|\()\s*CE\s*\)?\s*$', '', 'i'
        ),
        '\s+', ' ', 'g'
      )
    ))) AS mun_norm
  FROM aceites ac
  JOIN agent_meta am
    ON am.object_id = ac.codigo_agente
   AND am.key = 'En_Municipio'
  WHERE am.value IS NOT NULL AND TRIM(am.value) <> ''
  ORDER BY ac.user_id, am.id DESC
),
mun_ce AS (
  SELECT DISTINCT
    INITCAP(LOWER(TRIM(nome_municipio))) AS mun_norm,
    nome_municipio
  FROM public.municipio_secult
  WHERE UPPER(TRIM(nome_municipio)) <> 'FORTALEZA'
)
SELECT
  mc.nome_municipio AS municipio,
  COUNT(DISTINCT mr.user_id) AS usuarios
FROM mun_raw mr
JOIN mun_ce mc
  ON mc.mun_norm = mr.mun_norm
GROUP BY mc.nome_municipio
ORDER BY usuarios DESC
LIMIT 10;
