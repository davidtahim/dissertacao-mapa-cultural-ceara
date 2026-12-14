-- Card ID: 149
-- Name: Distribuição das Notas (1 a 5): 399 vs 800 (%)
-- Display: bar
-- Collection ID: None

SELECT CASE q1_avaliacao_1a5 WHEN 1 THEN '1 - Muito ruim' WHEN 2 THEN '2 - Ruim' WHEN 3 THEN '3 - Neutro' WHEN 4 THEN '4 - Bom' WHEN 5 THEN '5 - Excelente' END AS nota, ROUND(100.0 * COUNT(*) FILTER (WHERE indice <= 399) / 399, 2) AS pct_399_primeiras, ROUND(100.0 * COUNT(*) / 800, 2) AS pct_800_total, ROUND(100.0 * COUNT(*) FILTER (WHERE indice > 399) / 401, 2) AS pct_401_novas FROM hotjar.respostas_v3 GROUP BY q1_avaliacao_1a5 ORDER BY q1_avaliacao_1a5;
