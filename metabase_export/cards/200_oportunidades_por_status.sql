-- Card ID: 200
-- Name: Oportunidades por Status
-- Display: pie
-- Collection ID: 5

SELECT CASE status WHEN 1 THEN 'Ativa' WHEN 0 THEN 'Rascunho' WHEN -10 THEN 'Lixeira' ELSE status::text END AS status, COUNT(*) AS count FROM public.opportunity GROUP BY 1 ORDER BY 2 DESC;
