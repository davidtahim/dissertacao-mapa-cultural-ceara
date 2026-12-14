-- Card ID: 128
-- Name: Perfil dos Usuários Ativos com LGPD — Raça/Cor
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
norm AS (
  SELECT
    ac.user_id,
    CASE
      WHEN LOWER(TRIM(COALESCE(am.value, ''))) IN ('parda', 'pardo (a)') THEN 'Parda'
      WHEN LOWER(TRIM(COALESCE(am.value, ''))) IN ('branca', 'branco (a)') THEN 'Branca'
      WHEN LOWER(TRIM(COALESCE(am.value, ''))) IN ('preta', 'preto (a)') THEN 'Preta'
      WHEN LOWER(TRIM(COALESCE(am.value, ''))) IN ('', 'não informado', 'não informar') THEN 'Não informado'
      WHEN LOWER(TRIM(am.value)) = 'indígena' THEN 'Indígena'
      WHEN LOWER(TRIM(am.value)) = 'negra-parda' THEN 'Negra-parda'
      WHEN LOWER(TRIM(am.value)) = 'negra-preta' THEN 'Negra-preta'
      WHEN LOWER(TRIM(am.value)) = 'amarela' THEN 'Amarela'
      ELSE 'Outro'
    END AS raca_cor
  FROM aceites ac
  LEFT JOIN agent_meta am ON am.object_id = ac.codigo_agente AND am.key = 'raca'
)
SELECT
  raca_cor,
  COUNT(DISTINCT user_id) AS qtd_usuarios
FROM norm
GROUP BY raca_cor
ORDER BY qtd_usuarios DESC;
