-- Card ID: 133
-- Name: IDHM 2010 — Municípios do Ceará (PNUD/Ipea/FJP)
-- Display: map
-- Collection ID: None

SELECT
  ibge,
  municipio,
  idhm_2010,
  faixa_idhm
FROM public.idhm_municipios_ceara
ORDER BY idhm_2010 DESC;
