-- Card ID: 104
-- Name: Dispersão — IDH × Equipamentos Culturais por Bairro (Fortaleza)
-- Display: scatter
-- Collection ID: None

WITH idh_bairros_fortaleza (bairro, regional, idh, idh_educacao, idh_longevidade, idh_renda, ranking_idh) AS (
  VALUES
  ('Aerolândia', 'REGIONAL 6', 0.3109, 0.9490, 0.4456, 0.0711, 67),
  ('Aeroporto', 'REGIONAL 4', 0.1769, 0.8983, 0.1326, 0.0465, 108),
  ('Aldeota', 'REGIONAL 2', 0.8666, 0.9940, 0.8410, 0.7784, 2),
  ('Alto da Balança', 'REGIONAL 6', 0.3472, 0.9387, 0.5832, 0.0764, 58),
  ('Álvaro Weyne', 'REGIONAL 1', 0.3647, 0.9598, 0.5346, 0.0945, 51),
  ('Amadeo Furtado', 'REGIONAL 3', 0.5877, 0.9728, 0.8633, 0.2417, 16),
  ('Ancuri', 'REGIONAL 6', 0.2043, 0.8879, 0.1886, 0.0509, 100),
  ('Antônio Bezerra', 'REGIONAL 3', 0.3483, 0.9607, 0.4736, 0.0929, 57),
  ('Arraial Moura Brasil', 'REGIONAL 1', 0.2847, 0.9098, 0.4217, 0.0601, 76),
  ('Autran Nunes', 'REGIONAL 3', 0.1821, 0.8940, 0.2092, 0.0323, 106),
  ('Barra do Ceará', 'REGIONAL 1', 0.2157, 0.9242, 0.2331, 0.0466, 99),
  ('Barroso', 'REGIONAL 6', 0.1869, 0.9093, 0.1590, 0.0452, 105),
  ('Bela Vista', 'REGIONAL 3', 0.3753, 0.9565, 0.4753, 0.1162, 46),
  ('Benfica', 'REGIONAL 4', 0.6285, 0.9891, 0.8522, 0.2945, 13),
  ('Boa Vista', 'REGIONAL 6', 0.2857, 0.9432, 0.2368, 0.1045, 75),
  ('Bom Futuro', 'REGIONAL 4', 0.5054, 0.9838, 0.8155, 0.1609, 27),
  ('Bom Jardim', 'REGIONAL 5', 0.1949, 0.9119, 0.2512, 0.0323, 102),
  ('Bonsucesso', 'REGIONAL 3', 0.2621, 0.9302, 0.3394, 0.0571, 85),
  ('Cais do Porto', 'REGIONAL 2', 0.2236, 0.8927, 0.2784, 0.0450, 96),
  ('Cajazeiras', 'REGIONAL 6', 0.3045, 0.9545, 0.1911, 0.1549, 68),
  ('Cambeba', 'REGIONAL 6', 0.5176, 0.9686, 0.3526, 0.4061, 25),
  ('Canindezinho', 'REGIONAL 5', 0.1363, 0.9028, 0.1112, 0.0252, 115),
  ('Carlito Pamplona', 'REGIONAL 1', 0.2997, 0.9302, 0.3797, 0.0762, 69),
  ('Centro', 'REGIONAL 2', 0.5567, 0.9838, 0.7282, 0.2408, 22),
  ('Cidade 2000', 'REGIONAL 2', 0.5619, 0.9929, 0.7858, 0.2274, 21),
  ('Cidade dos Funcionários', 'REGIONAL 6', 0.5719, 0.9848, 0.4959, 0.3829, 20),
  ('Coaçu', 'REGIONAL 6', 0.2553, 0.9372, 0.1878, 0.0946, 86),
  ('Cocó', 'REGIONAL 2', 0.7623, 0.9980, 0.4967, 0.8935, 6),
  ('Conjunto Ceará I', 'REGIONAL 5', 0.3600, 0.9828, 0.4456, 0.1065, 55),
  ('Conjunto Ceará II', 'REGIONAL 5', 0.3617, 0.9798, 0.4720, 0.1023, 52),
  ('Conjunto Esperança', 'REGIONAL 5', 0.2880, 0.9524, 0.3114, 0.0805, 74),
  ('Conjunto Palmeiras', 'REGIONAL 6', 0.1067, 0.9150, 0.1310, 0.0101, 117),
  ('Couto Fernandes', 'REGIONAL 4', 0.3612, 0.9302, 0.4522, 0.1120, 53),
  ('Cristo Redentor', 'REGIONAL 1', 0.2538, 0.9119, 0.4440, 0.0404, 87),
  ('Curió', 'REGIONAL 6', 0.1882, 0.9089, 0.1005, 0.0729, 104),
  ('Damas', 'REGIONAL 4', 0.5106, 0.9858, 0.5865, 0.2303, 26),
  ('De Lourdes', 'REGIONAL 2', 0.6418, 0.9747, 0.3122, 0.8689, 12),
  ('Demócrito Rocha', 'REGIONAL 4', 0.3694, 0.9626, 0.5371, 0.0975, 49),
  ('Dendê', 'REGIONAL 4', 0.1811, 0.9484, 0.0544, 0.1153, 107),
  ('Dias Macêdo', 'REGIONAL 6', 0.2710, 0.9281, 0.3517, 0.0609, 81),
  ('Dionísio Torres', 'REGIONAL 2', 0.8597, 0.9990, 0.8814, 0.7216, 3),
  ('Dom Lustosa', 'REGIONAL 3', 0.3201, 0.9615, 0.3781, 0.0902, 65),
  ('Edson Queiroz', 'REGIONAL 6', 0.3503, 0.9646, 0.2241, 0.1989, 56),
  ('Farias Brito', 'REGIONAL 1', 0.4998, 0.9706, 0.6755, 0.1904, 29),
  ('Fátima', 'REGIONAL 4', 0.6948, 0.9980, 0.7578, 0.4435, 9),
  ('Floresta', 'REGIONAL 1', 0.2238, 0.9291, 0.2916, 0.0414, 95),
  ('Genibaú', 'REGIONAL 5', 0.1386, 0.8968, 0.1120, 0.0265, 114),
  ('Granja Lisboa', 'REGIONAL 5', 0.1700, 0.9079, 0.1812, 0.0299, 110),
  ('Granja Portugal', 'REGIONAL 5', 0.1902, 0.8947, 0.2751, 0.0279, 103),
  ('Guajerú', 'REGIONAL 6', 0.2888, 0.9474, 0.2331, 0.1091, 73),
  ('Guararapes', 'REGIONAL 2', 0.7678, 0.9939, 0.4794, 0.9499, 5),
  ('Henrique Jorge', 'REGIONAL 3', 0.3408, 0.9605, 0.4514, 0.0913, 60),
  ('Itaoca', 'REGIONAL 4', 0.3735, 0.9585, 0.5074, 0.1071, 47),
  ('Itaperi', 'REGIONAL 4', 0.3684, 0.9696, 0.3155, 0.1634, 50),
  ('Jacarecanga', 'REGIONAL 1', 0.4482, 0.9484, 0.6417, 0.1479, 35),
  ('Jangurussu', 'REGIONAL 6', 0.1721, 0.9453, 0.1038, 0.0519, 109),
  ('Jardim América', 'REGIONAL 4', 0.4437, 0.9737, 0.6442, 0.1393, 36),
  ('Jardim Cearense', 'REGIONAL 5', 0.3182, 0.9585, 0.2405, 0.1397, 66),
  ('Jardim das Oliveiras', 'REGIONAL 6', 0.2700, 0.9038, 0.3163, 0.0689, 82),
  ('Jardim Guanabara', 'REGIONAL 1', 0.3251, 0.9565, 0.4572, 0.0786, 64),
  ('Jardim Iracema', 'REGIONAL 1', 0.2901, 0.9534, 0.4193, 0.0611, 72),
  ('João XXIII', 'REGIONAL 3', 0.2837, 0.9453, 0.3921, 0.0616, 78),
  ('Joaquim Távora', 'REGIONAL 2', 0.6625, 0.9848, 0.8369, 0.3528, 10),
  ('Jóquei Clube', 'REGIONAL 3', 0.4064, 0.9636, 0.5074, 0.1372, 41),
  ('José Bonifácio', 'REGIONAL 4', 0.6438, 0.9919, 1.0000, 0.2690, 11),
  ('José de Alencar', 'REGIONAL 6', 0.3770, 0.9443, 0.1845, 0.3075, 44),
  ('Lagoa Redonda', 'REGIONAL 6', 0.2527, 0.9231, 0.1960, 0.0891, 88),
  ('Luciano Cavalcante', 'REGIONAL 2', 0.5224, 0.9676, 0.3921, 0.3757, 24),
  ('Manoel Sátiro', 'REGIONAL 5', 0.2922, 0.9565, 0.3089, 0.0844, 70),
  ('Manuel Dias Branco', 'REGIONAL 2', 0.3372, 0.9200, 0.1425, 0.2924, 62),
  ('Maraponga', 'REGIONAL 5', 0.3904, 0.9676, 0.3105, 0.1980, 43),
  ('Meireles', 'REGIONAL 2', 0.9531, 1.0000, 0.8657, 1.0000, 1),
  ('Messejana', 'REGIONAL 6', 0.3757, 0.9565, 0.4629, 0.1198, 45),
  ('Mondubim', 'REGIONAL 5', 0.2328, 0.9474, 0.1746, 0.0763, 92),
  ('Monte Castelo', 'REGIONAL 1', 0.4345, 0.9676, 0.6458, 0.1313, 37),
  ('Montese', 'REGIONAL 4', 0.4728, 0.9646, 0.6425, 0.1706, 33),
  ('Mucuripe', 'REGIONAL 2', 0.7931, 0.9828, 0.6936, 0.7318, 4),
  ('Novo Mondubim*', 'REGIONAL 5', NULL::numeric, NULL::numeric, NULL::numeric, NULL::numeric, 119),
  ('Olavo Oliveira*', 'REGIONAL 3', NULL::numeric, NULL::numeric, NULL::numeric, NULL::numeric, 120),
  ('Padre Andrade', 'REGIONAL 3', 0.3612, 0.9433, 0.4456, 0.1121, 54),
  ('Pan Americano', 'REGIONAL 4', 0.3735, 0.9565, 0.5733, 0.0950, 48),
  ('Papicu', 'REGIONAL 2', 0.5296, 0.9514, 0.4316, 0.3618, 23),
  ('Parangaba', 'REGIONAL 4', 0.4189, 0.9676, 0.4736, 0.1604, 39),
  ('Parque Araxá', 'REGIONAL 3', 0.5874, 0.9727, 0.9555, 0.2180, 17),
  ('Parque Dois Irmãos', 'REGIONAL 6', 0.2511, 0.9504, 0.1787, 0.0931, 89),
  ('Parque Iracema', 'REGIONAL 6', 0.5050, 0.9818, 0.3270, 0.4010, 28),
  ('Parque Manibura', 'REGIONAL 6', 0.5780, 0.9818, 0.4975, 0.3954, 18),
  ('Parque Presidente Vargas', 'REGIONAL 5', 0.1352, 0.9008, 0.1928, 0.0142, 116),
  ('Parque Santa Maria*', 'REGIONAL 6', NULL::numeric, NULL::numeric, NULL::numeric, NULL::numeric, 118),
  ('Parque Santa Rosa', 'REGIONAL 5', 0.2431, 0.9322, 0.2710, 0.0569, 91),
  ('Parque São José', 'REGIONAL 5', 0.2841, 0.9281, 0.4679, 0.0528, 77),
  ('Parquelândia', 'REGIONAL 3', 0.6284, 0.9899, 0.9209, 0.2722, 14),
  ('Parreão', 'REGIONAL 4', 0.5720, 0.9848, 0.6746, 0.2816, 19),
  ('Passaré', 'REGIONAL 6', 0.2247, 0.9383, 0.1087, 0.1112, 94),
  ('Paupina', 'REGIONAL 6', 0.2461, 0.9261, 0.2224, 0.0724, 90),
  ('Pedras', 'REGIONAL 6', 0.2638, 0.8826, 0.3814, 0.0545, 84),
  ('Pici', 'REGIONAL 3', 0.2186, 0.9291, 0.2076, 0.0542, 98),
  ('Pirambú', 'REGIONAL 1', 0.2298, 0.8887, 0.4621, 0.0296, 93),
  ('Planalto Ayrton Senna', 'REGIONAL 5', 0.1683, 0.9059, 0.1483, 0.0355, 111),
  ('Praia de Iracema', 'REGIONAL 2', 0.7201, 0.9838, 0.7801, 0.4865, 7),
  ('Praia do Futuro I', 'REGIONAL 2', 0.2914, 0.8856, 0.1631, 0.1712, 71),
  ('Praia do Futuro II', 'REGIONAL 2', 0.1679, 0.8978, 0.0750, 0.0703, 112),
  ('Prefeito José Valter', 'REGIONAL 5', 0.3953, 0.9656, 0.5890, 0.1086, 42),
  ('Presidente Kennedy', 'REGIONAL 3', 0.4290, 0.9626, 0.5206, 0.1575, 38),
  ('Quintino Cunha', 'REGIONAL 3', 0.2225, 0.9281, 0.2158, 0.0550, 97),
  ('Rodolfo Teófilo', 'REGIONAL 3', 0.4819, 0.9727, 0.6796, 0.1693, 32),
  ('Sabiaguaba', 'REGIONAL 6', 0.2673, 0.8897, 0.2364, 0.0908, 83),
  ('Salinas', 'REGIONAL 2', 0.4913, 0.9585, 0.2801, 0.4417, 31),
  ('São Bento', 'REGIONAL 6', 0.1983, 0.9251, 0.1474, 0.0572, 101),
  ('São Gerardo', 'REGIONAL 1', 0.5942, 0.9949, 0.6507, 0.3240, 15),
  ('São João do Tauape', 'REGIONAL 2', 0.4915, 0.9605, 0.6491, 0.1905, 30),
  ('Sapiranga/Coité', 'REGIONAL 6', 0.3378, 0.9372, 0.2150, 0.1913, 61),
  ('Serrinha', 'REGIONAL 4', 0.2829, 0.9302, 0.2974, 0.0819, 79),
  ('Siqueira', 'REGIONAL 5', 0.1487, 0.8957, 0.1433, 0.0256, 113),
  ('Varjota', 'REGIONAL 2', 0.7176, 0.9919, 0.6656, 0.5598, 8),
  ('Vila Ellery', 'REGIONAL 1', 0.4157, 0.9676, 0.5560, 0.1336, 40),
  ('Vila Pery', 'REGIONAL 4', 0.3417, 0.9636, 0.4918, 0.0842, 59),
  ('Vila União', 'REGIONAL 4', 0.4671, 0.9666, 0.5387, 0.1957, 34),
  ('Vila Velha', 'REGIONAL 1', 0.2717, 0.9413, 0.2941, 0.0724, 80),
  ('Vincente Pinzon', 'REGIONAL 2', 0.3315, 0.9261, 0.3023, 0.1301, 63)
),
mun_fort AS (
  SELECT DISTINCT object_id
  FROM space_meta
  WHERE key = 'En_Municipio'
    AND UPPER(TRIM(value)) = 'FORTALEZA'
),
espacos_bairro AS (
  SELECT
    CASE UPPER(TRIM(sm_b.value))
      WHEN 'AMADEO FURTADO' THEN 'AMADEU FURTADO'
      WHEN 'ARRAIAL MOURA BRASIL' THEN 'MOURA BRASIL'
      WHEN 'BOA VISTA' THEN 'BOA VISTA-CASTELÃO'
      WHEN 'BOA VISTA/CASTELÃO' THEN 'BOA VISTA-CASTELÃO'
      WHEN 'GENIBAÚ' THEN 'PARQUE GENIBAÚ'
      WHEN 'GUAJERÚ' THEN 'GUAJERU'
      WHEN 'LUCIANO CAVALCANTE' THEN 'ENGENHEIRO LUCIANO CAVALCANTE'
      WHEN 'PAN AMERICANO' THEN 'PAN-AMERICANO'
      WHEN 'PIRAMBÚ' THEN 'PIRAMBU'
      WHEN 'PREFEITO JOSÉ VALTER' THEN 'PREFEITO JOSÉ WALTER'
      WHEN 'SÃO JOÃO DO TAUAPE' THEN 'TAUAPE'
      WHEN 'SAPIRANGA/COITÉ' THEN 'SAPIRANGA-COITÉ'
      WHEN 'VILA ELLERY' THEN 'ELLERY'
      WHEN 'VILA PERY' THEN 'VILA PERI'
      WHEN 'VINCENTE PINZON' THEN 'VICENTE PINZÓN'
      WHEN 'VICENTE PINZON' THEN 'VICENTE PINZÓN'
      WHEN 'FATIMA' THEN 'FÁTIMA'
      WHEN 'JOSE BONIFACIO' THEN 'JOSÉ BONIFÁCIO'
      WHEN 'JOAQUIM TAVORA' THEN 'JOAQUIM TÁVORA'
      WHEN 'BARRA DO CEARA' THEN 'BARRA DO CEARÁ'
      ELSE UPPER(TRIM(sm_b.value))
    END AS bairro_geo,
    COUNT(DISTINCT s.id) AS qtd_equipamentos
  FROM space s
  JOIN mun_fort mf ON mf.object_id = s.id
  JOIN space_meta sm_b
    ON sm_b.object_id = s.id
   AND sm_b.key = 'En_Bairro'
  WHERE s.status = 1
    AND sm_b.value IS NOT NULL
    AND TRIM(sm_b.value) <> ''
  GROUP BY 1
),
idh_norm AS (
  SELECT
    CASE UPPER(TRIM(bairro))
      WHEN 'AMADEO FURTADO' THEN 'AMADEU FURTADO'
      WHEN 'ARRAIAL MOURA BRASIL' THEN 'MOURA BRASIL'
      WHEN 'BOA VISTA' THEN 'BOA VISTA-CASTELÃO'
      WHEN 'GENIBAÚ' THEN 'PARQUE GENIBAÚ'
      WHEN 'GUAJERÚ' THEN 'GUAJERU'
      WHEN 'LUCIANO CAVALCANTE' THEN 'ENGENHEIRO LUCIANO CAVALCANTE'
      WHEN 'PAN AMERICANO' THEN 'PAN-AMERICANO'
      WHEN 'PIRAMBÚ' THEN 'PIRAMBU'
      WHEN 'PREFEITO JOSÉ VALTER' THEN 'PREFEITO JOSÉ WALTER'
      WHEN 'SÃO JOÃO DO TAUAPE' THEN 'TAUAPE'
      WHEN 'SAPIRANGA/COITÉ' THEN 'SAPIRANGA-COITÉ'
      WHEN 'VILA ELLERY' THEN 'ELLERY'
      WHEN 'VILA PERY' THEN 'VILA PERI'
      WHEN 'VINCENTE PINZON' THEN 'VICENTE PINZÓN'
      ELSE UPPER(TRIM(bairro))
    END AS bairro_geo,
    bairro,
    regional,
    idh,
    ranking_idh
  FROM idh_bairros_fortaleza
)
SELECT
  i.bairro_geo,
  i.bairro,
  i.regional,
  i.idh,
  COALESCE(e.qtd_equipamentos, 0) AS qtd_equipamentos,
  i.ranking_idh
FROM idh_norm i
LEFT JOIN espacos_bairro e ON e.bairro_geo = i.bairro_geo
ORDER BY qtd_equipamentos DESC, i.idh DESC;
