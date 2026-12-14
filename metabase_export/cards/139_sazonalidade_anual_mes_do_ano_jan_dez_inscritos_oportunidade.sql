-- Card ID: 139
-- Name: Sazonalidade Anual — Mês do Ano (Jan–Dez): Inscritos × Oportunidades
-- Display: line
-- Collection ID: None

WITH opp_mes AS (
  SELECT
    EXTRACT(MONTH FROM COALESCE(registration_from, create_timestamp))::int AS mes_num,
    COUNT(*) AS oportunidades
  FROM opportunity
  WHERE COALESCE(registration_from, create_timestamp) IS NOT NULL
  GROUP BY 1
),
reg_mes AS (
  SELECT
    EXTRACT(MONTH FROM COALESCE(sent_timestamp, create_timestamp))::int AS mes_num,
    COUNT(*) AS inscricoes
  FROM registration
  WHERE COALESCE(sent_timestamp, create_timestamp) IS NOT NULL
  GROUP BY 1
),
meses(mes_num, mes_nome) AS (
  VALUES
    (1, '01 - Jan'), (2, '02 - Fev'), (3, '03 - Mar'), (4, '04 - Abr'),
    (5, '05 - Mai'), (6, '06 - Jun'), (7, '07 - Jul'), (8, '08 - Ago'),
    (9, '09 - Set'), (10, '10 - Out'), (11, '11 - Nov'), (12, '12 - Dez')
)
SELECT
  m.mes_nome AS mes,
  COALESCE(o.oportunidades, 0) AS oportunidades,
  COALESCE(r.inscricoes, 0) AS inscricoes
FROM meses m
LEFT JOIN opp_mes o ON o.mes_num = m.mes_num
LEFT JOIN reg_mes r ON r.mes_num = m.mes_num
ORDER BY m.mes_num ASC;
