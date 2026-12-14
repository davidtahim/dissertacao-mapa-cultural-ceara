-- Card ID: 134
-- Name: Dispersão — IDHM 2010 × Equipamentos Culturais por Município (Ceará)
-- Display: scatter
-- Collection ID: None

WITH mun_norm AS (
  SELECT DISTINCT ON (s.id)
    s.id AS space_id,
    INITCAP(LOWER(TRIM(
      REGEXP_REPLACE(
        REGEXP_REPLACE(
          REGEXP_REPLACE(sm.value, '\.+$', '', 'g'),
          '\s*(/|-|,|\()\s*CE\s*\)?\s*$', '', 'i'
        ),
        '\s+', ' ', 'g'
      )
    ))) AS mun_norm
  FROM space s
  JOIN space_meta sm
    ON sm.object_id = s.id
   AND sm.key = 'En_Municipio'
  WHERE s.status = 1
    AND sm.value IS NOT NULL
    AND TRIM(sm.value) <> ''
  ORDER BY s.id, sm.id DESC
),
espacos_por_mun AS (
  SELECT
    mun_norm,
    COUNT(DISTINCT space_id) AS qtd_equipamentos
  FROM mun_norm
  GROUP BY mun_norm
)
SELECT
  i.ibge,
  i.municipio,
  i.faixa_idhm,
  i.idhm_2010,
  COALESCE(e.qtd_equipamentos, 0) AS qtd_equipamentos
FROM public.idhm_municipios_ceara i
LEFT JOIN espacos_por_mun e
  ON INITCAP(LOWER(TRIM(i.municipio))) = e.mun_norm
ORDER BY qtd_equipamentos DESC, i.idhm_2010 DESC;
