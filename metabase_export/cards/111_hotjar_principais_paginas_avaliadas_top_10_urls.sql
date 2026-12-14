-- Card ID: 111
-- Name: Hotjar — Principais Páginas Avaliadas (Top 10 URLs)
-- Display: table
-- Collection ID: None

SELECT
  REGEXP_REPLACE(SPLIT_PART(url_pagina, '?', 1), '^https?://[^/]+', '') AS pagina,
  COUNT(*) AS respostas,
  ROUND(AVG(q1_avaliacao_1a5)::numeric, 2) AS nota_media
FROM hotjar.respostas_v3
WHERE url_pagina IS NOT NULL AND TRIM(url_pagina) <> ''
GROUP BY 1
ORDER BY respostas DESC
LIMIT 10;
