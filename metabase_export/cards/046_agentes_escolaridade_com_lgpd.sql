-- Card ID: 46
-- Name: Agentes Escolaridade com LGPD
-- Display: pie
-- Collection ID: 5

WITH aceites AS (
  SELECT DISTINCT
    u.profile_id AS codigo_agente
  FROM usr u
  JOIN user_meta um
    ON um.object_id = u.id
   AND um.key = 'lgpd_termsUse'
  WHERE u.status = '1'
    AND (um.value::jsonb -> '9f349dd3c128bda8757cf9bba6aaf1c5' ->> 'timestamp') IS NOT NULL
    AND (um.value::jsonb -> '9f349dd3c128bda8757cf9bba6aaf1c5' ->> 'timestamp') <> ''
    AND (um.value::jsonb -> '9f349dd3c128bda8757cf9bba6aaf1c5' ->> 'timestamp')::bigint > 0
),
escolaridade AS (
  SELECT
    a.id AS codigo_agente,
    COALESCE(
      MAX(CASE WHEN am.key = 'escolaridade' THEN am.value END),
      'Não Informar'
    ) AS escolaridadeagente
  FROM agent a
  LEFT JOIN agent_meta am
    ON am.object_id = a.id
  GROUP BY a.id
)
SELECT
  e.escolaridadeagente,
  COUNT(*) AS qtd_agentes
FROM aceites ac
JOIN escolaridade e ON e.codigo_agente = ac.codigo_agente
GROUP BY e.escolaridadeagente
ORDER BY e.escolaridadeagente ASC;
