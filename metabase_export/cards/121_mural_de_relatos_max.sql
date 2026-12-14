-- Card ID: 121
-- Name: Mural de Relatos MAX
-- Display: table
-- Collection ID: None

SELECT data_hora_fortaleza::date AS data, q1_avaliacao_1a5 AS nota,
  CASE
    WHEN q1_avaliacao_1a5 >= 4 THEN 'Satisfação / Facilidade'
    WHEN q1_avaliacao_1a5 = 3 THEN 'Neutro / Confusão Moderada'
    WHEN q2_comentario ~* '(senha|login|acesso|entrar|cadastro)' THEN 'Frustração: Acesso / Senha'
    WHEN q2_comentario ~* '(erro|bug|trava|lento|não consigo|nao consigo|difícil|dificil)' THEN 'Frustração: Usabilidade / Erro'
    ELSE 'Insatisfação Geral'
  END AS categoria_max,
  q2_comentario AS relato
FROM hotjar.respostas_v3
WHERE q2_comentario IS NOT NULL AND TRIM(q2_comentario) <> ''
ORDER BY data_hora_fortaleza DESC;
