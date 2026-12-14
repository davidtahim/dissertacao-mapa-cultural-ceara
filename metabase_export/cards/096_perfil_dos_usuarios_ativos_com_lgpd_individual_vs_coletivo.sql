-- Card ID: 96
-- Name: Perfil dos Usuários Ativos com LGPD (Individual vs Coletivo)
-- Display: pie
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
)
SELECT
  CASE a.type
    WHEN 1 THEN 'Individual'
    WHEN 2 THEN 'Coletivo'
    ELSE 'Sem agente'
  END AS tipo_perfil,
  COUNT(DISTINCT ac.user_id) AS qtd_usuarios
FROM aceites ac
LEFT JOIN agent a ON a.id = ac.codigo_agente
GROUP BY 1
ORDER BY qtd_usuarios DESC;
