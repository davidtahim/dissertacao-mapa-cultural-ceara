-- Card ID: 201
-- Name: Oportunidades por Mês da Data de Início das Inscrições
-- Display: line
-- Collection ID: 5

SELECT DATE_TRUNC('month', registration_from)::date AS mes, COUNT(*) AS count FROM public.opportunity WHERE status>0 AND registration_from IS NOT NULL GROUP BY 1 ORDER BY 1;
