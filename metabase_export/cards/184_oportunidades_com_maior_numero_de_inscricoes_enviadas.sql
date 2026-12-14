-- Card ID: 184
-- Name: Oportunidades com Maior Número de Inscrições Enviadas
-- Display: row
-- Collection ID: 5

SELECT o.name AS oportunidade, COUNT(r.id) AS inscricoes
FROM public.registration r
JOIN public.opportunity o ON o.id = r.opportunity_id
WHERE r.status > 0
GROUP BY o.id, o.name ORDER BY 2 DESC LIMIT 15;
