-- Card ID: 186
-- Name: Pergunta 2460
-- Display: row
-- Collection ID: 5

SELECT
"source"."nometermo" AS "nometermo",
COUNT(*) AS "count"
FROM
(
SELECT
t.id AS CódigoTermo,
t.term AS NomeTermo,
a.id AS CódigoAgente,
a.create_timestamp AS DataCriaçãoTermo,
MAX(
CASE
WHEN am.key = 'geoMunicipio' THEN am.value
ELSE NULL
END
) AS NomeMunicípio,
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
a.subsite_id AS CódigoSubsite,
ss.name AS NomeSubsite
FROM
term t

LEFT JOIN term_relation AS tr ON t.id = tr.term_id
LEFT JOIN agent AS a ON tr.object_id = a.id
LEFT JOIN agent_meta AS am ON a.id = am.object_id
LEFT JOIN seal_relation sr ON a.id = sr.object_id

AND sr.object_type = 'MapasCulturais\Entities\Agent'
LEFT JOIN seal s ON sr.seal_id = s.id
LEFT JOIN subsite ss ON a.subsite_id = ss.id

WHERE
(
tr.object_type = CAST('MapasCulturais\Entities\Agent' AS object_type)
)
AND (t.taxonomy = 'area')

GROUP BY
t.id,
a.id,
ss.name
) AS "source"
GROUP BY
"source"."nometermo"
ORDER BY
"count" DESC,
"source"."nometermo" ASC
