-- Card ID: 116
-- Name: GA4 — Sessões por Dispositivo
-- Display: pie
-- Collection ID: None

SELECT
  device_category AS dispositivo,
  SUM(sessions) AS sessoes,
  SUM(active_users) AS usuarios_ativos
FROM ga4.dispositivos_navegadores
GROUP BY 1
ORDER BY sessoes DESC;
