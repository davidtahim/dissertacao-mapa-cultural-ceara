-- Card ID: 209
-- Name: Hora do Dia em que Inscrições são Enviadas
-- Display: bar
-- Collection ID: 5

SELECT EXTRACT(HOUR FROM sent_timestamp)::int AS hora, COUNT(*) AS count FROM public.registration WHERE sent_timestamp IS NOT NULL GROUP BY 1 ORDER BY 1;
