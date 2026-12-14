-- Card ID: 216
-- Name: Quantidade de Projetos
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(*) AS count FROM public.project WHERE status > 0;
