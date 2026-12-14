-- Card ID: 165
-- Name: Usuarios validados (LGPD)
-- Display: scalar
-- Collection ID: 5

SELECT
COUNT(*) AS "count"
FROM
(
SELECT
u.*,
to_char(
to_timestamp((elem.value ->> 'timestamp') :: bigint),
'YYYY-MM-DD'
) AS date_accepted_terms
FROM
usr u
JOIN user_meta um1 ON um1.object_id = u.id

AND um1."key" = 'lgpd_termsOfUsage'
JOIN user_meta um2 ON um2.object_id = u.id
AND um2."key" = 'lgpd_privacyPolicy'
JOIN user_meta um3 ON um3.object_id = u.id
AND um3."key" = 'lgpd_termsUse'
JOIN user_meta um4 ON um4.object_id = u.id
AND um4."key" = 'accountIsActive'
AND um4.value = '1'
CROSS JOIN LATERAL (
SELECT
value
FROM
jsonb_each(um1.value :: jsonb)

LIMIT
1
) elem
) AS "source"
