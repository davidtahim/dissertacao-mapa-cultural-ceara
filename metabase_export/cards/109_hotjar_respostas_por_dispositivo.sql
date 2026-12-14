-- Card ID: 109
-- Name: Hotjar — Respostas por Dispositivo
-- Display: pie
-- Collection ID: None

SELECT
  COALESCE(NULLIF(TRIM(dispositivo), ''), 'Não informado') AS dispositivo,
  COUNT(*) AS respostas
FROM hotjar.respostas_v3
GROUP BY 1
ORDER BY respostas DESC;
