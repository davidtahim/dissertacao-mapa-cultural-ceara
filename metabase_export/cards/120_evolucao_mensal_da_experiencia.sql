-- Card ID: 120
-- Name: Evolução Mensal da Experiência
-- Display: line
-- Collection ID: None

SELECT DATE_TRUNC('month', data_hora_fortaleza)::date AS mes, COUNT(*) AS total_respostas, ROUND(AVG(q1_avaliacao_1a5)::numeric, 2) AS media_experiencia
FROM hotjar.respostas_v3
GROUP BY 1
ORDER BY 1;
