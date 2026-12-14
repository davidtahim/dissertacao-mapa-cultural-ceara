-- Card ID: 181
-- Name: Aceite por dia
-- Display: bar
-- Collection ID: 5

SELECT TO_TIMESTAMP((um.value::jsonb -> '9f349dd3c128bda8757cf9bba6aaf1c5' ->> 'timestamp')::bigint)::date AS data_aceite, COUNT(*) AS count
FROM public.usr u
JOIN public.user_meta um ON um.object_id = u.id AND um.key = 'lgpd_termsUse'
WHERE u.status = '1'
  AND (um.value::jsonb -> '9f349dd3c128bda8757cf9bba6aaf1c5' ->> 'timestamp') ~ '^[0-9]+$'
GROUP BY 1 ORDER BY 1 ASC;
