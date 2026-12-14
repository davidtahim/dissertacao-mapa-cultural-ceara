-- Card ID: 207
-- Name: Status das Inscrições Enviadas
-- Display: row
-- Collection ID: 5

SELECT CASE status WHEN 1 THEN 'Pendente' WHEN 2 THEN 'Inválida' WHEN 3 THEN 'Não selecionada' WHEN 8 THEN 'Suplente' WHEN 10 THEN 'Selecionada' WHEN 0 THEN 'Rascunho' ELSE status::text END AS status, COUNT(*) AS count FROM public.registration GROUP BY 1 ORDER BY 2 DESC;
