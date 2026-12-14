-- Card ID: 210
-- Name: Inscrições por SubSite de Lançamento
-- Display: pie
-- Collection ID: 5

SELECT COALESCE(s.name,'Principal') AS subsite, COUNT(r.id) AS count FROM public.registration r JOIN public.opportunity o ON o.id=r.opportunity_id LEFT JOIN public.subsite s ON s.id=o.subsite_id WHERE r.sent_timestamp IS NOT NULL GROUP BY 1 ORDER BY 2 DESC;
