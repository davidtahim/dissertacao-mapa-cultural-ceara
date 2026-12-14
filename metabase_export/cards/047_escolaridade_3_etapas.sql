-- Card ID: 47
-- Name: Escolaridade 3 etapas
-- Display: pie
-- Collection ID: 5

WITH usuarios_lgpd AS (
  SELECT DISTINCT u.id AS user_id
  FROM usr u
  JOIN user_meta um1
    ON um1.object_id = u.id
   AND um1.key = 'lgpd_termsOfUsage'
  JOIN user_meta um2
    ON um2.object_id = u.id
   AND um2.key = 'lgpd_privacyPolicy'
  JOIN user_meta um3
    ON um3.object_id = u.id
   AND um3.key = 'lgpd_termsUse'
  JOIN user_meta um4
    ON um4.object_id = u.id
   AND um4.key = 'accountIsActive'
   AND um4.value = '1'
  -- cutoff para fechar fevereiro/2026 (inclui 28/02 inteiro):
  WHERE u.create_timestamp < TIMESTAMP '2026-03-01 00:00:00'
),
escolaridade_por_usuario AS (
  SELECT
    a.user_id,
    COALESCE(
      NULLIF(MAX(CASE WHEN am.key = 'escolaridade' THEN am.value END), ''),
      'Não Informar'
    ) AS escolaridade
  FROM agent a
  LEFT JOIN agent_meta am
    ON am.object_id = a.id
  WHERE a.type IN (1, 2)        -- individual + coletivo
    AND a.user_id IS NOT NULL
  GROUP BY a.user_id
)
SELECT
  COALESCE(e.escolaridade, 'Não Informar') AS escolaridade,
  COUNT(DISTINCT ul.user_id) AS count
FROM usuarios_lgpd ul
LEFT JOIN escolaridade_por_usuario e
  ON e.user_id = ul.user_id
GROUP BY COALESCE(e.escolaridade, 'Não Informar')
ORDER BY escolaridade ASC;
