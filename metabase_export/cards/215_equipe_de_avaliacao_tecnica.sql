-- Card ID: 215
-- Name: Equipe de Avaliação Técnica
-- Display: row
-- Collection ID: 5

SELECT COALESCE(a.name, 'Usuário '||re.user_id::text) AS avaliador, COUNT(*) AS avaliacoes FROM public.registration_evaluation re LEFT JOIN public.usr u ON u.id=re.user_id LEFT JOIN public.agent a ON a.id=u.profile_id WHERE re.status > 0 GROUP BY 1 ORDER BY 2 DESC LIMIT 20;
