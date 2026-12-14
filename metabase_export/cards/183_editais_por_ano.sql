-- Card ID: 183
-- Name: Editais por ano
-- Display: area
-- Collection ID: 5

SELECT EXTRACT(YEAR FROM create_timestamp)::int AS year, COUNT(*) AS count
FROM public.opportunity
WHERE create_timestamp >= TIMESTAMP '2015-05-20 00:00:00'
  AND create_timestamp < TIMESTAMP '2025-05-14 00:00:00'
GROUP BY 1 ORDER BY 1;
