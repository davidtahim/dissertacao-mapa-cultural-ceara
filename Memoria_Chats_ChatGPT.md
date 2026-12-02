# Memória Permanente — Revisão dos 65 Chats do ChatGPT ("Dissertação David")

> Captura estritamente em modo somente leitura do projeto **Dissertação David** (`https://chatgpt.com/g/g-p-67995135f9ac8191a4b1a8f938643b72/project`) em 02/12/2026.

## 1. Consolidação das Contagens de Usuários Ativos LGPD e Metodologia SQL
- **Evolução das bases nos capítulos:** `31.040` → `31.250` (Chat #10 `Apêndices da Dissertação` e #15 `Revisão de Literatura · 31250`, corte até fev/2026) → **`31.325`** (Chat #13 `Análise e Discussão dos Resultados`, reconciliação de raça/cor incorporando 284 registros não especificados em `Parda`: `7.343 → 7.627` [24,34%]; `Não Informado`: 7.936 [25,34%]; `Branca`: 4.725 [15,08%]; `Preta/Parda`: 3.954 [12,62%]; `Indígena`: 3.119 [9,96%]; `Preta`: 2.346 [7,49%]; `Amarela`: 1.611 [5,14%]; `Outra`: 7 [0,02%]; população negra combinada ≈ 44,45%).
- **CSVs do Metabase (`02/03/2026`, Chat #16):** `total_lgpd`, `usuarios_ativos_por_municipio`, `usuarios_em_fortaleza_por_bairro` (Sem bairro 555, Centro 328, Benfica 245, Meireles 240, Aldeota 236), `usuarios_ativo_por_tipo` (Individual 30.693, Coletivo 543, Sem agente 14), `usuarios_ativo_por_raca`, `usuaaios_ativos_por_genero`, `escolaridade_3_etapas`.
- **Correções territoriais (Chat #14 `Municípios Região Cariri CE`):**
  - **Cariri:** 27 municípios oficiais (corrigido erro anterior de códigos IBGE sequenciais `2300101..2302800` que misturavam 18 municípios fora do Cariri).
  - **Vale do Jaguaribe:** 16 municípios (incluindo `Jaguarétama`).
  - **Litoral Norte:** 10 municípios (incluindo `Marco`).
- **Hotjar (`hj_responses_0025ec8f_1363247.xlsx`, Chat #30):** 399 respostas (fev/2024–ago/2025); palavras mais frequentes na Q2: `senha` (22), `consigo` (17), `minha` (15).
- **Decisões metodológicas (Chats #18, #22, #26):** substituição do SPSS por consultas SQL no Metabase; remoção de linguagem causal ("efeitos"); proteção de dados secundários anonimizados sob LGPD e Resolução CNS nº 510/2016; vinculação ao projeto *Estudos Exploratórios sobre Gestão Cultural* (Prof. Dr. José Carlos Lázaro, 2024); defesa realizada em 09/04/2026 (APROVADO, matrícula 569106, PPAC/UFC, média 8,57, freq. 100%).

## 2. Queries SQL Verbatim Extraídas

### 2.1 Apêndice C — Contagem de Usuários Ativos LGPD (Chat #10)
```sql
WITH usuarios_lgpd_ativos AS (
  SELECT u.id AS user_id
  FROM usr u
  WHERE EXISTS (
      SELECT 1 FROM user_meta um
      WHERE um.object_id = u.id
      AND um.key = 'lgpd_termsOfUsage'
  )
  AND EXISTS (
      SELECT 1 FROM user_meta um
      WHERE um.object_id = u.id
      AND um.key = 'lgpd_privacyPolicy'
  )
  AND EXISTS (
      SELECT 1 FROM user_meta um
      WHERE um.object_id = u.id
      AND um.key = 'accountIsActive'
      AND um.value = '1'
  )
)
SELECT COUNT(*) AS total_usuarios_ativos
FROM usuarios_lgpd_ativos;
```

### 2.2 Região do Cariri (27 Municípios Oficiais — Versão Metabase, Chat #14)
```sql
WITH usuarios_lgpd_ativos AS (
  SELECT u.id AS user_id
  FROM usr u
  WHERE u.create_timestamp <= {{ data_limite }}::timestamp
    AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsOfUsage')
    AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_privacyPolicy')
    AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'lgpd_termsUse')
    AND EXISTS (SELECT 1 FROM user_meta um WHERE um.object_id = u.id AND um.key = 'accountIsActive' AND um.value = '1')
),
municipio_por_usuario AS (
  SELECT ul.user_id, NULLIF(MAX(am.value) FILTER (WHERE am.key = 'geoMunicipio'), '') AS nome_municipio_raw
  FROM usuarios_lgpd_ativos ul
  LEFT JOIN agent a ON a.user_id = ul.user_id
  LEFT JOIN agent_meta am ON am.object_id = a.id AND am.key = 'geoMunicipio'
  GROUP BY ul.user_id
),
municipio_com_codigo AS (
  SELECT mp.user_id, ms.cod_municipio::text AS cod_municipio, ms.nome_municipio
  FROM municipio_por_usuario mp
  JOIN public.municipio_secult ms
    ON INITCAP(LOWER(TRIM(mp.nome_municipio_raw))) = INITCAP(LOWER(TRIM(ms.nome_municipio)))
  WHERE mp.nome_municipio_raw IS NOT NULL
),
cariri AS (
  SELECT unnest(ARRAY[
    '2300101','2300200','2300309','2300408','2300507','2300606','2301901','2302008','2302503',
    '2302701','2302909','2304202','2304301','2304806','2307106','2307205','2307304','2308104',
    '2308302','2308401','2309201','2310209','2310506','2310803','2311207','2311306','2311405'
  ]) AS cod_municipio
),
base AS (
  SELECT mcc.cod_municipio, mcc.nome_municipio, COUNT(*)::bigint AS usuarios_ativos
  FROM municipio_com_codigo mcc
  JOIN cariri c ON c.cod_municipio = mcc.cod_municipio
  WHERE 1 = 1
    [[ AND mcc.cod_municipio = {{ cod_municipio }} ]]
    [[ AND mcc.nome_municipio ILIKE '%' || {{ nome_municipio }} || '%' ]]
  GROUP BY 1, 2
),
total AS (
  SELECT SUM(usuarios_ativos)::numeric AS total_cariri FROM base
)
SELECT b.cod_municipio AS municipio,
       b.nome_municipio,
       b.usuarios_ativos AS count,
       ROUND((b.usuarios_ativos::numeric / NULLIF(t.total_cariri, 0)) * 100, 2) AS pct_cariri
FROM base b
CROSS JOIN total t
ORDER BY b.usuarios_ativos DESC, b.nome_municipio ASC;
```

## 3. Índice Completo dos 65 Chats do Projeto
1. `Exportar projeto` — pacote de exportação/migração (17 PDFs, inventário SHA-256, guia).
2. `Departamento de Administração FEAAC` — requerimento de diploma PPAC/UFC (matrícula 569106, defesa 09/04/2026, APROVADO, média 8,57).
3. `Preenchimento de termo autorizado` — termo institucional de autorização.
4. `Reescrita com ABNT NBR` — vinculação ao projeto *Estudos Exploratórios sobre Gestão Cultural* (Prof. Lázaro, 2024).
5. `Apresentação Dissertação Mapa Cultural` — roteiro de 18 slides para a defesa.
6. `Referências em ABNT` — formatação ABNT NBR 6023 da bibliografia.
7. `Resumo de dissertação cultural` — Resumo/Abstract estruturados.
8. `Obra Avritzer 2002` — conferência da referência de Avritzer (2002).
9. `Referências ABNT NBR 6023` — revisão geral das referências.
10. `Apêndices da Dissertação` — Apêndices A–M, Anexos A–C e SQL do Apêndice C (31.250 usuários).
11. `Análise territorial Mapa Cultural` — refinamento das Conclusões (infraestrutura, UX mobile, SIEC).
12. `Correção de Trecho Acadêmico` — revisão acadêmica das 4 contribuições analíticas.
13. `Análise e Discussão dos Resultados` — reconciliação de raça/cor para `31.325` usuários ativos (fev/2026).
14. `Municípios Região Cariri CE` — depuração dos 27 municípios do Cariri, `Jaguarétama`, `Marco` e queries SQL territoriais.
15. `Revisão de Literatura · 31250` — atualização de `31.040` para `31.250` na introdução do Cap. 4.
16. `Reescrever conforme dados` — processamento de 11 CSVs do Metabase (`02/03/2026`) e padronização de gênero/raça.
17. `Referências ABNT NBR 6023` — alinhamento de citações Cap. 1 e 2 com PDFs do projeto.
18. `Alterações na Dissertação` — troca de SPSS por Metabase SQL, remoção de afirmações causais, LGPD/CNS 510/2016.
19. `Estrutura de Dissertação` — conexão da seção 4.4.3 ao IDH de bairros de Fortaleza e IDM do IPECE.
20. `Metodologia pesquisa cultural` — revisão do Cap. 3.
21. `Revisão Capítulo 1 Introdução` — revisão de coerência do Cap. 1.
22. `Sugestões de Alteração Banca` — revisão do Cap. 2 e recomendações da banca.
23. `IDH Centro Fortaleza` — referência do painel Tableau de IDH por bairro de Fortaleza.
24. `Estrutura dissertação apresentação` — esboço da apresentação.
25. `Gráficos nos Textos` — inventário de figuras inseridas no texto.
26. `Correções da Banca` — matriz oficial de resposta às correções da banca.
27. `Reformulação de objetivo de pesquisa` — reescrita dos objetivos após qualificação.
28. `Apontamentos da banca` — organização dos apontamentos da banca.
29. `Elaboração de ofício institucional` — minuta de protocolo para a Secult-CE.
30. `Avaliação usando método MAX` — análise dos 399 registros do Hotjar + Apêndice B (ISO 9241-11, Nielsen, MAX).
31. `Referência site Mutirão` — referência ABNT do 3º Encontrão Hacker (`mutirao.org.br`).
32. `Nuvem de palavras` — geração da nuvem de palavras do Hotjar.
33. `Análise de regressão` — interpretação do modelo de regressão múltipla (depois removido).
34. `Solicitação de uso de dados` — Ofício à Secretária Luisa Cela (Secult-CE).
35. `Referências ABNT NBR 6023` — Lista de Figuras.
36. `Onde encontrar renda per capita` — modelo reduzido (`β ≈ 2,97`) e fontes de renda.
37. `Reescrita considerações finais` — reescrita do Cap. 5.
38. `Como fazer regressão` — scripts em R (`scatterplot3d`, `plotly`).
39. `Organização das considerações finais` — estruturação do Cap. 5.
40. `Preenchimento de dados` — preenchimento com CSV `agentes_por_municipio` (ago/2025: Fortaleza 23.268, Juazeiro 2.159, Caucaia 1.852, Maracanaú 1.491, Sobral 1.392).
41. `Estruturação regressão linear múltipla` — estruturação econométrica anterior.
42. `Sistemas setoriais Secult CE` — panorama dos sistemas setoriais da Secult-CE.
43. `Perfil do usuário Mapa Cultural` — análise de perfil (ago/2025, 7 CSVs).
44. `Análise de dados Google Analytics` — análise de 6 PDFs do GA (ago/2025).
45. `Google Analitcs para add` — consolidação das seções 4.2–4.6 no Word.
46. `Projeto` — rascunho inicial (abr/2025) de 2.1/2.2.
47. `Resumo dissertação Mapa Cultural` — rascunhos iniciais de Resumo/Abstract.
48. `Regressão linear` — busca de menções à regressão nos arquivos.
49. `Stakeholders mapa cultural` — mapeamento de stakeholders.
50. `Análise de conteúdo Bardin` — metodologia de Bardin + referências ABNT.
51. `Lista de abreviaturas` — extração de siglas do Cap. 1.
52. `Capítulo Secult Ceará` — redação institucional da Secult-CE.
53. `Estrutura de dissertação cultural` — seção 2.4 Usabilidade & UX.
54. `Lista de abreviaturas` — lista alfabética consolidada.
55. `Resumo do trabalho acadêmico` — rascunho inicial de resumo.
56. `Método MAX de usabilidade` — adaptação do método MAX (cartões de emoção) ao NPS/Hotjar.
57. `Usabilidade Mapa Cultural Ceará` — objetivos específicos alinhados à Lei nº 18.012/2022.
58. `Objetivo dissertação Mapa Cultural` — instrumentos do SIEC e objetivos com base em Carvalho (2018).
59. `Objetivos Específicos Resumidos` — síntese com Carvalho (2018) e Souza (2021).
60. `Coleta de dados Hotjar` — expansão da seção 3.3 (GA + Hotjar sob LGPD).
61. `Expansão de parágrafo acadêmico` — métodos mistos (Paranhos et al., 2016; Souza, 2021; lançamento 16/05/2015).
62. `3,3 Coleta de dados` — reescrita da seção 3.3 com Metabase e SMCs.
63. `Busca Hotjar em bases` — levantamento em SPELL, SciELO, Scopus, WoS e CAPES.
64. `Transcrição de áudio` — estrutura inicial e 4 eixos do Cap. 2.
65. `Modernização Mapa Cultural Ceará` — artigo sobre Mapa Cultural v8 ("Aurora" — PHP 8.4, Symfony 7, PostgreSQL 16, MongoDB 7, Bootstrap 5.3, ISO/IEC 12207).
