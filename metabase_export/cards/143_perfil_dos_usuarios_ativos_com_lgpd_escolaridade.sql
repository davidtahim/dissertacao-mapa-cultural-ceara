-- Card ID: 143
-- Name: Perfil dos Usuários Ativos com LGPD — Escolaridade
-- Display: row
-- Collection ID: None

WITH aceites AS (
  SELECT DISTINCT
    u.id AS user_id,
    u.profile_id AS codigo_agente
  FROM usr u
  JOIN user_meta um1 ON um1.object_id = u.id AND um1.key = 'lgpd_termsOfUsage'
  JOIN user_meta um2 ON um2.object_id = u.id AND um2.key = 'lgpd_privacyPolicy'
  JOIN user_meta um3 ON um3.object_id = u.id AND um3.key = 'lgpd_termsUse'
  JOIN user_meta um4 ON um4.object_id = u.id AND um4.key = 'accountIsActive' AND um4.value = '1'
  WHERE u.create_timestamp < TIMESTAMP '2026-03-01 00:00:00'
),
raw_esc AS (
  SELECT
    ac.user_id,
    REGEXP_REPLACE(LOWER(TRIM(COALESCE(am.value, ''))), '[,;.]+$', '') AS val
  FROM aceites ac
  LEFT JOIN agent_meta am
    ON am.object_id = ac.codigo_agente
   AND am.key = 'escolaridade'
),
norm AS (
  SELECT
    user_id,
    CASE
      WHEN val = '' OR val LIKE 'não inform%' THEN 'Não informado'
      WHEN val = 'sem formação' THEN 'Sem formação'
      WHEN val IN ('fundamental incompleto', 'ensino fundamental incompleto', 'ensino fundamental') THEN 'Fundamental Incompleto'
      WHEN val IN ('fundamental completo', 'ensino fundamental completo') THEN 'Fundamental Completo'
      WHEN val IN ('médio incompleto', 'ensino médio incompleto') THEN 'Médio Incompleto'
      WHEN val IN ('médio completo', 'ensino médio completo', 'ensino médio') THEN 'Médio Completo'
      WHEN val IN ('superior incompleto', 'ensino superior incompleto') THEN 'Superior Incompleto'
      WHEN val IN ('superior completo', 'ensino superior completo', 'ensino superior') THEN 'Superior Completo'
      WHEN val LIKE '%doutorado%' THEN 'Doutorado'
      WHEN val LIKE '%mestrado%' THEN 'Mestrado'
      WHEN val LIKE '%pós-graduação%' OR val LIKE '%especialização%' THEN 'Pós-graduação / Especialização'
      ELSE INITCAP(val)
    END AS escolaridade
  FROM raw_esc
)
SELECT
  escolaridade,
  COUNT(DISTINCT user_id) AS qtd_usuarios
FROM norm
GROUP BY escolaridade
ORDER BY qtd_usuarios DESC;
