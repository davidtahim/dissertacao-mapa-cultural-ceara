-- Card ID: 99
-- Name: Usuários ativos do Mapa Cultural do Ceará por porte municipal
-- Display: table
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
porte_por_mun AS (
  SELECT
    INITCAP(LOWER(TRIM(nome_municipio))) AS mun_norm,
    CASE
      WHEN (populacao / 100.0) <= 20000 THEN 'Pequeno I'
      WHEN (populacao / 100.0) <= 50000 THEN 'Pequeno II'
      WHEN (populacao / 100.0) <= 100000 THEN 'Médio'
      WHEN (populacao / 100.0) <= 900000 THEN 'Grande'
      ELSE 'Metrópole'
    END AS porte_municipal
  FROM public.municipio_secult
),
contagem AS (
  SELECT
    p.porte_municipal,
    COUNT(DISTINCT mr.user_id) AS usuarios
  FROM mun_raw mr
  JOIN porte_por_mun p
    ON p.mun_norm = mr.mun_norm
  GROUP BY p.porte_municipal
)
SELECT
  porte_municipal,
  usuarios,
  ROUND(100.0 * usuarios / NULLIF(SUM(usuarios) OVER (), 0), 2) AS percentual
FROM contagem
ORDER BY CASE porte_municipal
  WHEN 'Pequeno I' THEN 1
  WHEN 'Pequeno II' THEN 2
  WHEN 'Médio' THEN 3
  WHEN 'Grande' THEN 4
  WHEN 'Metrópole' THEN 5
END;
