-- Card ID: 106
-- Name: 184 municipios com Usuarios Ativos
-- Display: map
-- Collection ID: None

-- QUERY COMPLETA (MAPA) com TODOS os VALUES (184/184) por NOME (Região de Planejamento)
-- + contagem de usuários LGPD ativos por município
-- + filtro opcional por região: {{regiao_cod}}
--
-- Observações importantes do seu VALUES:
-- - Você resolveu o match de Itapagé (com G) e Jaguaretama (sem acento).
-- - Você mantém 'Ipú' e 'Ipu' (duplicado). Não atrapalha porque eu uso DISTINCT ON (ibge),
--   mas pode remover se quiser (deixe só "Ipu" ou só "Ipú").
-- - Santa Quitéria: aqui está somente na Região 10 (como você ajustou antes).
--
-- Caso seu banco não tenha a extensão unaccent, eu não uso unaccent aqui; uso o mesmo método
-- INITCAP/LOWER/TRIM que você já vinha usando.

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

regiao_por_nome AS (
  SELECT *
  FROM (
    VALUES
      -- (municipio_nome, regiao_cod, regiao_nome)

      -- 1) Cariri (27)
      ('Abaiara', 1, 'Cariri'),
      ('Altaneira', 1, 'Cariri'),
      ('Antonina do Norte', 1, 'Cariri'),
      ('Araripe', 1, 'Cariri'),
      ('Assaré', 1, 'Cariri'),
      ('Aurora', 1, 'Cariri'),
      ('Barbalha', 1, 'Cariri'),
      ('Barro', 1, 'Cariri'),
      ('Brejo Santo', 1, 'Cariri'),
      ('Campos Sales', 1, 'Cariri'),
      ('Caririaçu', 1, 'Cariri'),
      ('Crato', 1, 'Cariri'),
      ('Farias Brito', 1, 'Cariri'),
      ('Granjeiro', 1, 'Cariri'),
      ('Jardim', 1, 'Cariri'),
      ('Jati', 1, 'Cariri'),
      ('Juazeiro do Norte', 1, 'Cariri'),
      ('Mauriti', 1, 'Cariri'),
      ('Milagres', 1, 'Cariri'),
      ('Missão Velha', 1, 'Cariri'),
      ('Nova Olinda', 1, 'Cariri'),
      ('Penaforte', 1, 'Cariri'),
      ('Porteiras', 1, 'Cariri'),
      ('Potengi', 1, 'Cariri'),
      ('Salitre', 1, 'Cariri'),
      ('Santana do Cariri', 1, 'Cariri'),
      ('Tarrafas', 1, 'Cariri'),

      -- 2) Centro Sul (15)
      ('Acopiara', 2, 'Centro Sul'),
      ('Baixio', 2, 'Centro Sul'),
      ('Cariús', 2, 'Centro Sul'),
      ('Catarina', 2, 'Centro Sul'),
      ('Cedro', 2, 'Centro Sul'),
      ('Icó', 2, 'Centro Sul'),
      ('Iguatu', 2, 'Centro Sul'),
      ('Ipaumirim', 2, 'Centro Sul'),
      ('Jucás', 2, 'Centro Sul'),
      ('Lavras da Mangabeira', 2, 'Centro Sul'),
      ('Orós', 2, 'Centro Sul'),
      ('Quixelô', 2, 'Centro Sul'),
      ('Saboeiro', 2, 'Centro Sul'),
      ('Umari', 2, 'Centro Sul'),
      ('Várzea Alegre', 2, 'Centro Sul'),

      -- 3) Grande Fortaleza (19)
      ('Aquiraz', 3, 'Grande Fortaleza'),
      ('Cascavel', 3, 'Grande Fortaleza'),
      ('Caucaia', 3, 'Grande Fortaleza'),
      ('Chorozinho', 3, 'Grande Fortaleza'),
      ('Eusébio', 3, 'Grande Fortaleza'),
      ('Fortaleza', 3, 'Grande Fortaleza'),
      ('Guaiúba', 3, 'Grande Fortaleza'),
      ('Horizonte', 3, 'Grande Fortaleza'),
      ('Itaitinga', 3, 'Grande Fortaleza'),
      ('Maracanaú', 3, 'Grande Fortaleza'),
      ('Maranguape', 3, 'Grande Fortaleza'),
      ('Pacajus', 3, 'Grande Fortaleza'),
      ('Pacatuba', 3, 'Grande Fortaleza'),
      ('Palmácia', 3, 'Grande Fortaleza'),
      ('Paracuru', 3, 'Grande Fortaleza'),
      ('Paraipaba', 3, 'Grande Fortaleza'),
      ('Pindoretama', 3, 'Grande Fortaleza'),
      ('São Gonçalo do Amarante', 3, 'Grande Fortaleza'),
      ('Trairi', 3, 'Grande Fortaleza'),

      -- 4) Litoral Leste (6)
      ('Aracati', 4, 'Litoral Leste'),
      ('Beberibe', 4, 'Litoral Leste'),
      ('Fortim', 4, 'Litoral Leste'),
      ('Icapuí', 4, 'Litoral Leste'),
      ('Itaiçaba', 4, 'Litoral Leste'),
      ('Jaguaruana', 4, 'Litoral Leste'),

      -- 5) Litoral Norte (10)  -- + Marco
      ('Acaraú', 5, 'Litoral Norte'),
      ('Barroquinha', 5, 'Litoral Norte'),
      ('Bela Cruz', 5, 'Litoral Norte'),
      ('Camocim', 5, 'Litoral Norte'),
      ('Chaval', 5, 'Litoral Norte'),
      ('Cruz', 5, 'Litoral Norte'),
      ('Granja', 5, 'Litoral Norte'),
      ('Itarema', 5, 'Litoral Norte'),
      ('Jijoca de Jericoacoara', 5, 'Litoral Norte'),
      ('Marco', 5, 'Litoral Norte'),

      -- 6) Litoral Oeste / Vale do Curu (14)
      ('Amontada', 6, 'Litoral Oeste / Vale do Curu'),
      ('Apuiarés', 6, 'Litoral Oeste / Vale do Curu'),
      ('General Sampaio', 6, 'Litoral Oeste / Vale do Curu'),
      ('Irauçuba', 6, 'Litoral Oeste / Vale do Curu'),
      ('Itapagé', 6, 'Litoral Oeste / Vale do Curu'),
      ('Itapipoca', 6, 'Litoral Oeste / Vale do Curu'),
      ('Miraíma', 6, 'Litoral Oeste / Vale do Curu'),
      ('Morrinhos', 6, 'Litoral Oeste / Vale do Curu'),
      ('Pentecoste', 6, 'Litoral Oeste / Vale do Curu'),
      ('São Luís do Curu', 6, 'Litoral Oeste / Vale do Curu'),
      ('Tejuçuoca', 6, 'Litoral Oeste / Vale do Curu'),
      ('Tururu', 6, 'Litoral Oeste / Vale do Curu'),
      ('Umirim', 6, 'Litoral Oeste / Vale do Curu'),
      ('Uruburetama', 6, 'Litoral Oeste / Vale do Curu'),

      -- 7) Maciço de Baturité (13)
      ('Acarape', 7, 'Maciço de Baturité'),
      ('Aracoiaba', 7, 'Maciço de Baturité'),
      ('Aratuba', 7, 'Maciço de Baturité'),
      ('Barreira', 7, 'Maciço de Baturité'),
      ('Baturité', 7, 'Maciço de Baturité'),
      ('Capistrano', 7, 'Maciço de Baturité'),
      ('Guaramiranga', 7, 'Maciço de Baturité'),
      ('Itapiúna', 7, 'Maciço de Baturité'),
      ('Mulungu', 7, 'Maciço de Baturité'),
      ('Ocara', 7, 'Maciço de Baturité'),
      ('Pacoti', 7, 'Maciço de Baturité'),
      ('Palmácia', 7, 'Maciço de Baturité'),
      ('Redenção', 7, 'Maciço de Baturité'),

      -- 8) Serra da Ibiapaba (11) -- + Ipu
      ('Carnaubal', 8, 'Serra da Ibiapaba'),
      ('Croatá', 8, 'Serra da Ibiapaba'),
      ('Guaraciaba do Norte', 8, 'Serra da Ibiapaba'),
      ('Ibiapina', 8, 'Serra da Ibiapaba'),
      ('Ipueiras', 8, 'Serra da Ibiapaba'),
      ('Ipú', 8, 'Serra da Ibiapaba'),
      ('Ipu', 8, 'Serra da Ibiapaba'),
      ('São Benedito', 8, 'Serra da Ibiapaba'),
      ('Tianguá', 8, 'Serra da Ibiapaba'),
      ('Ubajara', 8, 'Serra da Ibiapaba'),
      ('Viçosa do Ceará', 8, 'Serra da Ibiapaba'),

      -- 9) Sertão Central (14)
      ('Banabuiú', 9, 'Sertão Central'),
      ('Boa Viagem', 9, 'Sertão Central'),
      ('Choró', 9, 'Sertão Central'),
      ('Deputado Irapuan Pinheiro', 9, 'Sertão Central'),
      ('Ibaretama', 9, 'Sertão Central'),
      ('Ibicuitinga', 9, 'Sertão Central'),
      ('Milhã', 9, 'Sertão Central'),
      ('Mombaça', 9, 'Sertão Central'),
      ('Pedra Branca', 9, 'Sertão Central'),
      ('Piquet Carneiro', 9, 'Sertão Central'),
      ('Quixeramobim', 9, 'Sertão Central'),
      ('Quixadá', 9, 'Sertão Central'),
      ('Senador Pompeu', 9, 'Sertão Central'),
      ('Solonópole', 9, 'Sertão Central'),

      -- 10) Sertão de Canindé (6)
      ('Canindé', 10, 'Sertão de Canindé'),
      ('Caridade', 10, 'Sertão de Canindé'),
      ('Itatira', 10, 'Sertão de Canindé'),
      ('Madalena', 10, 'Sertão de Canindé'),
      ('Paramoti', 10, 'Sertão de Canindé'),
      ('Santa Quitéria', 10, 'Sertão de Canindé'),

      -- 11) Sertão de Crateús (13)
      ('Ararendá', 11, 'Sertão de Crateús'),
      ('Catunda', 11, 'Sertão de Crateús'),
      ('Crateús', 11, 'Sertão de Crateús'),
      ('Hidrolândia', 11, 'Sertão de Crateús'),
      ('Independência', 11, 'Sertão de Crateús'),
      ('Ipaporanga', 11, 'Sertão de Crateús'),
      ('Monsenhor Tabosa', 11, 'Sertão de Crateús'),
      ('Nova Russas', 11, 'Sertão de Crateús'),
      ('Novo Oriente', 11, 'Sertão de Crateús'),
      ('Poranga', 11, 'Sertão de Crateús'),
      ('Quiterianópolis', 11, 'Sertão de Crateús'),
      ('Tamboril', 11, 'Sertão de Crateús'),
      ('Tauá', 11, 'Sertão de Crateús'),

      -- 12) Sertão de Sobral (20)
      ('Alcântaras', 12, 'Sertão de Sobral'),
      ('Cariré', 12, 'Sertão de Sobral'),
      ('Coreaú', 12, 'Sertão de Sobral'),
      ('Forquilha', 12, 'Sertão de Sobral'),
      ('Frecheirinha', 12, 'Sertão de Sobral'),
      ('Graça', 12, 'Sertão de Sobral'),
      ('Groaíras', 12, 'Sertão de Sobral'),
      ('Massapê', 12, 'Sertão de Sobral'),
      ('Martinópole', 12, 'Sertão de Sobral'),
      ('Meruoca', 12, 'Sertão de Sobral'),
      ('Moraújo', 12, 'Sertão de Sobral'),
      ('Mucambo', 12, 'Sertão de Sobral'),
      ('Pacujá', 12, 'Sertão de Sobral'),
      ('Pires Ferreira', 12, 'Sertão de Sobral'),
      ('Reriutaba', 12, 'Sertão de Sobral'),
      ('Santana do Acaraú', 12, 'Sertão de Sobral'),
      ('Senador Sá', 12, 'Sertão de Sobral'),
      ('Sobral', 12, 'Sertão de Sobral'),
      ('Uruoca', 12, 'Sertão de Sobral'),
      ('Varjota', 12, 'Sertão de Sobral'),

      -- 13) Vale do Jaguaribe (16) -- + Jaguaretama
      ('Alto Santo', 13, 'Vale do Jaguaribe'),
      ('Ererê', 13, 'Vale do Jaguaribe'),
      ('Iracema', 13, 'Vale do Jaguaribe'),
      ('Jaguaribara', 13, 'Vale do Jaguaribe'),
      ('Jaguaribe', 13, 'Vale do Jaguaribe'),
      ('Jaguaruana', 13, 'Vale do Jaguaribe'),
      ('Jaguaretama', 13, 'Vale do Jaguaribe'),
      ('Limoeiro do Norte', 13, 'Vale do Jaguaribe'),
      ('Morada Nova', 13, 'Vale do Jaguaribe'),
      ('Palhano', 13, 'Vale do Jaguaribe'),
      ('Pereiro', 13, 'Vale do Jaguaribe'),
      ('Potiretama', 13, 'Vale do Jaguaribe'),
      ('Quixeré', 13, 'Vale do Jaguaribe'),
      ('Russas', 13, 'Vale do Jaguaribe'),
      ('São João do Jaguaribe', 13, 'Vale do Jaguaribe'),
      ('Tabuleiro do Norte', 13, 'Vale do Jaguaribe'),

      -- 14) Sertão dos Inhamuns (5)
      ('Aiuaba', 14, 'Sertão dos Inhamuns'),
      ('Arneiroz', 14, 'Sertão dos Inhamuns'),
      ('Parambu', 14, 'Sertão dos Inhamuns'),
      ('Saboeiro', 14, 'Sertão dos Inhamuns'),
      ('Tauá', 14, 'Sertão dos Inhamuns')
  ) AS t(municipio_nome, regiao_cod, regiao_nome)
),

regiao_por_ibge AS (
  SELECT DISTINCT ON (m.cd_geocodm::text)
    m.cd_geocodm::text AS ibge,
    m.nm_municip       AS municipio,
    r.regiao_cod,
    r.regiao_nome
  FROM regiao_por_nome r
  JOIN public._municipios m
    ON INITCAP(LOWER(TRIM(m.nm_municip))) = INITCAP(LOWER(TRIM(r.municipio_nome)))
  ORDER BY m.cd_geocodm::text, r.regiao_cod
),

municipios_da_regiao AS (
  SELECT
    r.regiao_cod,
    r.regiao_nome,
    m.cd_geocodm::text AS ibge,
    m.nm_municip       AS municipio,
    m.geom             AS geom
  FROM public._municipios m
  JOIN regiao_por_ibge r
    ON r.ibge = m.cd_geocodm::text
  WHERE 1=1
    [[AND r.regiao_cod = {{regiao_cod}}]]
)

SELECT
  mdr.regiao_cod,
  mdr.regiao_nome,
  mdr.ibge,
  mdr.municipio,
  COALESCE(COUNT(DISTINCT ui.user_id), 0) AS count,
  mdr.geom
FROM municipios_da_regiao mdr
LEFT JOIN usuario_ibge ui
  ON ui.ibge = mdr.ibge
GROUP BY
  mdr.regiao_cod, mdr.regiao_nome, mdr.ibge, mdr.municipio, mdr.geom
ORDER BY
  mdr.regiao_cod,
  mdr.municipio;
