-- Card ID: 198
-- Name: Agentes por Subsite
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(s.name, 'Principal') AS subsite, COUNT(a.id) AS count FROM public.agent a LEFT JOIN public.subsite s ON s.id=a.subsite_id WHERE a.status=1 GROUP BY 1 ORDER BY 2 DESC;
