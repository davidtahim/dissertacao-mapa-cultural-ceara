-- Card ID: 235
-- Name: Oportunidades por Tipo
-- Display: row
-- Collection ID: 5

SELECT COALESCE(t.term,'Sem tipo') AS tipo, COUNT(*) AS count FROM public.opportunity o LEFT JOIN public.term_relation tr ON tr.object_id=o.id AND tr.object_type='MapasCulturais\Entities\Opportunity' LEFT JOIN public.term t ON t.id=tr.term_id WHERE o.status>0 GROUP BY 1 ORDER BY 2 DESC LIMIT 15;
