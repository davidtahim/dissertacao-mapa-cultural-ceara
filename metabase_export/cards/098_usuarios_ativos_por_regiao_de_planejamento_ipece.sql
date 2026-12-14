-- Card ID: 98
-- Name: Usuários Ativos por Região de Planejamento (IPECE)
-- Display: map
-- Collection ID: None

WITH aceites AS (
  SELECT DISTINCT
    u.id AS user_id,
    u.profile_id AS codigo_agente
  FROM usr u
  JOIN user_meta um1 ON um1.object_id = u.id AND um1.key = 'lgpd_termsOfUsage'
  JOIN user_meta um2 ON um2.object_id = u.id AND um2.key = 'lgpd_privacyPolicy'
  JOIN user_meta um3 ON um3.object_id = u.id AND um3.key = 'lgpd_termsUse'
  JOIN user_meta um4 ON um4.object_id = u.id AND um4.key = 'accountIsActive' AND um4.value = '1'
  WHERE u.create_timestamp < TIMESTAMP '2026-03-01 00:00:00'
),
mun_raw AS (
  SELECT DISTINCT ON (ac.user_id)
    ac.user_id,
    INITCAP(LOWER(TRIM(
      REGEXP_REPLACE(
        REGEXP_REPLACE(
          REGEXP_REPLACE(am.value, '\.+$', '', 'g'),
          '\s*(/|-|,|\()\s*CE\s*\)?\s*$', '', 'i'
        ),
        '\s+', ' ', 'g'
      )
    ))) AS mun_norm
  FROM aceites ac
  JOIN agent_meta am
    ON am.object_id = ac.codigo_agente
   AND am.key = 'En_Municipio'
  WHERE am.value IS NOT NULL AND TRIM(am.value) <> ''
  ORDER BY ac.user_id, am.id DESC
),
regiao_por_nome(municipio_nome, regiao_cod, regiao_nome) AS (
  VALUES
    ('Abaiara', 1, 'Cariri'), ('Altaneira', 1, 'Cariri'), ('Antonina do Norte', 1, 'Cariri'),
    ('Araripe', 1, 'Cariri'), ('Assaré', 1, 'Cariri'), ('Aurora', 1, 'Cariri'),
    ('Barbalha', 1, 'Cariri'), ('Barro', 1, 'Cariri'), ('Brejo Santo', 1, 'Cariri'),
    ('Campos Sales', 1, 'Cariri'), ('Caririaçu', 1, 'Cariri'), ('Crato', 1, 'Cariri'),
    ('Farias Brito', 1, 'Cariri'), ('Granjeiro', 1, 'Cariri'), ('Jardim', 1, 'Cariri'),
    ('Jati', 1, 'Cariri'), ('Juazeiro do Norte', 1, 'Cariri'), ('Mauriti', 1, 'Cariri'),
    ('Milagres', 1, 'Cariri'), ('Missão Velha', 1, 'Cariri'), ('Nova Olinda', 1, 'Cariri'),
    ('Penaforte', 1, 'Cariri'), ('Porteiras', 1, 'Cariri'), ('Potengi', 1, 'Cariri'),
    ('Salitre', 1, 'Cariri'), ('Santana do Cariri', 1, 'Cariri'), ('Tarrafas', 1, 'Cariri'),
    ('Acopiara', 2, 'Centro-Sul'), ('Baixio', 2, 'Centro-Sul'), ('Cariús', 2, 'Centro-Sul'),
    ('Catarina', 2, 'Centro-Sul'), ('Cedro', 2, 'Centro-Sul'), ('Icó', 2, 'Centro-Sul'),
    ('Iguatu', 2, 'Centro-Sul'), ('Ipaumirim', 2, 'Centro-Sul'), ('Jucás', 2, 'Centro-Sul'),
    ('Lavras da Mangabeira', 2, 'Centro-Sul'), ('Orós', 2, 'Centro-Sul'), ('Quixelô', 2, 'Centro-Sul'),
    ('Saboeiro', 2, 'Centro-Sul'), ('Umari', 2, 'Centro-Sul'), ('Várzea Alegre', 2, 'Centro-Sul'),
    ('Aquiraz', 3, 'Grande Fortaleza'), ('Cascavel', 3, 'Grande Fortaleza'), ('Caucaia', 3, 'Grande Fortaleza'),
    ('Chorozinho', 3, 'Grande Fortaleza'), ('Eusébio', 3, 'Grande Fortaleza'), ('Fortaleza', 3, 'Grande Fortaleza'),
    ('Guaiúba', 3, 'Grande Fortaleza'), ('Horizonte', 3, 'Grande Fortaleza'), ('Itaitinga', 3, 'Grande Fortaleza'),
    ('Maracanaú', 3, 'Grande Fortaleza'), ('Maranguape', 3, 'Grande Fortaleza'), ('Pacajus', 3, 'Grande Fortaleza'),
    ('Pacatuba', 3, 'Grande Fortaleza'), ('Paracuru', 3, 'Grande Fortaleza'), ('Paraipaba', 3, 'Grande Fortaleza'),
    ('Pindoretama', 3, 'Grande Fortaleza'), ('São Gonçalo do Amarante', 3, 'Grande Fortaleza'),
    ('São Luís do Curu', 3, 'Grande Fortaleza'), ('Trairi', 3, 'Grande Fortaleza'),
    ('Aracati', 4, 'Litoral Leste'), ('Beberibe', 4, 'Litoral Leste'), ('Fortim', 4, 'Litoral Leste'),
    ('Icapuí', 4, 'Litoral Leste'), ('Itaiçaba', 4, 'Litoral Leste'), ('Jaguaruana', 4, 'Litoral Leste'),
    ('Acaraú', 5, 'Litoral Norte'), ('Barroquinha', 5, 'Litoral Norte'), ('Bela Cruz', 5, 'Litoral Norte'),
    ('Camocim', 5, 'Litoral Norte'), ('Chaval', 5, 'Litoral Norte'), ('Cruz', 5, 'Litoral Norte'),
    ('Granja', 5, 'Litoral Norte'), ('Itarema', 5, 'Litoral Norte'), ('Jijoca de Jericoacoara', 5, 'Litoral Norte'),
    ('Marco', 5, 'Litoral Norte'),
    ('Amontada', 6, 'Litoral Oeste / Vale do Curu'), ('Apuiarés', 6, 'Litoral Oeste / Vale do Curu'),
    ('General Sampaio', 6, 'Litoral Oeste / Vale do Curu'), ('Irauçuba', 6, 'Litoral Oeste / Vale do Curu'),
    ('Itapajé', 6, 'Litoral Oeste / Vale do Curu'), ('Itapipoca', 6, 'Litoral Oeste / Vale do Curu'),
    ('Miraíma', 6, 'Litoral Oeste / Vale do Curu'), ('Morrinhos', 6, 'Litoral Oeste / Vale do Curu'),
    ('Pentecoste', 6, 'Litoral Oeste / Vale do Curu'), ('Tejuçuoca', 6, 'Litoral Oeste / Vale do Curu'),
    ('Tururu', 6, 'Litoral Oeste / Vale do Curu'), ('Umirim', 6, 'Litoral Oeste / Vale do Curu'),
    ('Uruburetama', 6, 'Litoral Oeste / Vale do Curu'), ('São João do Jaguaribe', 13, 'Vale do Jaguaribe'),
    ('Santana do Acaraú', 12, 'Sertão de Sobral'),
    ('Acarape', 7, 'Maciço de Baturité'), ('Aracoiaba', 7, 'Maciço de Baturité'), ('Aratuba', 7, 'Maciço de Baturité'),
    ('Barreira', 7, 'Maciço de Baturité'), ('Baturité', 7, 'Maciço de Baturité'), ('Capistrano', 7, 'Maciço de Baturité'),
    ('Guaramiranga', 7, 'Maciço de Baturité'), ('Itapiúna', 7, 'Maciço de Baturité'), ('Mulungu', 7, 'Maciço de Baturité'),
    ('Ocara', 7, 'Maciço de Baturité'), ('Pacoti', 7, 'Maciço de Baturité'), ('Palmácia', 7, 'Maciço de Baturité'),
    ('Redenção', 7, 'Maciço de Baturité'),
    ('Carnaubal', 8, 'Serra da Ibiapaba'), ('Croatá', 8, 'Serra da Ibiapaba'), ('Guaraciaba do Norte', 8, 'Serra da Ibiapaba'),
    ('Ibiapina', 8, 'Serra da Ibiapaba'), ('Ipu', 8, 'Serra da Ibiapaba'), ('São Benedito', 8, 'Serra da Ibiapaba'),
    ('Tianguá', 8, 'Serra da Ibiapaba'), ('Ubajara', 8, 'Serra da Ibiapaba'), ('Viçosa do Ceará', 8, 'Serra da Ibiapaba'),
    ('Pires Ferreira', 12, 'Sertão de Sobral'),
    ('Banabuiú', 9, 'Sertão Central'), ('Boa Viagem', 9, 'Sertão Central'), ('Choró', 9, 'Sertão Central'),
    ('Deputado Irapuan Pinheiro', 9, 'Sertão Central'), ('Ibaretama', 9, 'Sertão Central'), ('Ibicuitinga', 9, 'Sertão Central'),
    ('Milhã', 9, 'Sertão Central'), ('Mombaça', 9, 'Sertão Central'), ('Pedra Branca', 9, 'Sertão Central'),
    ('Piquet Carneiro', 9, 'Sertão Central'), ('Quixadá', 9, 'Sertão Central'), ('Quixeramobim', 9, 'Sertão Central'),
    ('Senador Pompeu', 9, 'Sertão Central'), ('Solonópole', 9, 'Sertão Central'),
    ('Canindé', 10, 'Sertão de Canindé'), ('Caridade', 10, 'Sertão de Canindé'), ('Itatira', 10, 'Sertão de Canindé'),
    ('Madalena', 10, 'Sertão de Canindé'), ('Paramoti', 10, 'Sertão de Canindé'), ('Santa Quitéria', 10, 'Sertão de Canindé'),
    ('Ararendá', 11, 'Sertão de Crateús'), ('Catunda', 11, 'Sertão de Crateús'), ('Crateús', 11, 'Sertão de Crateús'),
    ('Hidrolândia', 11, 'Sertão de Crateús'), ('Independência', 11, 'Sertão de Crateús'), ('Ipaporanga', 11, 'Sertão de Crateús'),
    ('Ipueiras', 11, 'Sertão de Crateús'), ('Monsenhor Tabosa', 11, 'Sertão de Crateús'), ('Nova Russas', 11, 'Sertão de Crateús'),
    ('Novo Oriente', 11, 'Sertão de Crateús'), ('Poranga', 11, 'Sertão de Crateús'), ('Quiterianópolis', 11, 'Sertão de Crateús'),
    ('Tamboril', 11, 'Sertão de Crateús'),
    ('Alcântaras', 12, 'Sertão de Sobral'), ('Cariré', 12, 'Sertão de Sobral'), ('Coreaú', 12, 'Sertão de Sobral'),
    ('Forquilha', 12, 'Sertão de Sobral'), ('Frecheirinha', 12, 'Sertão de Sobral'), ('Graça', 12, 'Sertão de Sobral'),
    ('Groaíras', 12, 'Sertão de Sobral'), ('Martinópole', 12, 'Sertão de Sobral'), ('Massapê', 12, 'Sertão de Sobral'),
    ('Meruoca', 12, 'Sertão de Sobral'), ('Moraújo', 12, 'Sertão de Sobral'), ('Mucambo', 12, 'Sertão de Sobral'),
    ('Pacujá', 12, 'Sertão de Sobral'), ('Reriutaba', 12, 'Sertão de Sobral'), ('Senador Sá', 12, 'Sertão de Sobral'),
    ('Sobral', 12, 'Sertão de Sobral'), ('Uruoca', 12, 'Sertão de Sobral'), ('Varjota', 12, 'Sertão de Sobral'),
    ('Alto Santo', 13, 'Vale do Jaguaribe'), ('Ererê', 13, 'Vale do Jaguaribe'), ('Iracema', 13, 'Vale do Jaguaribe'),
    ('Jaguaretama', 13, 'Vale do Jaguaribe'), ('Jaguaribara', 13, 'Vale do Jaguaribe'), ('Jaguaribe', 13, 'Vale do Jaguaribe'),
    ('Limoeiro do Norte', 13, 'Vale do Jaguaribe'), ('Morada Nova', 13, 'Vale do Jaguaribe'), ('Palhano', 13, 'Vale do Jaguaribe'),
    ('Pereiro', 13, 'Vale do Jaguaribe'), ('Potiretama', 13, 'Vale do Jaguaribe'), ('Quixeré', 13, 'Vale do Jaguaribe'),
    ('Russas', 13, 'Vale do Jaguaribe'), ('Tabuleiro do Norte', 13, 'Vale do Jaguaribe'),
    ('Aiuaba', 14, 'Sertão dos Inhamuns'), ('Arneiroz', 14, 'Sertão dos Inhamuns'),
    ('Parambu', 14, 'Sertão dos Inhamuns'), ('Tauá', 14, 'Sertão dos Inhamuns')
),
contagem AS (
  SELECT
    r.regiao_cod,
    r.regiao_nome,
    COUNT(DISTINCT mr.user_id) AS usuarios
  FROM regiao_por_nome r
  LEFT JOIN mun_raw mr
    ON INITCAP(LOWER(TRIM(mr.mun_norm))) = INITCAP(LOWER(TRIM(r.municipio_nome)))
  GROUP BY r.regiao_cod, r.regiao_nome
)
SELECT
  regiao_cod,
  regiao_nome,
  usuarios,
  ROUND(100.0 * usuarios / NULLIF(SUM(usuarios) OVER (), 0), 2) AS percentual
FROM contagem
ORDER BY usuarios DESC;
