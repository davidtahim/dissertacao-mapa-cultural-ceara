-- Card ID: 188
-- Name: Pergunta 2606
-- Display: scalar
-- Collection ID: 5

SELECT
count(distinct "source"."códigoagenteproprietário") AS "count"
FROM
(
SELECT
es.id AS CódigoEspaço,
es.parent_id AS CódigoEspaçoMãe,
CASE
WHEN es.parent_id > 0 THEN 'SubEspaço'
ELSE 'Espaço'
END AS EspaçoSubEspaço,
CASE
WHEN es.type = 10 THEN 'Cine itinerante'
WHEN es.type = 11 THEN 'Cineclube'
WHEN es.type = 12 THEN 'Drive-in'
WHEN es.type = 13 THEN 'Espaço Público Para Projeção de Filmes'
WHEN es.type = 14 THEN 'Sala de cinema'
WHEN es.type = 20 THEN 'Biblioteca Pública'
WHEN es.type = 21 THEN 'Biblioteca Privada'
WHEN es.type = 22 THEN 'Biblioteca Comunitária (incluídos os pontos de leitura)'
WHEN es.type = 23 THEN 'Biblioteca Escolar'
WHEN es.type = 24 THEN 'Biblioteca Nacional'
WHEN es.type = 25 THEN 'Biblioteca Universitária'
WHEN es.type = 26 THEN 'Biblioteca Especializada'
WHEN es.type = 30 THEN 'Teatro Público'
WHEN es.type = 31 THEN 'Teatro Privado'
WHEN es.type = 90 THEN 'Circo Itinerante'
WHEN es.type = 91 THEN 'Circo Fixo'
WHEN es.type = 92 THEN 'Terreno para Circo'
WHEN es.type = 93 THEN 'Circo Tradicional'
WHEN es.type = 94 THEN 'Circo Moderno'
WHEN es.type = 40 THEN 'Centro Cultural Público'
WHEN es.type = 41 THEN 'Centro Cultural Privado'
WHEN es.type = 50 THEN 'Arquivo Público'
WHEN es.type = 51 THEN 'Arquivo Privado'
WHEN es.type = 60 THEN 'Museu Público'
WHEN es.type = 61 THEN 'Museu Privado'
WHEN es.type = 100 THEN 'Galeria de arte'
WHEN es.type = 101 THEN 'Livraria'
WHEN es.type = 102 THEN 'Sebo'
WHEN es.type = 103 THEN 'Videolocadora'
WHEN es.type = 104 THEN 'Lan-house'
WHEN es.type = 105 THEN 'Antiquário'
WHEN es.type = 106 THEN 'Ateliê'
WHEN es.type = 107 THEN 'Centro de artesanato'
WHEN es.type = 108 THEN 'Casa de espetáculo'
WHEN es.type = 109 THEN 'Danceteria'
WHEN es.type = 110 THEN 'Estúdio'
WHEN es.type = 111 THEN 'Concha acústica'
WHEN es.type = 112 THEN 'Banca de jornal'
WHEN es.type = 113 THEN 'Espaço para Eventos'
WHEN es.type = 114 THEN 'Creative Bureau'
WHEN es.type = 115 THEN 'Ponto de Leitura Afro'
WHEN es.type = 116 THEN 'Centro Comunitário'
WHEN es.type = 117 THEN 'Casa do Patrimônio'
WHEN es.type = 125 THEN 'Ponto de Cultura'
WHEN es.type = 118 THEN 'Usina Cultural'
WHEN es.type = 119 THEN 'Praça dos esportes e da cultura'
WHEN es.type = 120 THEN 'Espaço Mais Cultura'
WHEN es.type = 121 THEN 'Sala de dança'
WHEN es.type = 122 THEN 'Gafieira'
WHEN es.type = 123 THEN 'Espaço para apresentação de dança'
WHEN es.type = 126 THEN 'Centro cultural itinerante'
WHEN es.type = 127 THEN 'Trio elétrico'
WHEN es.type = 128 THEN 'Clube social'
WHEN es.type = 129 THEN 'Centro de tradições'
WHEN es.type = 130 THEN 'Sala Multiuso'
WHEN es.type = 124 THEN 'Rádio Comunitária'
WHEN es.type = 131 THEN 'Audioteca'
WHEN es.type = 132 THEN 'Centro de Artes e Esportes Unificados - CEUs'
WHEN es.type = 133 THEN 'Coreto'
WHEN es.type = 134 THEN 'Ginásio Poliesportivo'
WHEN es.type = 135 THEN 'Sala de Leitura'
WHEN es.type = 136 THEN 'Pontos de Memória'
WHEN es.type = 137 THEN 'Núcleos de Produção Digital'
WHEN es.type = 199 THEN 'Outros Equipamentos Culturais'
WHEN es.type = 70 THEN 'Centro de Documentação Público'
WHEN es.type = 71 THEN 'Centro de Documentação Privado'
WHEN es.type = 80 THEN 'Templo'
WHEN es.type = 81 THEN 'Terreiro'
WHEN es.type = 82 THEN 'Mesquitas'
WHEN es.type = 83 THEN 'Sinagoga'
WHEN es.type = 84 THEN 'Igreja'
WHEN es.type = 85 THEN 'Centro Espírita'
WHEN es.type = 300 THEN 'Instituição Pública de Ensino Regular Federal'
WHEN es.type = 301 THEN 'Instituição Pública de Ensino Regular Estadual'
WHEN es.type = 302 THEN 'Instituição Pública de Ensino Regular Municipal'
WHEN es.type = 303 THEN 'Instituição Pública de Ensino Regular Distrital'
WHEN es.type = 400 THEN 'Instituição Privada Particular'
WHEN es.type = 401 THEN 'Instituição Privada Comunitária'
WHEN es.type = 402 THEN 'Instituição Privada Confessional'
WHEN es.type = 403 THEN 'Instituição Privada Filantrópica'
WHEN es.type = 601 THEN 'Instituição Pública Federal exclusivamente voltada para formação artistica e cultural'
WHEN es.type = 602 THEN 'Instituição Pública Estadual exclusivamente voltada para formação artistica e cultural'
WHEN es.type = 603 THEN 'Instituição Pública Municipal exclusivamente voltada para formação artistica e cultural'
WHEN es.type = 604 THEN 'Instituição Pública Distrital exclusivamente voltada para formação artistica e cultural'
WHEN es.type = 700 THEN 'Instituição Privada Particular exclusivamente voltada para formação artistica e cultural'
WHEN es.type = 701 THEN 'Instituição Privada Comunitária exclusivamente voltada para formação artistica e cultural'
WHEN es.type = 702 THEN 'Instituição Privada Confessional exclusivamente voltada para formação artistica e cultural'
WHEN es.type = 703 THEN 'Instituição Privada Filantrópica exclusivamente voltada para formação artistica e cultural'
WHEN es.type = 800 THEN 'Escola livre de Artes Cênicas'
WHEN es.type = 801 THEN 'Escola livre de Artes Visuais'
WHEN es.type = 802 THEN 'Escola livre de Audiovisual'
WHEN es.type = 803 THEN 'Escola livre de Hip Hop'
WHEN es.type = 804 THEN 'Escola livre de Cultura Digital'
WHEN es.type = 805 THEN 'Escola livre de Música'
WHEN es.type = 806 THEN 'Escola livre de Cultura Popular'
WHEN es.type = 807 THEN 'Escola livre de Gestão Cultural'
WHEN es.type = 808 THEN 'Escola livre de Pontinhos de cultura'
WHEN es.type = 809 THEN 'Escola livre de Patrimônio'
WHEN es.type = 810 THEN 'Escola livre de Design'
WHEN es.type = 200 THEN 'Bens culturais de natureza material'
WHEN es.type = 201 THEN 'Bem Imóvel'
WHEN es.type = 202 THEN 'Bem Arqueológico'
WHEN es.type = 203 THEN 'Bem Paisagístico'
WHEN es.type = 204 THEN 'Bem Móvel ou Integrado'
WHEN es.type = 205 THEN 'Sitio Histórico'
WHEN es.type = 206 THEN 'Documentação'
WHEN es.type = 207 THEN 'Coleções'
WHEN es.type = 210 THEN 'Bens culturais de natureza imaterial'
WHEN es.type = 299 THEN 'Outros'
WHEN es.type = 501 THEN 'Palco de Rua'
ELSE NULL
END AS TipoEspaço,
es.name AS NomeEspaço,
CASE
WHEN es.Status = -10 THEN 'Apagado'
WHEN es.Status = -2 THEN 'Arquivado'
WHEN es.Status = 0 THEN 'Rascunho'
WHEN es.Status = 1 THEN 'Publicado'
ELSE NULL
END AS SituaçãoEspaço,
es.create_timestamp AS DataCriaçãoEspaço,
es.update_timestamp AS DataAtualizaçãoEspaço,
CASE
WHEN es.is_verified = true THEN 'Sim'
WHEN es.is_verified = false THEN 'Não'
ELSE NULL
END AS EspaçoVerificado,
es.agent_id AS CódigoAgenteProprietário,
a.parent_id AS CódigoAgenteMãeProprietário,
a.name AS NomeAgenteProprietário,
MAX(
CASE
WHEN sm.key = 'acessibilidade' THEN sm.value
ELSE 'Não Informada'
END
) AS Acessibilidade,
MAX(
CASE
WHEN sm.key = 'acessibilidade_fisica' THEN sm.value
ELSE NULL
END
) AS AcessibilidadeFísica,
MAX(
CASE
WHEN sm.key = 'capacidade' THEN sm.value
ELSE NULL
END
) AS Capacidade,
MAX(
CASE
WHEN sm.key = 'endereco' THEN sm.value
ELSE NULL
END
) AS Endereço,
MAX(
CASE
WHEN sm.key = 'geoMunicipio' THEN sm.value
ELSE NULL
END
) AS NomeMunicípio,
MAX(
CASE
WHEN sm.key = 'horario' THEN sm.value
ELSE NULL
END
) AS Horário,
MAX(
CASE
WHEN sm.key = 'emailPrivado' THEN sm.value
ELSE NULL
END
) AS EmailPrivado,
MAX(
CASE
WHEN sm.key = 'emailPublico' THEN sm.value
ELSE NULL
END
) AS EmailPúblico,
MAX(
CASE
WHEN sm.key = 'telefone1' THEN sm.value
ELSE NULL
END
) AS Telefone1,
MAX(
CASE
WHEN sm.key = 'telefone2' THEN sm.value
ELSE NULL
END
) AS Telefone2,
MAX(
CASE
WHEN sm.key = 'telefonePublico' THEN sm.value
ELSE NULL
END
) AS TelefonePúblico,
MAX(
CASE
WHEN s.id = 16 THEN 'LPG'
WHEN s.id = 19 THEN 'LAB'
WHEN s.id = 20 THEN 'Ciclos'
ELSE NULL
END
) AS SeloFonte,
MAX(
CASE
WHEN s.id = 2 THEN 'SecultCE'
WHEN s.id = 17 THEN 'Municipal'
WHEN s.id = 23 THEN 'RECE'
ELSE NULL
END
) AS SeloGestão,
es.subsite_id AS subsite_id,
ss.name AS subsite_name
FROM
space es

LEFT JOIN space_meta sm ON es.id = sm.object_id
LEFT JOIN agent a ON es.agent_id = a.id
LEFT JOIN seal_relation sr ON es.id = sr.object_id

AND sr.object_type = 'MapasCulturais\Entities\Space'
LEFT JOIN seal s ON sr.seal_id = s.id
LEFT JOIN subsite ss ON es.subsite_id = ss.id

GROUP BY
es.id,
es.parent_id,
es.name,
es.create_timestamp,
es.update_timestamp,
es.status,
es.type,
es.is_verified,
es.agent_id,
a.parent_id,
a.name,
es.subsite_id,
ss.name
) AS "source"
