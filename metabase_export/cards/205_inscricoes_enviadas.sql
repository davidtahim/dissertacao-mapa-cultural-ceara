-- Card ID: 205
-- Name: Inscrições Enviadas
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(*) AS count FROM public.registration WHERE sent_timestamp IS NOT NULL;
