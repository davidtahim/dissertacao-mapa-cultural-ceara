-- Card ID: 144
-- Name: Relatos por Seção (v3)
-- Display: table
-- Collection ID: None

SELECT
    COALESCE(NULLIF(TRIM(pagina_secao), ''), '(não informado)') AS secao,
    COUNT(*) AS total_respostas,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(q2_comentario), '') IS NOT NULL) AS com_comentario,
    COUNT(*) FILTER (WHERE tem_captura_tela IS TRUE) AS com_captura_tela
FROM hotjar.respostas_v3
GROUP BY 1
ORDER BY total_respostas DESC;
