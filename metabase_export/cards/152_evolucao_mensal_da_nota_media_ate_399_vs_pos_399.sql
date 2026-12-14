-- Card ID: 152
-- Name: Evolução Mensal da Nota Média (Até 399 vs Pós-399)
-- Display: line
-- Collection ID: None

SELECT TO_CHAR(data_hora_fortaleza, 'YYYY-MM') AS mes, ROUND(AVG(q1_avaliacao_1a5) FILTER (WHERE indice <= 399)::numeric, 2) AS media_ate_399, ROUND(AVG(q1_avaliacao_1a5) FILTER (WHERE indice > 399)::numeric, 2) AS media_pos_399 FROM hotjar.respostas_v3 GROUP BY 1 ORDER BY 1;
