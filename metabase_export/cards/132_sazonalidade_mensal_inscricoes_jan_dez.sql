-- Card ID: 132
-- Name: Sazonalidade Mensal — Inscrições (Jan–Dez)
-- Display: bar
-- Collection ID: None

SELECT
  EXTRACT(MONTH FROM create_timestamp)::int AS mes_num,
  TO_CHAR(create_timestamp, 'TMMon') AS mes,
  COUNT(*) AS total_inscricoes
FROM registration
GROUP BY 1, 2
ORDER BY 1 ASC;
