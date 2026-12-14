-- Card ID: 176
-- Name: Total de Perfis - Pizza
-- Display: pie
-- Collection ID: 5

SELECT CASE WHEN type = 1 THEN 'Individual' WHEN type = 2 THEN 'Coletivo' ELSE 'Outro' END AS tipo, COUNT(*) AS count
FROM public.agent WHERE status = 1 GROUP BY 1 ORDER BY 2 DESC;
