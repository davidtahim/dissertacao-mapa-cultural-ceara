-- Card ID: 232
-- Name: Eventos por Nome do SubSite
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(sb.name,'Principal') AS subsite, COUNT(e.id) AS count FROM public.event e LEFT JOIN public.subsite sb ON sb.id=e.subsite_id WHERE e.status>0 GROUP BY 1 ORDER BY 2 DESC;
