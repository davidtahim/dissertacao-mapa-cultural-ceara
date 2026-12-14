-- Card ID: 190
-- Name: Agentes por Tipo
-- Display: pie
-- Collection ID: 5

SELECT CASE type WHEN 1 THEN 'Individual' WHEN 2 THEN 'Coletivo' ELSE 'Outro' END AS tipo, COUNT(*) AS count FROM public.agent WHERE status = 1 GROUP BY 1 ORDER BY 2 DESC;
