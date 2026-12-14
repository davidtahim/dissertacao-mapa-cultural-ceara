-- Card ID: 243
-- Name: Tipologias de projetos cadastrados (até fev/2026)
-- Display: row
-- Collection ID: None

SELECT
  CASE p.type
    WHEN 9 THEN 'Edital'
    WHEN 8 THEN 'Programa'
    WHEN 1 THEN 'Festival'
    WHEN 24 THEN 'Oficina'
    WHEN 23 THEN 'Curso'
    WHEN 13 THEN 'Exibição'
    WHEN 16 THEN 'Festa Popular'
    WHEN 11 THEN 'Exposição'
    WHEN 5 THEN 'Mostra'
    WHEN 2 THEN 'Encontro'
    WHEN 7 THEN 'Ciclo'
    WHEN 35 THEN 'Inscrições'
    WHEN 121 THEN 'Pesquisa'
    WHEN 14 THEN 'Feira'
    WHEN 3 THEN 'Sarau'
    WHEN 20 THEN 'Palestra'
    WHEN 17 THEN 'Festa Religiosa'
    WHEN 10 THEN 'Concurso'
    WHEN 15 THEN 'Intercâmbio Cultural'
    WHEN 18 THEN 'Seminário'
    WHEN 122 THEN 'Consulta'
    WHEN 19 THEN 'Congresso'
    WHEN 22 THEN 'Fórum'
    WHEN 12 THEN 'Jornada'
    WHEN 25 THEN 'Jornada'
    WHEN 4 THEN 'Reunião'
    WHEN 21 THEN 'Simpósio'
    WHEN 29 THEN 'Conferência Pública Municipal'
    WHEN 32 THEN 'Parada e Desfile Festivo'
    WHEN 28 THEN 'Conferência Pública Estadual'
    WHEN 34 THEN 'Parada e Desfile de Ações Afirmativas'
    WHEN 6 THEN 'Convenção'
    WHEN 31 THEN 'Parada e Desfile Cívico'
    WHEN 27 THEN 'Conferência Pública Nacional'
    WHEN 26 THEN 'Conferência Pública Setorial'
    WHEN 30 THEN 'Parada e Desfile Militar'
    WHEN 33 THEN 'Parada e Desfile Político'
    WHEN 0 THEN 'Não informado'
    ELSE 'OUTROS / Código ' || COALESCE(p.type::text, 'NULL')
  END AS tipo_projeto,
  COUNT(DISTINCT p.id) AS count
FROM public.project p
WHERE p.create_timestamp < TIMESTAMP '2026-03-01 00:00:00'
GROUP BY 1
ORDER BY 2 DESC
LIMIT 15;
