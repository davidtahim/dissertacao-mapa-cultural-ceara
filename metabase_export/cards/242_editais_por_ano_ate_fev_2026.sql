-- Card ID: 242
-- Name: Editais por ano (até fev/2026)
-- Display: area
-- Collection ID: None

SELECT EXTRACT(YEAR FROM create_timestamp)::int AS year, COUNT(*) AS count
FROM public.opportunity
WHERE create_timestamp >= TIMESTAMP '2015-05-20 00:00:00'
  AND create_timestamp < TIMESTAMP '2026-03-01 00:00:00'
GROUP BY 1 ORDER BY 1;
