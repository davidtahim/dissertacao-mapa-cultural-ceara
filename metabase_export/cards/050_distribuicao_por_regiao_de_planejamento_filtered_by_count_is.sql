-- Card ID: 50
-- Name: Distribuição por Região de Planejamento, Filtered by count is not equal to 1654
-- Display: pie
-- Collection ID: 5

SELECT
  "source"."regiao_nome" AS "regiao_nome",
  "source"."regiao_cod" AS "regiao_cod",
  "source"."count" AS "count"
FROM
  (
    -- FORA FORTALEZA por REGIÃO (base 31.325) usando En_Municipio
    -- Correção: exclui Fortaleza DEPOIS da normalização também,
    -- porque valores como "Fortaleza/CE", "Fortaleza - CE", "Fortaleza." etc. estavam passando.
    --
    -- Buckets:
    --  - Região mapeada
    --  - 'Município CE válido, mas não mapeado (fora VALUES)'
    --  - 'Município fora do CE (não existe em public._municipios)'
    --  - 'Sem En_Municipio' (segurança)
    WITH usuarios_lgpd_ativos AS (
      SELECT
        DISTINCT u.id AS user_id
      FROM
        usr u
        JOIN user_meta um1 ON um1.object_id = u.id
       
   AND um1.key = 'lgpd_termsOfUsage'
        JOIN user_meta um2 ON um2.object_id = u.id
        AND um2.key = 'lgpd_privacyPolicy'
        JOIN user_meta um3 ON um3.object_id = u.id
        AND um3.key = 'lgpd_termsUse'
        JOIN user_meta um4 ON um4.object_id = u.id
        AND um4.key = 'accountIsActive'
        AND um4.value = '1'
     
WHERE
        u.create_timestamp < TIMESTAMP '2026-03-01 00:00:00'
    ),
    usuarios_com_en_municipio AS (
      -- pega 1 En_Municipio por usuário LGPD ativo (pode estar "sujo")
      SELECT
        ul.user_id,
        NULLIF(MAX(TRIM(m.value)), '') AS municipio_raw
      FROM
        usuarios_lgpd_ativos ul
        JOIN agent a ON a.user_id = ul.user_id
        JOIN agent_meta m ON m.object_id = a.id
        AND m.key = 'En_Municipio'
      WHERE
        a.user_id IS NOT NULL
        AND m.value IS NOT NULL
        AND m.value <> ''
     
GROUP BY
        ul.user_id
    ),
    municipio_normalizado AS (
      SELECT
        uem.user_id,
        uem.municipio_raw,
        TRIM(
          REGEXP_REPLACE(
            REGEXP_REPLACE(
              REGEXP_REPLACE(
                REGEXP_REPLACE(uem.municipio_raw, '\.+$', '', 'g'),
                '\s*(/|-|,|\()\s*CE\s*\)?\s*$',
                '',
                'gi'
              ),
              '\s+',
              ' ',
              'g'
            ),
            '^\s+|\s+$',
            '',
            'g'
          )
        ) AS municipio_norm
      FROM
        usuarios_com_en_municipio uem
    ),
    fora_fortaleza AS (
      -- agora a exclusão de Fortaleza é feita em cima do municipio_norm (corrige o seu bug)
      SELECT
        mn.user_id
      FROM
        municipio_normalizado mn
      WHERE
        mn.municipio_norm IS NOT NULL
        AND LOWER(TRIM(mn.municipio_norm)) <> 'fortaleza'
    ),
    usuario_municipio_ce AS (
      -- valida CE via tabela _municipios (que você confirmou ser só CE)
      SELECT
        ff.user_id,
        mn.municipio_raw,
        mn.municipio_norm,
        mgeo.cd_geocodm :: text AS ibge,
        mgeo.nm_municip AS municipio_ce_oficial
      FROM
        fora_fortaleza ff
        JOIN municipio_normalizado mn ON mn.user_id = ff.user_id
       
LEFT JOIN public._municipios mgeo ON INITCAP(LOWER(TRIM(mn.municipio_norm))) = INITCAP(LOWER(TRIM(mgeo.nm_municip)))
    ),
    regiao_por_municipio AS (
      SELECT
        *
      FROM
        (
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
            (
              'General Sampaio',
              6,
              'Litoral Oeste / Vale do Curu'
            ),
            ('Irauçuba', 6, 'Litoral Oeste / Vale do Curu'),
            ('Itapagé', 6, 'Litoral Oeste / Vale do Curu'),
            ('Itapipoca', 6, 'Litoral Oeste / Vale do Curu'),
            ('Miraíma', 6, 'Litoral Oeste / Vale do Curu'),
            ('Morrinhos', 6, 'Litoral Oeste / Vale do Curu'),
            ('Pentecoste', 6, 'Litoral Oeste / Vale do Curu'),
            (
              'São Luís do Curu',
              6,
              'Litoral Oeste / Vale do Curu'
            ),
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
            -- 13) Vale do Jaguaribe (ATENÇÃO: corrigir aqui!)
            -- O nome em public._municipios é "JAGUARETAMA" (sem acento).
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
    usuario_regiao AS (
      SELECT
        umc.user_id,
        rpm.regiao_cod,
        rpm.regiao_nome
      FROM
        usuario_municipio_ce umc
        LEFT JOIN regiao_por_municipio rpm ON INITCAP(LOWER(TRIM(umc.municipio_ce_oficial))) = INITCAP(LOWER(TRIM(rpm.municipio_nome)))
    )
    SELECT
      CASE
        WHEN umc.municipio_raw IS NULL THEN 'Sem En_Municipio'
        WHEN umc.ibge IS NULL THEN 'Município fora do CE (não existe em public._municipios)'
        WHEN ur.regiao_nome IS NULL THEN 'Município CE válido, mas não mapeado (fora VALUES)'
        ELSE ur.regiao_nome
      END AS regiao_nome,
      CASE
        WHEN umc.municipio_raw IS NULL THEN -1
        WHEN umc.ibge IS NULL THEN -3
        WHEN ur.regiao_cod IS NULL THEN 0
        ELSE ur.regiao_cod
      END AS regiao_cod,
      COUNT(DISTINCT umc.user_id) AS count
    FROM
      usuario_municipio_ce umc
      LEFT JOIN usuario_regiao ur ON ur.user_id = umc.user_id
    GROUP BY
      1,
      2
   
ORDER BY
      regiao_cod ASC,
      regiao_nome ASC
  ) AS "source"
WHERE
  ("source"."count" <> 1654)
 
    OR ("source"."count" IS NULL)
LIMIT
  1048575
