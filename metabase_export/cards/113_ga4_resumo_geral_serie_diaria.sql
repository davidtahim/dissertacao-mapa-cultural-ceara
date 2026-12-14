-- Card ID: 113
-- Name: GA4 — Resumo Geral (Série Diária)
-- Display: table
-- Collection ID: None

SELECT
  MIN(date) AS inicio,
  MAX(date) AS fim,
  SUM(sessions) AS total_sessoes,
  SUM(screen_page_views) AS visualizacoes_pagina,
  ROUND(AVG(active_users)::numeric, 0) AS media_diaria_usuarios_ativos
FROM ga4.serie_diaria;
