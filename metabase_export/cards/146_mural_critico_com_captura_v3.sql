-- Card ID: 146
-- Name: Mural Crítico com Captura (v3)
-- Display: table
-- Collection ID: None

SELECT
    id_resposta,
    data_hora_fortaleza,
    pagina_secao,
    dispositivo,
    q1_avaliacao_1a5,
    hotjar_user_curto,
    q2_comentario,
    url_captura,
    arquivo_captura
FROM hotjar.respostas_v3
WHERE tem_captura_tela IS TRUE
  AND (
    q1_avaliacao_1a5 <= 2
    OR q2_comentario ~* '(erro|não consigo|nao consigo|dificuldade|problema|senha|trav|lento|bug|não entra|nao entra|falha|nao envia|não envia|nao salva|não salva)'
  )
ORDER BY data_hora_fortaleza DESC;
