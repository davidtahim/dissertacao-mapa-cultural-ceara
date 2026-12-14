-- Card ID: 151
-- Name: Comparativo por Dispositivo: 399 vs 800
-- Display: table
-- Collection ID: None

SELECT COALESCE(NULLIF(TRIM(dispositivo), ''), '(não informado)') AS dispositivo, COUNT(*) FILTER (WHERE indice <= 399) AS qtd_399, ROUND(AVG(q1_avaliacao_1a5) FILTER (WHERE indice <= 399)::numeric, 2) AS media_399, COUNT(*) AS qtd_800, ROUND(AVG(q1_avaliacao_1a5)::numeric, 2) AS media_800, ROUND((AVG(q1_avaliacao_1a5) - AVG(q1_avaliacao_1a5) FILTER (WHERE indice <= 399))::numeric, 2) AS variacao, CASE WHEN AVG(q1_avaliacao_1a5) - AVG(q1_avaliacao_1a5) FILTER (WHERE indice <= 399) >= 0.05 THEN 'Melhorou' WHEN AVG(q1_avaliacao_1a5) - AVG(q1_avaliacao_1a5) FILTER (WHERE indice <= 399) <= -0.05 THEN 'Piorou' ELSE 'Estável' END AS tendencia FROM hotjar.respostas_v3 GROUP BY 1 ORDER BY qtd_800 DESC;
