-- Card ID: 226
-- Name: Espaços por SubSite
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(sb.name,'Principal') AS subsite, COUNT(s.id) AS count FROM public.space s LEFT JOIN public.subsite sb ON sb.id=s.subsite_id WHERE s.status>0 GROUP BY 1 ORDER BY 2 DESC;
