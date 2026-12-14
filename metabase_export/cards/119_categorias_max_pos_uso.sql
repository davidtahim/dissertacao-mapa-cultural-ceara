-- Card ID: 119
-- Name: Categorias MAX Pós-Uso
-- Display: bar
-- Collection ID: None

WITH max_classificado AS (
  SELECT
    CASE
      WHEN q1_avaliacao_1a5 >= 4 THEN 'Satisfação / Facilidade'
      WHEN q1_avaliacao_1a5 = 3 THEN 'Neutro / Confusão Moderada'
      WHEN q2_comentario ~* '(senha|login|acesso|entrar|cadastro)' THEN 'Frustração: Acesso / Senha'
      WHEN q2_comentario ~* '(erro|bug|trava|lento|não consigo|nao consigo|difícil|dificil)' THEN 'Frustração: Usabilidade / Erro'
      WHEN q1_avaliacao_1a5 <= 2 THEN 'Insatisfação Geral'
      ELSE 'Não Classificado'
    END AS categoria_max
  FROM hotjar.respostas_v3
)
SELECT categoria_max, COUNT(*) AS total, ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS percentual
FROM max_classificado
GROUP BY categoria_max
ORDER BY total DESC;
