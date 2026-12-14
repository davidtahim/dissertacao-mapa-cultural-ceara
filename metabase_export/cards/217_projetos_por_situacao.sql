-- Card ID: 217
-- Name: Projetos por Situação
-- Display: row
-- Collection ID: 5

SELECT CASE status WHEN 1 THEN 'Ativo' WHEN 0 THEN 'Rascunho' WHEN -10 THEN 'Lixeira' ELSE status::text END AS situacao, COUNT(*) AS count FROM public.project GROUP BY 1 ORDER BY 2 DESC;
