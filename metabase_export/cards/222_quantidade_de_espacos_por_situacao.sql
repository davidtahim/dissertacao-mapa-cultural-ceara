-- Card ID: 222
-- Name: Quantidade de Espaços por Situação
-- Display: row
-- Collection ID: 5

SELECT CASE status WHEN 1 THEN 'Ativo' WHEN 0 THEN 'Rascunho' WHEN -10 THEN 'Lixeira' ELSE status::text END AS situacao, COUNT(*) AS count FROM public.space GROUP BY 1 ORDER BY 2 DESC;
