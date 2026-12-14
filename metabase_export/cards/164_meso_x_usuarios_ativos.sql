-- Card ID: 164
-- Name: Meso x Usuários Ativos
-- Display: scalar
-- Collection ID: 5

-- Usuários LGPD ativos agrupados por meso_nome (usando o seu mapeamento meso_por_ibge via VALUES)

WITH usuarios_lgpd_ativos AS (
SELECT u.id AS user_id
FROM usr u
WHERE EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsOfUsage')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_privacyPolicy')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsUse')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'accountIsActive' AND um.value = '1')
),
municipio_por_usuario AS (
SELECT
ul.user_id,
NULLIF(MAX(CASE WHEN am.key = 'geoMunicipio' THEN am.value END), '') AS nomemunicipio
FROM usuarios_lgpd_ativos ul
LEFT JOIN agent a ON a.user_id = ul.user_id
LEFT JOIN agent_meta am ON am.object_id = a.id AND am.key = 'geoMunicipio'
GROUP BY ul.user_id
),
usuario_ibge AS (
SELECT
mp.user_id,
mgeo.cd_geocodm::text AS ibge
FROM municipio_por_usuario mp
JOIN public._municipios mgeo
ON INITCAP(LOWER(TRIM(mp.nomemunicipio))) = INITCAP(LOWER(TRIM(mgeo.nm_municip)))
WHERE mp.nomemunicipio IS NOT NULL
),

meso_por_ibge AS (
SELECT *
FROM (
VALUES
-- (meso_cod, meso_nome, ibge)
-- =====================================================
-- 1) CARIRI (27)
-- =====================================================
(1, 'Cariri', '2300101'),
(1, 'Cariri', '2300200'),
(1, 'Cariri', '2300309'),
(1, 'Cariri', '2300408'),
(1, 'Cariri', '2300507'),
(1, 'Cariri', '2300606'),
(1, 'Cariri', '2301901'),
(1, 'Cariri', '2302008'),
(1, 'Cariri', '2302503'),
(1, 'Cariri', '2302701'),
(1, 'Cariri', '2302909'),
(1, 'Cariri', '2304202'),
(1, 'Cariri', '2304301'),
(1, 'Cariri', '2304806'),
(1, 'Cariri', '2307106'),
(1, 'Cariri', '2307205'),
(1, 'Cariri', '2307304'),
(1, 'Cariri', '2308104'),
(1, 'Cariri', '2308302'),
(1, 'Cariri', '2308401'),
(1, 'Cariri', '2309201'),
(1, 'Cariri', '2310209'),
(1, 'Cariri', '2310506'),
(1, 'Cariri', '2310803'),
(1, 'Cariri', '2311207'),
(1, 'Cariri', '2311306'),
(1, 'Cariri', '2311405'),

-- =====================================================
-- 2) CENTRO SUL (15)
-- =====================================================
(2, 'Centro Sul', '2300705'),
(2, 'Centro Sul', '2301703'),
(2, 'Centro Sul', '2302800'),
(2, 'Centro Sul', '2303808'),
(2, 'Centro Sul', '2305407'),
(2, 'Centro Sul', '2305506'),
(2, 'Centro Sul', '2306009'),
(2, 'Centro Sul', '2307403'),
(2, 'Centro Sul', '2307502'),
(2, 'Centro Sul', '2308708'),
(2, 'Centro Sul', '2310001'),
(2, 'Centro Sul', '2310407'),
(2, 'Centro Sul', '2311900'),
(2, 'Centro Sul', '2314003'),
(2, 'Centro Sul', '2300309'),

-- =====================================================
-- 3) GRANDE FORTALEZA (19)
-- =====================================================
(3, 'Grande Fortaleza', '2301000'),
(3, 'Grande Fortaleza', '2303501'),
(3, 'Grande Fortaleza', '2303709'),
(3, 'Grande Fortaleza', '2303956'),
(3, 'Grande Fortaleza', '2304285'),
(3, 'Grande Fortaleza', '2304400'),
(3, 'Grande Fortaleza', '2304954'),
(3, 'Grande Fortaleza', '2305233'),
(3, 'Grande Fortaleza', '2306256'),
(3, 'Grande Fortaleza', '2307650'),
(3, 'Grande Fortaleza', '2307700'),
(3, 'Grande Fortaleza', '2309607'),
(3, 'Grande Fortaleza', '2309706'),
(3, 'Grande Fortaleza', '2309904'),
(3, 'Grande Fortaleza', '2310258'),
(3, 'Grande Fortaleza', '2310852'),
(3, 'Grande Fortaleza', '2312403'),
(3, 'Grande Fortaleza', '2313500'),
(3, 'Grande Fortaleza', '2309805'),

-- =====================================================
-- 4) LITORAL LESTE (6)
-- =====================================================
(4, 'Litoral Leste', '2301109'),
(4, 'Litoral Leste', '2302206'),
(4, 'Litoral Leste', '2304459'),
(4, 'Litoral Leste', '2305308'),
(4, 'Litoral Leste', '2306207'),
(4, 'Litoral Leste', '2306405'),

-- =====================================================
-- 5) LITORAL NORTE (9)
-- =====================================================
(5, 'Litoral Norte', '2300200'),
(5, 'Litoral Norte', '2302057'),
(5, 'Litoral Norte', '2302305'),
(5, 'Litoral Norte', '2302602'),
(5, 'Litoral Norte', '2303907'),
(5, 'Litoral Norte', '2304608'),
(5, 'Litoral Norte', '2304707'),
(5, 'Litoral Norte', '2306553'),
(5, 'Litoral Norte', '2307254'),

-- =====================================================
-- 6) LITORAL OESTE / VALE DO CURU (13)
-- =====================================================
(6, 'Litoral Oeste / Vale do Curu', '2300754'),
(6, 'Litoral Oeste / Vale do Curu', '2300903'),
(6, 'Litoral Oeste / Vale do Curu', '2303105'),
(6, 'Litoral Oeste / Vale do Curu', '2305001'),
(6, 'Litoral Oeste / Vale do Curu', '2306108'),
(6, 'Litoral Oeste / Vale do Curu', '2306306'),
(6, 'Litoral Oeste / Vale do Curu', '2306504'),
(6, 'Litoral Oeste / Vale do Curu', '2309607'),
(6, 'Litoral Oeste / Vale do Curu', '2310258'),
(6, 'Litoral Oeste / Vale do Curu', '2311959'),
(6, 'Litoral Oeste / Vale do Curu', '2313559'),
(6, 'Litoral Oeste / Vale do Curu', '2313757'),
(6, 'Litoral Oeste / Vale do Curu', '2313807'),

-- =====================================================
-- 7) MACIÇO DE BATURITÉ (13)
-- =====================================================
(7, 'Maciço de Baturité', '2300150'),
(7, 'Maciço de Baturité', '2301208'),
(7, 'Maciço de Baturité', '2301406'),
(7, 'Maciço de Baturité', '2301505'),
(7, 'Maciço de Baturité', '2301802'),
(7, 'Maciço de Baturité', '2302057'),
(7, 'Maciço de Baturité', '2304954'),
(7, 'Maciço de Baturité', '2305209'),
(7, 'Maciço de Baturité', '2307551'),
(7, 'Maciço de Baturité', '2309458'),
(7, 'Maciço de Baturité', '2310100'),
(7, 'Maciço de Baturité', '2311108'),
(7, 'Maciço de Baturité', '2311603'),

-- =====================================================
-- 8) SERRA DA IBIAPABA (10)
-- =====================================================
(8, 'Serra da Ibiapaba', '2303402'),
(8, 'Serra da Ibiapaba', '2304236'),
(8, 'Serra da Ibiapaba', '2305001'),
(8, 'Serra da Ibiapaba', '2305308'),
(8, 'Serra da Ibiapaba', '2305803'),
(8, 'Serra da Ibiapaba', '2311603'),
(8, 'Serra da Ibiapaba', '2313203'),
(8, 'Serra da Ibiapaba', '2313609'),
(8, 'Serra da Ibiapaba', '2314102'),
(8, 'Serra da Ibiapaba', '2307502'),

-- =====================================================
-- 9) SERTÃO CENTRAL (14)
-- =====================================================
(9, 'Sertão Central', '2301851'),
(9, 'Sertão Central', '2302404'),
(9, 'Sertão Central', '2303931'),
(9, 'Sertão Central', '2304269'),
(9, 'Sertão Central', '2304509'),
(9, 'Sertão Central', '2304608'),
(9, 'Sertão Central', '2307601'),
(9, 'Sertão Central', '2308005'),
(9, 'Sertão Central', '2310506'),
(9, 'Sertão Central', '2310902'),
(9, 'Sertão Central', '2311405'),
(9, 'Sertão Central', '2311504'),
(9, 'Sertão Central', '2312700'),
(9, 'Sertão Central', '2313005'),

-- =====================================================
-- 10) SERTÃO DE CANINDÉ (6)
-- =====================================================
(10, 'Sertão de Canindé', '2302800'),
(10, 'Sertão de Canindé', '2303006'),
(10, 'Sertão de Canindé', '2310258'),
(10, 'Sertão de Canindé', '2306603'),
(10, 'Sertão de Canindé', '2307635'),
(10, 'Sertão de Canindé', '2307908'),

-- =====================================================
-- 11) SERTÃO DE CRATEÚS (14)
-- =====================================================
(11, 'Sertão de Crateús', '2300804'),
(11, 'Sertão de Crateús', '2303931'),
(11, 'Sertão de Crateús', '2304103'),
(11, 'Sertão de Crateús', '2304350'),
(11, 'Sertão de Crateús', '2305605'),
(11, 'Sertão de Crateús', '2305654'),
(11, 'Sertão de Crateús', '2311009'),
(11, 'Sertão de Crateús', '2309409'),
(11, 'Sertão de Crateús', '2311108'),
(11, 'Sertão de Crateús', '2311264'),
(11, 'Sertão de Crateús', '2311603'),
(11, 'Sertão de Crateús', '2313302'),
(11, 'Sertão de Crateús', '2312205'),
(11, 'Sertão de Crateús', '2307908'),

-- =====================================================
-- 12) SERTÃO DE SOBRAL (18)
-- =====================================================
(12, 'Sertão de Sobral', '2300507'),
(12, 'Sertão de Sobral', '2301505'),
(12, 'Sertão de Sobral', '2301950'),
(12, 'Sertão de Sobral', '2304350'),
(12, 'Sertão de Sobral', '2304657'),
(12, 'Sertão de Sobral', '2304905'),
(12, 'Sertão de Sobral', '2305001'),
(12, 'Sertão de Sobral', '2308005'),
(12, 'Sertão de Sobral', '2308203'),
(12, 'Sertão de Sobral', '2309003'),
(12, 'Sertão de Sobral', '2310100'),
(12, 'Sertão de Sobral', '2312007'),
(12, 'Sertão de Sobral', '2312106'),
(12, 'Sertão de Sobral', '2313203'),
(12, 'Sertão de Sobral', '2313351'),
(12, 'Sertão de Sobral', '2313500'),
(12, 'Sertão de Sobral', '2313609'),
(12, 'Sertão de Sobral', '2313955'),

-- =====================================================
-- 13) VALE DO JAGUARIBE (15)
-- =====================================================
(13, 'Vale do Jaguaribe', '2300705'),
(13, 'Vale do Jaguaribe', '2304277'),
(13, 'Vale do Jaguaribe', '2306009'),
(13, 'Vale do Jaguaribe', '2306801'),
(13, 'Vale do Jaguaribe', '2306900'),
(13, 'Vale do Jaguaribe', '2307007'),
(13, 'Vale do Jaguaribe', '2307601'),
(13, 'Vale do Jaguaribe', '2307700'),
(13, 'Vale do Jaguaribe', '2310001'),
(13, 'Vale do Jaguaribe', '2310100'),
(13, 'Vale do Jaguaribe', '2310704'),
(13, 'Vale do Jaguaribe', '2311001'),
(13, 'Vale do Jaguaribe', '2311801'),
(13, 'Vale do Jaguaribe', '2312106'),
(13, 'Vale do Jaguaribe', '2313104'),

-- =====================================================
-- 14) SERTÃO DOS INHAMUNS (5)
-- =====================================================
(14, 'Sertão dos Inhamuns', '2300408'),
(14, 'Sertão dos Inhamuns', '2301000'),
(14, 'Sertão dos Inhamuns', '2310308'),
(14, 'Sertão dos Inhamuns', '2311264'),
(14, 'Sertão dos Inhamuns', '2313302')
) AS t(meso_cod, meso_nome, ibge)
)

SELECT
m.meso_nome,
COUNT(DISTINCT ui.user_id) AS count
FROM public._municipios mun
JOIN meso_por_ibge m
ON m.ibge = mun.cd_geocodm::text
LEFT JOIN (
WITH usuarios_lgpd_ativos AS (
SELECT u.id AS user_id
FROM usr u
WHERE EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsOfUsage')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_privacyPolicy')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsUse')
AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'accountIsActive' AND um.value = '1')
),
municipio_por_usuario AS (
SELECT
ul.user_id,
NULLIF(MAX(CASE WHEN am.key = 'geoMunicipio' THEN am.value END), '') AS nomemunicipio
FROM usuarios_lgpd_ativos ul
LEFT JOIN agent a ON a.user_id = ul.user_id
LEFT JOIN agent_meta am ON am.object_id = a.id AND am.key = 'geoMunicipio'
GROUP BY ul.user_id
)
SELECT
mp.user_id,
mgeo.cd_geocodm::text AS ibge
FROM municipio_por_usuario mp
JOIN public._municipios mgeo
ON INITCAP(LOWER(TRIM(mp.nomemunicipio))) = INITCAP(LOWER(TRIM(mgeo.nm_municip)))
WHERE mp.nomemunicipio IS NOT NULL
) ui
ON ui.ibge = mun.cd_geocodm::text
GROUP BY m.meso_nome
ORDER BY count DESC, m.meso_nome ASC;
