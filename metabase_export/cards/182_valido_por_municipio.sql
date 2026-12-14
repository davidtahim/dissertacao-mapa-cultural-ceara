-- Card ID: 182
-- Name: Válido por município
-- Display: pie
-- Collection ID: 5

SELECT am.value AS municipio, COUNT(DISTINCT u.id) AS count
FROM public.usr u
JOIN public.agent a ON u.profile_id = a.id
JOIN public.agent_meta am ON a.id = am.object_id AND am.key = 'En_Municipio'
JOIN public.user_meta um1 ON um1.object_id = u.id AND um1.key = 'lgpd_termsOfUsage'
JOIN public.user_meta um2 ON um2.object_id = u.id AND um2.key = 'lgpd_privacyPolicy'
JOIN public.user_meta um3 ON um3.object_id = u.id AND um3.key = 'lgpd_termsUse'
WHERE u.status = '1' AND NULLIF(TRIM(am.value), '') IS NOT NULL
GROUP BY 1 ORDER BY 2 DESC LIMIT 20;
