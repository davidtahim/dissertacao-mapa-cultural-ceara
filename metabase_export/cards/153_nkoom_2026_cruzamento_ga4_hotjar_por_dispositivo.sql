-- Card ID: 153
-- Name: Nkoom (2026) — Cruzamento GA4 × Hotjar por Dispositivo
-- Display: table
-- Collection ID: None

SELECT dispositivo, ga4_active_users, ga4_sessions, ga4_engagement_rate_pct, ga4_pages_per_session, ga4_avg_dur_sec, hj_respostas, hj_media_q1, hj_pct_insatisfeitos, hj_pct_satisfeitos, hj_pct_erro_coment, hj_pct_desorient_coment FROM hotjar.vw_cruzamento_ga4_dispositivo;
