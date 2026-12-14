-- Card ID: 156
-- Name: Nkoom (2026) — Evolução Mensal: Duração GA4 vs. Insatisfação Hotjar
-- Display: table
-- Collection ID: None

SELECT ano_mes, ga4_sessions, ga4_engagement_rate_pct, ga4_pages_per_session, ga4_avg_dur_sec, hj_respostas, hj_media_q1, hj_pct_insatisfeitos FROM hotjar.vw_cruzamento_ga4_mensal WHERE hj_respostas >= 10 ORDER BY ano_mes;
