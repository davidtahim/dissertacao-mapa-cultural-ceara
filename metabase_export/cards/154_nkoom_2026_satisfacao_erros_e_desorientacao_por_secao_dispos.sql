-- Card ID: 154
-- Name: Nkoom (2026) — Satisfação, Erros e Desorientação por Seção × Dispositivo
-- Display: table
-- Collection ID: None

SELECT pagina_secao, dispositivo, total_respostas, media_q1, pct_insatisfeitos, pct_satisfeitos, n_comentarios, menc_erro_falha, pct_erro_nos_comentarios, menc_acesso_auth, menc_desorientacao, pct_desorientacao_nos_comentarios FROM hotjar.vw_nkoom_secao_dispositivo WHERE total_respostas >= 5 ORDER BY pct_insatisfeitos DESC, total_respostas DESC;
