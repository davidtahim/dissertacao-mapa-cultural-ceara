-- Card ID: 175
-- Name: usuarios_lgpd_ativos_por_ibge
-- Display: scalar
-- Collection ID: 5

SELECT
"source"."user_id" AS "user_id",
"source"."ibge" AS "ibge"
FROM
(
WITH usuarios_lgpd_ativos AS (
SELECT
u.id AS user_id
FROM
usr u

WHERE
EXISTS (
SELECT
1
FROM
user_meta um
WHERE
um.object_id = u.id

AND um.key = 'lgpd_termsOfUsage'
)
AND EXISTS (
SELECT
1
FROM
user_meta um
WHERE
um.object_id = u.id
AND um.key = 'lgpd_privacyPolicy'
)
AND EXISTS (
SELECT
1
FROM
user_meta um
WHERE
um.object_id = u.id
AND um.key = 'lgpd_termsUse'
)
AND EXISTS (
SELECT
1
FROM
user_meta um
WHERE
um.object_id = u.id
AND um.key = 'accountIsActive'
AND um.value = '1'
)
),
municipio_por_usuario AS (
SELECT
ul.user_id,
NULLIF(
MAX(
CASE
WHEN am.key = 'geoMunicipio' THEN am.value
END
),
''
) AS nomemunicipio
FROM
usuarios_lgpd_ativos ul

LEFT JOIN agent a ON a.user_id = ul.user_id
LEFT JOIN agent_meta am ON am.object_id = a.id
AND am.key = 'geoMunicipio'

GROUP BY
ul.user_id
)
SELECT
mp.user_id,
m.cd_geocodm :: text AS ibge
FROM
municipio_por_usuario mp
JOIN public._municipios m ON INITCAP(LOWER(TRIM(mp.nomemunicipio))) = INITCAP(LOWER(TRIM(m.nm_municip)))
WHERE
mp.nomemunicipio IS NOT NULL
) AS "source"
LIMIT
1048575
