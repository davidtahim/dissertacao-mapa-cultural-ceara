-- Card ID: 131
-- Name: Sazonalidade Mensal — Oportunidades (Jan–Dez)
-- Display: bar
-- Collection ID: None

SELECT
  EXTRACT(MONTH FROM create_timestamp)::int AS mes_num,
  TO_CHAR(create_timestamp, 'TMMon') AS mes,
  COUNT(*) AS total_oportunidades
FROM opportunity
GROUP BY 1, 2
ORDER BY 1 ASC;
