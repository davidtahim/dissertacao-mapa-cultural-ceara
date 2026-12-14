-- Card ID: 115
-- Name: GA4 — Canais de Aquisição
-- Display: row
-- Collection ID: None

SELECT
  CASE session_default_channel_group
    WHEN 'Organic Search' THEN 'Pesquisa orgânica' WHEN 'Direct' THEN 'Direto'
    WHEN 'Organic Social' THEN 'Social orgânico' WHEN 'Referral' THEN 'Referência'
    WHEN 'Paid Social' THEN 'Social pago' WHEN 'Paid Search' THEN 'Pesquisa paga'
    WHEN 'Email' THEN 'E-mail' WHEN 'Organic Video' THEN 'Vídeo orgânico'
    WHEN 'Unassigned' THEN 'Não atribuído' WHEN 'Display' THEN 'Display'
    WHEN 'Organic Shopping' THEN 'Shopping orgânico' WHEN 'Paid Video' THEN 'Vídeo pago'
    WHEN 'Cross-network' THEN 'Várias redes' WHEN 'AI Assistant' THEN 'Assistente de IA'
    ELSE session_default_channel_group END AS canal,
  SUM(sessions) AS sessoes,
  ROUND(100.0 * SUM(sessions) / SUM(SUM(sessions)) OVER (), 2) AS pct_sessoes,
  ROUND(100.0 * SUM(engaged_sessions) / NULLIF(SUM(sessions),0), 2) AS taxa_engajamento_pct
FROM ga4.aquisicao_canais_mensal
WHERE year_month BETWEEN DATE '2024-02-01' AND DATE '2026-02-01'
GROUP BY 1
ORDER BY sessoes DESC;
