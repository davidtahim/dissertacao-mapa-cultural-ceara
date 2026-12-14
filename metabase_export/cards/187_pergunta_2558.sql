-- Card ID: 187
-- Name: Pergunta 2558
-- Display: scalar
-- Collection ID: 5

SELECT
count(distinct "source"."codigoagenteproprietário") AS "count"
FROM
(
SELECT
p.id AS CódigoProjeto,
p.parent_id AS CodigoProjetoMãe,
CASE
WHEN p.parent_id > 0 THEN 'SubProjeto'
ELSE 'Projeto'
END AS ProjetoSubprojeto,
CASE
WHEN p.type = 1 THEN 'Festival'
WHEN p.type = 2 THEN 'Encontro'
WHEN p.type = 3 THEN 'Sarau'
WHEN p.type = 4 THEN 'Reunião'
WHEN p.type = 5 THEN 'Mostra'
WHEN p.type = 6 THEN 'Convenção'
WHEN p.type = 7 THEN 'Ciclo'
WHEN p.type = 8 THEN 'Programa'
WHEN p.type = 9 THEN 'Edital'
WHEN p.type = 10 THEN 'Concurso'
WHEN p.type = 11 THEN 'Exposição'
WHEN p.type = 12 THEN 'Jornada'
WHEN p.type = 13 THEN 'Exibição'
WHEN p.type = 14 THEN 'Feira'
WHEN p.type = 15 THEN 'Intercâmbio Cultural'
WHEN p.type = 16 THEN 'Festa Popular'
WHEN p.type = 17 THEN 'Festa Religiosa'
WHEN p.type = 18 THEN 'Seminário'
WHEN p.type = 19 THEN 'Congresso'
WHEN p.type = 20 THEN 'Palestra'
WHEN p.type = 21 THEN 'Simpósio'
WHEN p.type = 22 THEN 'Fórum'
WHEN p.type = 23 THEN 'Curso'
WHEN p.type = 24 THEN 'Oficina'
WHEN p.type = 25 THEN 'Jornada'
WHEN p.type = 26 THEN 'Conferência Pública Setorial'
WHEN p.type = 27 THEN 'Conferência Pública Nacional'
WHEN p.type = 28 THEN 'Conferência Pública Estadual'
WHEN p.type = 29 THEN 'Conferência Pública Municipal'
WHEN p.type = 30 THEN 'Parada e Desfile Militar'
WHEN p.type = 31 THEN 'Parada e Desfile Cívico'
WHEN p.type = 32 THEN 'Parada e Desfile Festivo'
WHEN p.type = 33 THEN 'Parada e Desfile Político'
WHEN p.type = 34 THEN 'Parada e Desfile de Ações Afirmativas'
ELSE NULL
END AS TipoProjeto,
p.name AS NomeProjeto,
p.registration_from AS DataInícioInscrições,
p.registration_to AS DataFimInscrições,
COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) AS QuantidadeDiasInscrição,
CASE
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = -1 THEN 'Sem Período de Inscrições'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 0 THEN 'Ao Mesmo Dia'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 1 THEN 'Até 001 Dia'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 2 THEN 'Até 002 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 3 THEN 'Até 003 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 4 THEN 'Até 004 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 5 THEN 'Até 005 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 6 THEN 'Até 006 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 7 THEN 'Até 007 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 8 THEN 'Até 008 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 9 THEN 'Até 009 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) = 10 THEN 'Até 010 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 11
AND 15 THEN 'Até 015 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 16 AND 20 THEN 'Até 020 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 21 AND 25 THEN 'Até 025 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 26 AND 30 THEN 'Até 030 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 31 AND 60 THEN 'Até 060 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 61 AND 90 THEN 'Até 090 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 91 AND 120 THEN 'Até 120 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 121 AND 150 THEN 'Até 150 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 151 AND 180 THEN 'Até 180 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) BETWEEN 181 AND 365 THEN 'Até 365 Dias'
WHEN COALESCE(
EXTRACT(
day
FROM
p.registration_to :: timestamp - p.registration_from :: timestamp
),
-1
) > 365 THEN 'Mais de Um Ano'
ELSE NULL
END AS DiasEnvioInscrição,
p.create_timestamp AS DataCriaçãoProjeto,
p.update_timestamp AS DataAtualizaçãoProjeto,
CASE
WHEN p.status = -10 THEN 'Apagado'
WHEN p.status = -2 THEN 'Arquivado'
WHEN p.status = 0 THEN 'Rascunho'
WHEN p.status = 1 THEN 'Publicado'
ELSE NULL
END AS SituaçãoProjeto,
MAX(
CASE
WHEN pm.key = 'contraPartida' THEN pm.value
ELSE NULL
END
) AS contraPartida,
CASE
WHEN p.is_verified = true THEN 'Sim'
WHEN p.is_verified = false THEN 'Não'
ELSE NULL
END AS ProjetoVerificado,
p.agent_id AS CodigoAgenteProprietário,
a.parent_id AS CódigoAgenteMãeProprietário,
a.name AS NomeAgenteProprietário,
MAX(
CASE
WHEN am.key = 'geoMunicipio' THEN am.value
ELSE NULL
END
) AS NomeMunicipio,
MAX(
CASE
WHEN pm.key = 'valor' THEN pm.value
ELSE NULL
END
) AS valor,
MAX(
CASE
WHEN s.id = 16 THEN 'LPG'
WHEN s.id = 19 THEN 'LAB'
WHEN s.id = 20 THEN 'Ciclos'
ELSE NULL
END
) AS SeloFonte,
MAX(
CASE
WHEN s.id = 2 THEN 'SecultCE'
WHEN s.id = 17 THEN 'Municipal'
WHEN s.id = 23 THEN 'RECE'
ELSE NULL
END
) AS SeloGestão,
p.subsite_id AS CódigoSubsite,
ss.name AS NomeSubsite
FROM
project p

LEFT JOIN project_meta pm ON p.id = pm.object_id
LEFT JOIN agent a ON p.agent_id = a.id
LEFT JOIN agent_meta am ON p.agent_id = am.object_id
LEFT JOIN seal_relation sr ON p.id = sr.object_id
AND sr.object_type = 'MapasCulturais\Entities\Project'
LEFT JOIN seal s ON sr.seal_id = s.id
LEFT JOIN subsite ss ON p.subsite_id = ss.id

GROUP BY
p.id,
p.parent_id,
p.name,
p.create_timestamp,
p.update_timestamp,
p.registration_from,
p.registration_to,
p.status,
p.type,
p.is_verified,
p.agent_id,
a.name,
a.parent_id,
p.subsite_id,
ss.name
) AS "source"
