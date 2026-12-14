-- Card ID: 157
-- Name: GA4 — Funil Fechado por Dispositivo (out–dez/2026)
-- Display: table
-- Collection ID: None

SELECT
  etapa_num AS etapa,
  etapa_nome,
  dispositivo,
  usuarios_ativos,
  pct_etapa_1,
  taxa_conclusao_pct,
  abandonos,
  taxa_abandono_pct
FROM ga4.funil_etapas
WHERE modo = 'fechado'
ORDER BY etapa_num, CASE dispositivo WHEN 'Total' THEN 1 WHEN 'desktop' THEN 2 WHEN 'mobile' THEN 3 ELSE 4 END;
