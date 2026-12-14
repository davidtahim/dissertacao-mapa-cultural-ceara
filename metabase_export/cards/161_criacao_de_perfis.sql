-- Card ID: 161
-- Name: Criação de Perfis
-- Display: area
-- Collection ID: 5

SELECT
DATE_TRUNC(
'year',
CAST("source"."datacriaçãoagente" AS timestamp)
) AS "datacriaçãoagente",
count(distinct "source"."codigoagente") AS "count"
FROM
(
SELECT
a.id AS CodigoAgente,
a.parent_id AS CodigoAgenteMãe,
a.user_id AS CodigoUsuário,
CASE
WHEN a.type = 1 THEN 'Individual'
WHEN a.type = 2 THEN 'Coletivo'
ELSE NULL
END AS TipoAgente,
a.name AS NomeAgente,
a.create_timestamp AS DataCriaçãoAgente,
a.update_timestamp AS DataAtualizaçãoAgente,
CASE
WHEN a.Status = -10 THEN 'Apagado'
WHEN a.Status = -2 THEN 'Arquivado'
WHEN a.Status = 0 THEN 'Rascunho'
WHEN a.Status = 1 THEN 'Publicado'
WHEN a.Status = 2 THEN 'Publicado'
ELSE NULL
END AS SituaçãoAgente,
CASE
WHEN a.is_verified = true THEN 'Sim'
WHEN a.is_verified = false THEN 'Não'
ELSE NULL
END AS Is_Verified,
MAX(
CASE
WHEN am.key = 'cnpj' THEN am.value
ELSE NULL
END
) AS CNPJAgente,
MAX(
CASE
WHEN am.key = 'cpf' THEN am.value
ELSE NULL
END
) AS CPFAgente,
MAX(
CASE
WHEN am.key = 'dataDeFundacao' THEN am.value
ELSE NULL
END
) AS DataFundaçãoAgente,
MAX(
CASE
WHEN am.key = 'dataDeNascimento' THEN am.value
ELSE NULL
END
) AS DataNascimentoAgente,
MAX(
CASE
WHEN am.key = 'emailPrivado' THEN am.value
ELSE NULL
END
) AS EmailPrivadoAgente,
MAX(
CASE
WHEN am.key = 'emailPublico' THEN am.value
ELSE NULL
END
) AS EmailPublicoAgente,
COALESCE(
MAX(
CASE
WHEN am.key = 'escolaridade' THEN am.value
END
),
'Não Informar'
) AS EscolaridadeAgente,
COALESCE(
MAX(
CASE
WHEN am.key = 'genero' THEN am.value
END
),
'Não Informar'
) AS GêneroAgente,
MAX(
CASE
WHEN am.key = 'endereco' THEN am.value
END
) as Endereço,
MAX(
CASE
WHEN am.key = 'geoMunicipio' THEN am.value
ELSE NULL
END
) AS NomeMunicípio,
COALESCE(
MAX(
CASE
WHEN am.key = 'idoso'

AND am.value = '1' THEN 'Sim'
ELSE NULL
END
),
'Não'
) AS Idoso,
COALESCE(
MAX(
CASE
WHEN am.key = 'orientacaoSexual' THEN am.value
END
),
'Não Informar'
) AS OrientaçãoSexual,
COALESCE(
MAX(
CASE
WHEN am.key = 'possuiDeficiencia' THEN am.value
END
),
'Não Informar'
) AS PossuiDeficiência,
COALESCE(
MAX(
CASE
WHEN am.key = 'raca' THEN am.value
END
),
'Não Informar'
) AS Raça,
MAX(
CASE
WHEN am.key = 'razaoSocial' THEN am.value
ELSE NULL
END
) AS RazaoSocial,
MAX(
CASE
WHEN am.key = 'telefone1' THEN am.value
ELSE NULL
END
) AS Telefone1,
MAX(
CASE
WHEN am.key = 'telefone2' THEN am.value
ELSE NULL
END
) AS Telefone2,
MAX(
CASE
WHEN am.key = 'telefonePublico' THEN am.value
ELSE NULL
END
) AS TelefonePublico,
COALESCE(
MAX(
CASE
WHEN am.key = 'agenteItinerante' THEN am.value
END
),
'Não Informar'
) AS AgenteItinerante,
COALESCE(
MAX(
CASE
WHEN am.key = 'comunidadesTradicional' THEN am.value
END
),
'Não sou'
) AS ComunidadesTradicional,
-- Agora a subconsulta para pegar os selos relacionados ao agente
SeloFonte.SelosAgregados AS SeloFonte,
MAX(
CASE
WHEN s.id = 2 THEN 'SecultCE'
WHEN s.id = 17 THEN 'Municipal'
WHEN s.id = 23 THEN 'RECE'
ELSE NULL
END
) AS SeloGestão,
a.subsite_id AS CódigoSubsite,
ss.name AS NomeSubsite
FROM
agent a

LEFT JOIN agent_meta am ON a.id = am.object_id
LEFT JOIN subsite ss ON a.subsite_id = ss.id
LEFT JOIN seal_relation sr ON a.id = sr.object_id
AND sr.object_type = 'MapasCulturais\\Entities\\Agent'
LEFT JOIN seal s ON sr.seal_id = s.id
LEFT JOIN registration r ON r.agent_id = a.id
LEFT JOIN opportunity o ON r.opportunity_id = o.id -- Subconsulta para pegar os selos relacionados a cada agente
LEFT JOIN (
SELECT
r.agent_id,
STRING_AGG(
DISTINCT CASE
WHEN s.id = 16 THEN 'LPG'
WHEN s.id = 19 THEN 'LAB'
WHEN s.id = 20 THEN 'Ciclos'
WHEN s.id = 24 THEN 'PNAB'
ELSE NULL
END,
', '
) AS SelosAgregados
FROM
registration r
JOIN opportunity o ON r.opportunity_id = o.id
JOIN seal_relation sr ON o.id = sr.object_id
JOIN seal s ON sr.seal_id = s.id

WHERE
s.id IN (16, 19, 20, 24)

GROUP BY
r.agent_id
) AS SeloFonte ON SeloFonte.agent_id = a.id
GROUP BY
a.id,
a.parent_id,
a.user_id,
a.type,
a.name,
a.create_timestamp,
a.update_timestamp,
a.status,
a.is_verified,
a.subsite_id,
ss.name,
SeloFonte.SelosAgregados
) AS "source"
GROUP BY
DATE_TRUNC(
'year',
CAST("source"."datacriaçãoagente" AS timestamp)
)
ORDER BY
DATE_TRUNC(
'year',
CAST("source"."datacriaçãoagente" AS timestamp)
) ASC
