-- Card ID: 127
-- Name: Perfil dos Usuários Ativos com LGPD — Gênero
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
      WHEN REGEXP_REPLACE(LOWER(TRIM(COALESCE(am.value, ''))), '[,;]+$', '') IN ('homem cis', 'homem') THEN 'Homem Cis'
      WHEN REGEXP_REPLACE(LOWER(TRIM(COALESCE(am.value, ''))), '[,;]+$', '') IN ('mulher cis', 'mulher') THEN 'Mulher Cis'
      WHEN REGEXP_REPLACE(LOWER(TRIM(COALESCE(am.value, ''))), '[,;]+$', '') IN ('', 'não informado', 'não declarada', 'não informar') THEN 'Não informado / Não declarado'
      WHEN REGEXP_REPLACE(LOWER(TRIM(COALESCE(am.value, ''))), '[,;]+$', '') IN ('não binárie/outra variabilidade', 'não-binárie', 'não binário', 'pessoa não-binária', 'não binárie', 'outra variabilidade') THEN 'Não-binário / Outra variabilidade'
      WHEN REGEXP_REPLACE(LOWER(TRIM(COALESCE(am.value, ''))), '[,;]+$', '') IN ('mulher trans/travesti', 'mulher transexual', 'travesti') THEN 'Mulher Trans / Travesti'
      WHEN REGEXP_REPLACE(LOWER(TRIM(COALESCE(am.value, ''))), '[,;]+$', '') IN ('homem trans', 'homem transexual') THEN 'Homem Trans'
      ELSE 'Outras'
    END AS genero
  FROM aceites ac
  LEFT JOIN agent_meta am ON am.object_id = ac.codigo_agente AND am.key = 'genero'
)
SELECT
  genero,
  COUNT(DISTINCT user_id) AS qtd_usuarios
FROM norm
GROUP BY genero
ORDER BY qtd_usuarios DESC;
