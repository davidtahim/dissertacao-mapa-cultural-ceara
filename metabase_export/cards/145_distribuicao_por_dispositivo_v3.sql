-- Card ID: 145
-- Name: Distribuição por Dispositivo (v3)
-- Display: pie
-- Collection ID: None

SELECT
    COALESCE(NULLIF(TRIM(dispositivo), ''), '(não informado)') AS dispositivo,
    COUNT(*) AS total_respostas
FROM hotjar.respostas_v3
GROUP BY 1
ORDER BY total_respostas DESC;
