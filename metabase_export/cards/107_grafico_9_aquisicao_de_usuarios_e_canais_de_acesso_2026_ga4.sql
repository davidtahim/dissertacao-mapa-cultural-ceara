-- Card ID: 107
-- Name: Gráfico 9 – Aquisição de usuários e canais de acesso, 2026 (GA4)
-- Display: line
-- Collection ID: None

SELECT
    year_month AS mes,
    CASE session_default_channel_group
        WHEN 'Organic Search' THEN 'Busca Orgânica (Organic Search)'
        WHEN 'Direct'         THEN 'Acesso Direto (Direct)'
        WHEN 'Organic Social' THEN 'Redes Sociais Orgânicas (Organic Social)'
        WHEN 'Referral'       THEN 'Encaminhamento (Referral)'
        WHEN 'Paid Social'    THEN 'Mídia Paga Social (Paid Social)'
    END AS canal,
    SUM(total_users) AS usuarios
FROM ga4.aquisicao_canais_mensal
WHERE year_month BETWEEN '2023-06-01' AND '2026-11-01'
  [[ AND year_month >= {{mes_inicio}} ]]
  [[ AND year_month <= {{mes_fim}} ]]
  AND session_default_channel_group IN (
      'Organic Search', 'Direct', 'Organic Social', 'Referral', 'Paid Social'
  )
GROUP BY 1, 2

UNION ALL

SELECT
    year_month AS mes,
    'Total' AS canal,
    SUM(total_users) AS usuarios
FROM ga4.aquisicao_canais_mensal
WHERE year_month BETWEEN '2023-06-01' AND '2026-11-01'
  [[ AND year_month >= {{mes_inicio}} ]]
  [[ AND year_month <= {{mes_fim}} ]]
GROUP BY 1

ORDER BY mes ASC, usuarios DESC;
