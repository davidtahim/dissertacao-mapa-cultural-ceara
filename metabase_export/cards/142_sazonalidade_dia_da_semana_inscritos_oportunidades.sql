-- Card ID: 142
-- Name: Sazonalidade — Dia da Semana (Inscritos × Oportunidades)
-- Display: bar
-- Collection ID: None

WITH opp AS (
  SELECT
    EXTRACT(ISODOW FROM COALESCE(registration_from, create_timestamp))::int AS dow,
    COUNT(*) AS oportunidades
  FROM opportunity
  WHERE COALESCE(registration_from, create_timestamp) IS NOT NULL
  GROUP BY 1
),
reg AS (
  SELECT
    EXTRACT(ISODOW FROM COALESCE(sent_timestamp, create_timestamp))::int AS dow,
    COUNT(*) AS inscricoes
  FROM registration
  WHERE COALESCE(sent_timestamp, create_timestamp) IS NOT NULL
  GROUP BY 1
),
dias(dow, dia_nome) AS (
  VALUES
    (1, '1 - Segunda'), (2, '2 - Terça'), (3, '3 - Quarta'),
    (4, '4 - Quinta'), (5, '5 - Sexta'), (6, '6 - Sábado'), (7, '7 - Domingo')
)
SELECT
  d.dia_nome AS dia_semana,
  COALESCE(o.oportunidades, 0) AS oportunidades,
  COALESCE(r.inscricoes, 0) AS inscricoes
FROM dias d
LEFT JOIN opp o ON o.dow = d.dow
LEFT JOIN reg r ON r.dow = d.dow
ORDER BY d.dow ASC;
