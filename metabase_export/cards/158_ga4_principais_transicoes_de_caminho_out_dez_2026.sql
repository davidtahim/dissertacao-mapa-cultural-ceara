-- Card ID: 158
-- Name: GA4 — Principais Transições de Caminho (out–dez/2026)
-- Display: sankey
-- Collection ID: None

SELECT
  etapa,
  CASE etapa
    WHEN 'Etapa +1' THEN CASE WHEN origem = 'session_start' THEN 'session_start' ELSE 'Partida: ' || origem END
    WHEN 'Etapa +2' THEN 'E1: ' || REGEXP_REPLACE(origem, '^.* -> ', '')
    WHEN 'Etapa +3' THEN 'E2: ' || REGEXP_REPLACE(origem, '^.* -> ', '')
    WHEN 'Etapa +4' THEN 'E3: ' || REGEXP_REPLACE(origem, '^.* -> ', '')
    ELSE origem
  END AS origem,
  CASE etapa
    WHEN 'Etapa +1' THEN 'E1: ' || destino
    WHEN 'Etapa +2' THEN 'E2: ' || destino
    WHEN 'Etapa +3' THEN 'E3: ' || destino
    WHEN 'Etapa +4' THEN 'E4: ' || destino
    ELSE destino
  END AS destino,
  eventos
FROM ga4.caminho_transicoes
ORDER BY etapa, eventos DESC;
