-- Card ID: 211
-- Name: Avaliações Técnicas Realizadas
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(*) AS count FROM public.registration_evaluation WHERE status > 0;
