-- Card ID: 212
-- Name: Quantidade de Pareceristas
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(DISTINCT user_id) AS count FROM public.registration_evaluation WHERE status > 0;
