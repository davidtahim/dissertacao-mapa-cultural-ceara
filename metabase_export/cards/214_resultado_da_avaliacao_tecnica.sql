-- Card ID: 214
-- Name: Resultado da Avaliação Técnica
-- Display: pie
-- Collection ID: 5

SELECT CASE status WHEN 1 THEN 'Ativa' WHEN 2 THEN 'Consolidada' ELSE status::text END AS status, COUNT(*) AS count FROM public.registration_evaluation WHERE status > 0 GROUP BY 1 ORDER BY 2 DESC;
