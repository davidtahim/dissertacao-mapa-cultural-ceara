-- Card ID: 208
-- Name: Dia da Semana em que São Enviadas Inscrições
-- Display: bar
-- Collection ID: 5

SELECT EXTRACT(DOW FROM sent_timestamp)::int AS dia_semana, COUNT(*) AS count FROM public.registration WHERE sent_timestamp IS NOT NULL GROUP BY 1 ORDER BY 1;
