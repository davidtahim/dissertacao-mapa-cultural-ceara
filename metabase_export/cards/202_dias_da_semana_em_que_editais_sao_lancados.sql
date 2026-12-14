-- Card ID: 202
-- Name: Dias da Semana em que Editais São lançados
-- Display: bar
-- Collection ID: 5

SELECT EXTRACT(DOW FROM create_timestamp)::int AS dia_semana, COUNT(*) AS count FROM public.opportunity WHERE status>0 GROUP BY 1 ORDER BY 1;
