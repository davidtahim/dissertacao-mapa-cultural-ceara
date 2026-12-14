-- Card ID: 155
-- Name: Nkoom (2026) — Top Seções Críticas (% Insatisfeitos, n >= 10)
-- Display: row
-- Collection ID: None

SELECT pagina_secao || ' (' || dispositivo || ')' AS secao_dispositivo, pct_insatisfeitos FROM hotjar.vw_nkoom_secao_dispositivo WHERE total_respostas >= 10 ORDER BY pct_insatisfeitos DESC;
