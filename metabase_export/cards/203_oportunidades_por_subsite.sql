-- Card ID: 203
-- Name: Oportunidades por SubSite
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(s.name,'Principal') AS subsite, COUNT(o.id) AS count FROM public.opportunity o LEFT JOIN public.subsite s ON s.id=o.subsite_id WHERE o.status>0 GROUP BY 1 ORDER BY 2 DESC;
