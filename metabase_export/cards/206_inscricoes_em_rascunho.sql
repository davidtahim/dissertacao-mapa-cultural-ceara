-- Card ID: 206
-- Name: Inscrições em Rascunho
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(*) AS count FROM public.registration WHERE status = 0;
