-- Card ID: 220
-- Name: Projetos por SubSite
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(s.name,'Principal') AS subsite, COUNT(p.id) AS count FROM public.project p LEFT JOIN public.subsite s ON s.id=p.subsite_id WHERE p.status>0 GROUP BY 1 ORDER BY 2 DESC;
