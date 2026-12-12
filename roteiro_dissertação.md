
## Roteiro de Análise de UX e Usabilidade (Metodologia + Recomendações)

1. **Base conceitual (ISO 9241-11 + Heurísticas de Nielsen)**
   - Avalia **eficácia**, **eficiência** e **satisfação** no contexto de uso dos agentes culturais e gestores públicos, identificando violações heurísticas (visibilidade do status do sistema, prevenção e recuperação de erros, controle e liberdade do usuário).

2. **Análise pós-uso dos relatos do Hotjar — Método MAX (CAVALCANTE; RIVERO; CONTE, 2015)**
   - Classificação dos relatos espontâneos (`800` respostas, sendo `76` relatos críticos com captura de tela) em categorias de experiência pós-uso: **Erro / Frustração**, **Dificuldade / Lentidão**, **Dúvida / Orientação**, **Sugestão / Melhoria** e **Elogio / Satisfação**.
   - Cruzamento das categorias com as **capturas de tela** (`hotjar_capturas/capturas/`) para evidenciar visualmente os pontos de ruptura (ex.: recuperação de senha em `autenticacao`, upload travado em `inscricao` e modal de recorte no mobile em `agentes`).

3. **Métricas de eficiência e alertas interpretativos — NKOOM (2026)**
   - Uso de **taxa de erros**, **desorientação navegacional (*Lostness*)** e **satisfação segmentada** por seção (`pagina_secao`) e dispositivo (`phone` vs. `desktop`).
   - Aplicação do alerta metodológico de **Nkoom (2026)**: não tratar alto tempo de sessão ou elevado número de páginas vistas como satisfação positiva sem cruzar com conclusão de tarefa e relatos qualitativos.

4. **Recomendação de monitoramento contínuo — FINSTAD (2010)**
   - Como desdobramento prático para a Secult-CE (seção de Recomendações / Trabalhos Futuros), propor a incorporação do **UMUX** (*Usability Metric for User Experience*, 4 itens alinhados à **ISO 9241-11**) nas pesquisas contínuas do Mapa Cultural, gerando um índice padronizado de 0 a 100 comparável ao longo do tempo.

### Referências adicionadas (ABNT)
- FINSTAD, Kraig. The Usability Metric for User Experience. **Interacting with Computers**, v. 22, n. 5, p. 323–327, 2010. DOI: https://doi.org/10.1016/j.intcom.2010.04.004.
- NKOOM, Matilda. **Measuring What Matters**: a quantitative UX evaluation framework for AI-assisted home search. College Station: Texas A&M University, 2026. Disponível em: https://arxiv.org/abs/2606.21663. Acesso em: 5 dez. 2026. *(arXiv:2606.21663v1 [cs.HC], 19 jun. 2026).*


---

## Achados Adicionais — Hotjar (Moda/Mediana) e Sazonalidade dos Editais (05/12/2026)

### 1. Hotjar — Experiência do Usuário (`hotjar.respostas_v2`, n = 800, 22/02/2024 a 05/12/2026)
Atendendo à recomendação do Prof. Dr. Érico Veras Marques (banca de defesa) de adotar a **moda** em substituição/complemento à média aritmética para variáveis ordinais/discretas:

* **Resumo estatístico:**
  * **Total de respostas:** 800 (352 com relato textual)
  * **Moda:** `5`
  * **Mediana:** `4`
  * **Média (complementar):** `3,48`
* **Distribuição de frequências (%) das notas:**
  * **Nota 1:** 173 (`21,63%`)
  * **Nota 2:** 75 (`9,38%`)
  * **Nota 3:** 92 (`11,50%`)
  * **Nota 4:** 119 (`14,88%`)
  * **Nota 5:** 341 (`42,63%`)
* **Recorte anual (Moda / Mediana / Média complementar):**
  * **2024** (n = 204): moda `5` | mediana `4` | média `3,75`
  * **2025** (n = 275): moda `5` | mediana `4` | média `3,37`
  * **2026** (n = 321): moda `5` | mediana `4` | média `3,39`
* **Interpretação:** Há polarização entre a nota máxima (`5`, com 42,63%) e a nota mínima (`1`, com 21,63%), o que puxa a média aritmética para `3,48`. A **moda (`5`)** e a **mediana (`4`)** retratam com maior fidelidade a tendência central das avaliações.

### 2. Sazonalidade dos Ciclos de Editais (`opportunity` e `registration` — Mapas Mirror / Metabase)
* **Oportunidades (`opportunity`, total: 5.811 em 117 meses a partir de mai/2015):**
  * **Maiores picos:** Outubro (`702`), Setembro (`670`), Maio (`619`), Março (`578`) e Novembro (`568`).
  * **Menores volumes:** Janeiro (`263`), Dezembro (`284`) e Fevereiro (`309`).
* **Inscrições (`registration`, total: 288.825 em 116 meses a partir de out/2015):**
  * **Maiores picos:** Março (`39.808`), Outubro (`36.482`), Novembro (`33.711`) e Setembro (`26.506`).
  * **Menores volumes:** Dezembro (`13.303`), Agosto (`16.337`), Julho (`17.162`) e Janeiro (`17.209`).
* **Síntese:** Os ciclos de editais concentram-se em dois grandes momentos anuais — **1º semestre (março–maio)** e, com maior intensidade, **2º semestre (setembro–novembro)** — com queda acentuada em **dezembro–janeiro**.

### 3. Calendário e Ciclos dos Editais da Secult-CE (busca na internet)
* **Onde são centralizados:** No **Mapa Cultural do Ceará** (`mapacultural.secult.ce.gov.br`) e no **Portal de Editais da Secult-CE** (`editais.cultura.ce.gov.br`), onde os editais são listados por fase (*Consulta Pública*, *Conhecimento Público*, *Inscrições Abertas*, *Processo de Seleção* e *Em Formalização*).
* **Como funcionam os ciclos:** A Secult-CE organiza parte do fomento em **ciclos culturais contínuos ou sazonais** (agrupados sob o selo **"Ciclos Secult Ceará"** no Mapa Cultural), como o *Ciclo Ceará Carnavalesco*, *Ciclo de Cultura Popular*, além de editais setoriais (artes, audiovisual, etc.).
* **Fases e acompanhamento:** Cada edital passa por janela de **Consulta/Conhecimento Público** (antes da abertura) e **Inscrições Abertas** (janela de algumas semanas para submissão), com divulgação contínua nos boletins oficiais da secretaria (`ce.gov.br/secult`).

---

## Consolidação Metodológica e Empírica — Nkoom (2026), GA4 × Hotjar v3 e Painel Metabase (05/12/2026)

### 1. Base Unificada `hotjar.respostas_v3` e Capturas de Tela
* **Merge `v2` + CSV (`hj_responses_1922465b_1363247.csv`):** unificação 1-para-1 dos **800 registros** (`22/02/2024` a `05/12/2026`, `352` com relato textual em `q2_comentario`) pela chave `id_resposta` (`prid=` em `Response URL`).
* **Novos campos incorporados na `v3`:** `hotjar_user_curto`, `hotjar_user_id` (`uuid`), `response_url`, `data_hora_utc` e `url_captura` — mantendo `informou_email` apenas como booleano (conformidade LGPD / Res. CNS nº 510/2016).
* **Identificação de usuários (`hotjar_user_id`):** `565` respostas possuem UUID zerado (`00000000-0000-0000-0000-000000000000`, sem atribuição persistente); `235` respostas pertencem a `197` usuários identificados distintos (`25` recorrentes, com 2 a 6 respostas).
* **Vínculo com capturas de tela:** todos os `800` registros possuem `tem_captura_tela = true` e correspondência exata em `hotjar_capturas/capturas/` (`001_857548610.jpg` a `800_974864394.jpg`), servidos localmente pelo container `hotjar-capturas-server` (`http://localhost:8766/capturas/...`).

### 2. Cruzamento GA4 × Hotjar (`v3`) — Aplicação de Nkoom (2026)
Views criadas no PostgreSQL (`mapas`): `hotjar.vw_nkoom_secao_dispositivo`, `hotjar.vw_cruzamento_ga4_dispositivo` e `hotjar.vw_cruzamento_ga4_mensal`.

#### 2.1 Comparativo por Dispositivo (`ga4.dispositivos_navegadores` [01/02/2024–28/02/2026] × `hotjar.respostas_v3`)
| Dispositivo | GA4 Usuários Ativos | GA4 Sessões | GA4 Engajamento | GA4 Pág./Sessão | GA4 Duração Média | Hotjar (`n`) | Média `q1` | Insatisfeitos (1–2) | Satisfeitos (4–5) | Erro nos Coment. | Desorientação nos Coment. |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **`desktop`** | 407.882 | 1.389.782 | **60,72%** | **5,50** | **492,14 s** (~8m12s) | 231 | **3,23** | **34,2%** | 46,8% | **27,6%** | **6,1%** |
| **`mobile` (`phone`)** | 621.280 | 986.371 | **36,08%** | **3,00** | **157,72 s** (~2m38s) | 563 | **3,56** | **30,0%** | 61,5% | **14,6%** | **5,9%** |
| **`tablet`** | 7.422 | 13.396 | 46,04% | 3,77 | 270,39 s | 6 | 4,67 | 0,0% | 100,0% | 0,0% | 0,0% |
| **`smart tv`** | 106 | 121 | 33,88% | 1,78 | 90,68 s | — | — | — | — | — | — |

* **Alerta de Nkoom (2026) confirmado:** o `desktop` apresenta maior permanência (`492,14 s`) e mais páginas/sessão (`5,50`), mas **pior satisfação média (`3,23`)**, **maior insatisfação (`34,2%`)** e **quase o dobro de relatos de erro/falha (`27,6%` vs. `14,6%`)**.
* **Contraste mensal (GA4 × Hotjar, `n >= 15`):** `2024-11` (`5,08` pág./sessão; `453,47 s`; `56,71%` engajamento) registrou **`40,0%` de insatisfação** (média `3,05`, `n=20`), enquanto `2024-12` (`4,49` pág./sessão; `368,99 s`; `50,00%` engajamento) teve **`0,0%` de insatisfação** (média `4,74`, `n=19`). O pior mês no Hotjar foi `2025-06` (`47,3%` insatisfeitos; média `2,89`; `n=55`), apesar de engajamento acima de 50% no GA4 (`51,70%`).

#### 2.2 Segmentação por Seção × Dispositivo (`hotjar.vw_nkoom_secao_dispositivo`, `n >= 10`)
* **`autenticacao` (gargalo transversal):** `desktop` (`n=55`, média `1,89`, **`76,4%`** notas 1–2, **`47,1%`** erro/falha nos comentários) e `phone` (`n=99`, média `2,12`, **`71,7%`** notas 1–2, `26,3%` erro/falha).
* **`oportunidade` (assimetria mobile):** `phone` (`n=51`, média `3,06`, **`43,1%`** notas 1–2, **`28,0%`** erro/falha) vs. `desktop` (`n=18`, média `3,61`, `27,8%` notas 1–2, `0,0%` erro/falha).
* **Outros focos:** `agentes` `desktop` (`33,3%` erro/falha; `16,7%` desorientação nos comentários), `painel` `phone` (`15,4%` desorientação), `busca` `phone` (`13,0%` desorientação) e `(home)` `phone` (`n=28`, média `3,21`, `39,3%` notas 1–2).

### 3. Explorações Web do GA4 (`383733847`, janela de retenção de eventos: 2 meses, `05/10/2026–05/12/2026`)
* **Funil fechado (`/` → `oportunidade|busca` → `autenticacao` → `inscricao`):**
  * Conversão total da Etapa 1 até a Etapa 4: **`22,46%`** (`3.978` de `17.711` usuários ativos), sendo **`24,58%` no desktop** (`2.952` de `12.012`) contra **`17,81%` no mobile** (`987` de `5.541`).
  * **Ponto de ruptura no mobile:** na transição `Autenticação → Inscrição`, o abandono no `mobile` atinge **`54,26%`** (`1.171` de `2.158`) no funil fechado e **`68,78%`** no funil aberto (vs. `24,54%` fechado / `36,15%` aberto no `desktop`).
* **Exploração de Caminho (`session_start`, `213.635` eventos):**
  * Fluxo dominante: `session_start` → `/` (`35.734`) → `/autenticacao/` (`21.247`) → `/painel/` (`16.707`) → `/painel/inscricoes/` (`2.914`) ou `/busca/` (`2.674`).
  * **Sinal comportamental de retrocesso (*backtracking*):** de `/` → `/busca/` (`7.774` eventos), o principal próximo passo é o **retorno para `/`** (`2.401` eventos, ~`30,9%`).
* **Nota metodológica sobre *Lostness* ($L$):** não foi calculado o índice formal $L$ sessão a sessão por indisponibilidade de *clickstream* individual (`ga_session_id` em BigQuery) para o histórico retroativo e por opção de não utilizar a subamostra manual de 47 gravações do Hotjar; a desorientação navegacional foi operacionalizada por triangulação (retrocesso no GA4 Path, abandono entre etapas no GA4 Funnel, profundidade × insatisfação e desorientação declarada no Hotjar).

### 4. Evidências Visuais Inspecionadas (`hotjar_capturas/capturas/`)
* **`autenticacao` (`phone`, nota 1):** `796_974716797.jpg` — banner vermelho *"Email ou token inválidos"* em `Recuperar senha` com ícone de Libras sobreposto ao campo `Senha`.
* **`oportunidade` (`phone`, nota 1):** `593_950658456.jpg` — cabeçalho comprimido e banner do edital cortado lateralmente no celular.
* **`inscricao` (`phone`, nota 1):** `227_876531900.jpg` — lista extensa de anexos obrigatórios e botões fixos `Validar inscrição`/`Salvar` sem indicação objetiva do bloqueio.
* **`busca` (`desktop`, nota 1):** `797_974814301.jpg` — busca por `"ANEXOS"` com filtros ativos retorna área vazia em branco, sem feedback de "nenhum resultado".
* **`agentes` (`desktop`, nota 2):** `721_962228984.jpg` — modo de edição com marcação escura em campos e ícone `!` em redes sociais sem resumo explícito de erro.
* **`painel` (`desktop`, nota 1):** `576_946088236.jpg` — aba `Rascunhos` de `Minhas inscrições` com imagem quebrada e relato de permissão negada.

### 5. Painel e Cards no Metabase (`http://localhost:3000`)
* **Cards atualizados para `hotjar.respostas_v3`:** `123`, `125`, `126`, `144` (`Relatos por Seção (v3)`), `145` (`Distribuição por Dispositivo (v3)`), `146` (`Mural Crítico com Captura (v3)`, renderizando `url_captura` como imagem) e `147`–`152`.
* **Novo Painel 9 (`http://localhost:3000/dashboard/9`):** `Painel — Análise Integrada UX: Nkoom (2026) (GA4 × Hotjar v3)`, integrando os novos cards `153` (GA4 × Hotjar por Dispositivo), `154` (Seção × Dispositivo), `155` (Top Seções Críticas) e `156` (Evolução Mensal GA4 × Hotjar) aos cards `145` e `146`.


---

## Texto Atualizado para Inserção na Dissertação — Nkoom (2026), Referencial Teórico e Resultados

### 1. Atualização do Referencial Teórico (inserir na Seção 2.7 Usabilidade, experiência do usuário e inclusão digital, após ISO 9241-11 / Nielsen e Budiu)

Embora indicadores clássicos de *web analytics* — como duração média da sessão, número de páginas visualizadas e taxa de engajamento — sejam amplamente empregados para mensurar o comportamento de navegação (CUTRONI, 2010; KAUSHIK, 2010), a literatura recente de avaliação quantitativa da experiência do usuário (UX) adverte contra sua leitura isolada. Ao propor um modelo multidimensional de avaliação de UX articulando qualidade do sistema, eficiência da interação, mensuração atitudinal e calibração de confiança, Nkoom (2026) destaca que métricas agregadas de permanência e volume de navegação não distinguem, por si sós, engajamento produtivo de fricção operacional.

Sob essa perspectiva metodológica — originalmente formulada para sistemas digitais de busca assistida e aqui adaptada ao contexto de plataformas públicas culturais —, tempos elevados de sessão ou maior número de páginas percorridas não devem ser interpretados automaticamente como satisfação positiva sem o cruzamento com indicadores de conclusão de tarefa, ocorrência de erros, desorientação navegacional e relatos qualitativos dos usuários (NKOOM, 2026). Em serviços públicos digitais mediados por editais e formulários complexos, uma sessão longa no computador pode refletir justamente retrabalho, travamentos ou tentativas repetidas de autenticação, enquanto sessões curtas em smartphones frequentemente expressam abandono precoce diante de barreiras de responsividade e legibilidade (NIELSEN; BUDIU, 2012; CGI.BR, 2023).

Dessa forma, a articulação entre telemetria comportamental (Google Analytics 4), funis de conclusão por etapa, percepção atitudinal (escala Likert e relatos abertos no Hotjar) e evidências visuais de interface permite operacionalizar os pilares de eficácia, eficiência e satisfação da ISO 9241-11 (2018) de modo integrado, evitando vieses interpretativos na avaliação da participação cultural digital.

Embora as dez heurísticas de Nielsen (1994) e as diretrizes de usabilidade móvel de Nielsen e Budiu (2012) constituam referenciais clássicos da Interação Humano-Computador, sua aplicação neste estudo é atualizada e contextualizada por contribuições contemporâneas voltadas à experiência móvel e a serviços públicos digitais (BUDIU, 2023; PEREIRA; MORAIS; SERRANO, 2024; NKOOM, 2026), bem como por avaliações prévias do próprio Mapa Cultural do Ceará (ARAÚJO; CARNEIRO; DARIN, 2021).

---

### 2. Atualização dos Resultados e Discussão (Seções 4.2, 4.3 e Tabela 5)

#### 4.2.X Cruzamento entre métricas de navegação (GA4) e percepção atitudinal (Hotjar v3) sob o alerta de Nkoom (2026)

A série consolidada do Google Analytics 4 (`01/06/2023` a `02/12/2026`, totalizando `4.048.282` sessões em `ga4.dispositivos_navegadores`), quando cruzada com a base ampliada do Hotjar (`hotjar.respostas_v3`, `22/02/2024` a `05/12/2026`, `n = 800` respostas e `352` relatos textuais, correspondendo a `197` usuários identificados distintos e `565` sessões sem identificador persistente), evidencia que maior permanência e profundidade de navegação não se traduzem em maior satisfação.

| Dispositivo | GA4 Usuários Ativos | GA4 Sessões | GA4 Taxa de Engajamento | GA4 Pág./Sessão | GA4 Duração Média | Hotjar (`n`) | Média (`q1`) | Insatisfeitos (1–2) | Satisfeitos (4–5) | Menção a Erro/Falha (coment.) | Menção a Desorientação (coment.) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `desktop` | 723.553 | 2.407.206 | **60,44%** | **5,63** | **515,23 s** (~8m35s) | 231 | **3,23** | **34,2%** | 46,8% | **27,6%** | **6,1%** |
| `mobile` (`phone`) | 973.704 | 1.616.812 | **38,09%** | **3,15** | **169,12 s** (~2m49s) | 563 | **3,56** | **30,0%** | 61,5% | **14,6%** | **5,9%** |
| `tablet` | 12.326 | 24.073 | 50,21% | 4,17 | 299,22 s | 6 | 4,67 | 0,0% | 100,0% | 0,0% | 0,0% |
| `smart tv` | 166 | 191 | 29,84% | 1,91 | 114,52 s | — | — | — | — | — | — |

Os resultados revelam uma dupla assimetria coerente com o alerta de Nkoom (2026):

* **No `desktop`**, os usuários registram duração média três vezes superior à do `mobile` (`515,23 s` contra `169,12 s`) e quase o dobro de páginas por sessão (`5,63` contra `3,15`), além de `60,44%` de taxa de engajamento. Contudo, é exatamente no `desktop` que o Hotjar registra menor satisfação média (`3,23` vs. `3,56` no `phone`), maior proporção de avaliações negativas (`34,2%` vs. `30,0%`) e quase o dobro de relatos de erros/falhas funcionais (`27,6%` vs. `14,6%`).
* **Na série mensal (`hotjar.vw_cruzamento_ga4_mensal`)**, meses com comportamento quantitativo semelhante no GA4 apresentam experiências opostas no Hotjar: em `2024-11` (`5,08` pág./sessão; `453,47 s`; `56,71%` de engajamento), a insatisfação no Hotjar atingiu `40,0%` (média `3,05`, `n=20`), ao passo que em `2024-12` (`4,49` pág./sessão; `368,99 s`; `50,00%` de engajamento) a insatisfação foi de `0,0%` (média `4,74`, `n=19`). Da mesma forma, picos de insatisfação como `2026-04` (`58,8%` insatisfeitos, média `2,56`, `n=34`) e `2025-06` (`47,3%` insatisfeitos, média `2,89`, `n=55`) ocorreram com durações médias acima de `328 s` e `4,45`–`4,60` páginas por sessão, confirmando que a permanência prolongada frequentemente decorre de atrito operacional.

#### 4.2.Y Conclusão de tarefas e indícios de desorientação (Exploração de Funil e Caminho no GA4)

Como os dados históricos disponíveis do GA4 não possuem exportação individual por `ga_session_id` em BigQuery, não foi calculado o índice formal de *Lostness* ($L$) sessão a sessão. Em consonância com Nkoom (2026), a eficiência e a desorientação foram operacionalizadas por triangulação entre o Funil e a Exploração de Caminho do GA4 (janela máxima de retenção de eventos de 2 meses: `05/10/2026` a `05/12/2026`) e os relatos segmentados do Hotjar:

* **Funil fechado (`/` → `oportunidade|busca` → `autenticacao` → `inscricao`):**
  * Apenas `22,46%` dos `17.711` usuários que iniciam na página inicial alcançam a etapa de inscrição (`24,58%` no `desktop` vs. `17,81%` no `mobile`).
  * O ponto de ruptura mais severo ocorre na transição `Autenticação → Inscrição`: enquanto no `desktop` `75,46%` superam a autenticação (`24,54%` de abandono), no `mobile` o abandono chega a `54,26%` (mais da metade dos usuários de celular desiste exatamente nessa etapa).
* **Indícios agregados de retorno/retrabalho (Exploração de Caminho, `213.635` sessões `session_start`):**
  * Entre os usuários que saem da página inicial (`/`) para `/busca/` (`7.774` eventos), o principal passo seguinte é retornar diretamente para `/` (`2.401` eventos, equivalente a `30,9%` de retrocesso ao ponto de origem), antes de alcançar páginas específicas de editais.

#### 4.3.X Segmentação por seção (`pagina_secao`), dispositivo e evidência visual (`hotjar.respostas_v3`)

A segmentação das `800` respostas do Hotjar por seção e dispositivo (`hotjar.vw_nkoom_secao_dispositivo`), apoiada pela inspeção direta das capturas de tela vinculadas (`arquivo_captura`), localiza os gargalos específicos da jornada:

* **`autenticacao` (gargalo transversal):** concentra a pior avaliação em ambos os dispositivos — `desktop` (`n=55`, média `1,89`, `76,4%` de notas 1–2, `47,1%` dos comentários relatando erro/falha) e `phone` (`n=99`, média `2,12`, `71,7%` de notas 1–2, `26,3%` erro/falha). As capturas confirmam falhas explícitas na recuperação de senha (ex.: alerta *"Email ou token inválidos"* em `796_974716797.jpg`).
* **`oportunidade` (assimetria mobile vs. desktop):** no `phone` (`n=51`), a média cai para `3,06` com `43,1%` de insatisfação e `28,0%` de relatos de erro/falha nos comentários (contra média `3,61`, `27,8%` de insatisfação e `0,0%` de erro no `desktop`, `n=18`), com capturas mostrando cabeçalho comprimido e banners cortados lateralmente (`593_950658456.jpg`).
* **`inscricao`, `busca`, `agentes` e `painel`:** em `inscricao`, embora a média no `phone` (`4,03`, `n=29`) e no `desktop` (`3,82`, `n=55`) seja superior, os relatos negativos registram bloqueio total da tarefa (*"Não está enviando o projeto e nem salvando"*, `227_876531900.jpg`; *"O sistema trava demais"*). Já os indícios de desorientação declarada concentram-se em `agentes` no `desktop` (`16,7%` dos comentários; `33,3%` de erros na edição de perfil, `721_962228984.jpg`), `painel` no `phone` (`15,4%`) e `busca` no `phone` (`13,0%`), além de buscas no `desktop` que retornam tela totalmente vazia sem feedback ao usuário (`797_974814301.jpg`).

#### 4.3.4 (Atualização da Tabela 6) Correspondência entre achados empíricos e as 10 Heurísticas de Nielsen

A tabela a seguir sistematiza o mapeamento dos achados empíricos da pesquisa (base unificada `hotjar.respostas_v3` com `n = 800` respostas e `352` relatos textuais, cruzamento com o Google Analytics 4 e inspeção das capturas de tela em `hotjar_capturas/capturas/`) para cada uma das dez heurísticas de usabilidade de Nielsen (1994):

| Heurística | Achados Empíricos (Hotjar, GA4 e Capturas de Tela) | Descrição |
| :--- | :--- | :--- |
| **1. Visibilidade do status do sistema** | • **`inscricao`:** relatos de travamento e ausência de feedback (*"Não está enviando o projeto e nem salvando"*; *"O sistema trava demais"*). Na captura `227_876531900.jpg` (`phone`, nota 1), os botões fixos `Validar inscrição` / `Salvar` não indicam objetivamente o motivo do bloqueio.<br>• **`busca` (`desktop`, nota 1):** busca por `"ANEXOS"` com filtros ativos retorna tela totalmente em branco, sem mensagem de "nenhum resultado" (`797_974814301.jpg`).<br>• **Efeito no comportamento (GA4 × Hotjar):** no `desktop`, sessões longas (`515,23 s`; `5,63` pág./sessão) coexistem com `34,2%` de insatisfação (notas 1–2) e `27,6%` de menções a erro/falha nos comentários, indicando retenção por falta de resposta clara do sistema. | O sistema deve sempre informar ao usuário sobre o que está acontecendo, por meio de feedback adequado e em tempo razoável. |
| **2. Correspondência entre o sistema e o mundo real** | • **Linguagem e rotulagem:** relatos no Hotjar apontam dificuldade para localizar funções básicas (botão de inscrição, edição de cadastro de agente, compreensão de exigências de anexos).<br>• **Retrocesso na busca (GA4 Path, `213.635` `session_start`):** entre os usuários que saem da página inicial (`/`) para `/busca/` (`7.774` eventos), `30,9%` (`2.401` eventos) retornam imediatamente para `/`, sinalizando descompasso entre a expectativa do usuário e a organização/terminologia da busca. | A interface deve utilizar a linguagem do usuário, com termos e convenções familiares, em vez de jargões técnicos. |
| **3. Controle e liberdade do usuário** | • **Abandono em fluxos críticos (GA4 Funil fechado, `05/10–05/12/2026`):** apenas `22,46%` (`3.978` de `17.711`) concluem da página inicial até `inscricao`; na transição `Autenticação → Inscrição`, o abandono no `mobile` chega a `54,26%` (`68,78%` no funil aberto).<br>• **`painel` (`desktop`, nota 1):** a aba `Rascunhos` de `Minhas inscrições` apresenta imagem quebrada e relato de permissão negada (`576_946088236.jpg`), restringindo a retomada e a edição de rascunhos pelo usuário. | O sistema deve oferecer “saídas de emergência”, como funções de desfazer e refazer, para que o usuário possa recuperar-se de erros facilmente. |
| **4. Consistência e padrões** | • **Assimetria `desktop` vs. `mobile` (`phone`):** no GA4 (`01/06/2023–02/12/2026`), o `mobile` registra `38,09%` de engajamento e `169,12 s` médios (contra `60,44%` e `515,23 s` no `desktop`).<br>• **`oportunidade` (Hotjar `v3`):** no `phone` (`n = 51`), a média cai para `3,06` (`43,1%` notas 1–2; `28,0%` erro/falha) contra `3,61` no `desktop` (`n = 18`; `27,8%` notas 1–2; `0,0%` erro).<br>• **Evidência visual (`593_950658456.jpg`, `phone`):** cabeçalho comprimido e banner/campos cortados lateralmente, com relatos de links de editais e anexos cortados ao meio. | A interface deve manter consistência no uso de termos, símbolos e fluxos, evitando que o usuário precise interpretar significados diferentes. |
| **5. Prevenção de erros** | • **`autenticacao` (gargalo transversal):** concentra as piores notas no Hotjar `v3` — `desktop` (`n = 55`, média `1,89`, `76,4%` notas 1–2, `47,1%` erro/falha nos comentários) e `phone` (`n = 99`, média `2,12`, `71,7%` notas 1–2, `26,3%` erro/falha).<br>• **Falhas previsíveis:** `82,4%` dos comentários em `autenticacao` no `desktop` e `63,2%` no `phone` mencionam senha, login, recuperação ou CPF (não entrega de e-mails de confirmação, bloqueios de conta e falhas de token). | Sempre que possível, o sistema deve ser projetado para prevenir erros antes que eles ocorram. |
| **6. Reconhecimento em vez de memorização** | • **Desorientação declarada (Hotjar `v3`):** concentra-se em `agentes` no `desktop` (`16,7%` dos comentários), `painel` no `phone` (`15,4%`) e `busca` no `phone` (`13,0%`).<br>• **Carga cognitiva na inscrição (`227_876531900.jpg`):** lista extensa de anexos obrigatórios e fluxos pouco autoexplicativos exigem que o usuário memorize etapas e requisitos de validação, induzindo navegação por tentativa e erro. | Deve-se minimizar a carga de memória do usuário, tornando visíveis ações, opções e objetos relevantes no contexto. |
| **7. Flexibilidade e eficiência de uso** | • **Desempenho desigual entre perfis e seções:** seções de consulta/gestão têm avaliações mais altas entre usuários já logados (`agente` no `phone`: média `4,45`, `8,0%` notas 1–2; `painel` no `phone`: média `4,22`, `13,8%` notas 1–2).<br>• **Baixa eficiência nos picos sazonais de editais** (mar.–mai. e set.–nov.): ausência de atalhos ou fluxos ágeis de submissão faz com que usuários em `desktop` acumulem `5,63` páginas/sessão e `515,23 s` com `34,2%` de insatisfação. | O sistema deve ser fácil de usar para iniciantes, mas também permitir atalhos e recursos avançados para usuários experientes. |
| **8. Estética e design minimalista** | • **Sobrecarga visual no `mobile`:** em `(home)` no `phone` (`n = 28`), a insatisfação atinge `39,3%` (média `3,21`).<br>• **Evidências visuais:** `oportunidade` (`593_950658456.jpg`) exibe cabeçalho comprimido e cortes laterais; `inscricao` (`227_876531900.jpg`) exibe bloco extenso de anexos com botões fixos ocupando a tela; `autenticacao` (`796_974716797.jpg`) mostra o ícone de Libras sobreposto ao campo `Senha`. | A interface deve apresentar apenas informações essenciais, evitando elementos visuais ou textuais desnecessários. |
| **9. Ajudar o usuário a reconhecer, diagnosticar e corrigir erros** | • **`autenticacao` (`796_974716797.jpg`, `phone`, nota 1):** banner vermelho *"Email ou token inválidos"* em `Recuperar senha`, sem explicar a causa nem orientar a correção.<br>• **`agentes` (`721_962228984.jpg`, `desktop`, nota 2):** marcação escura em campos e ícone `!` em redes sociais sem resumo explícito do erro (`33,3%` de menções a erro/falha em `agentes` no `desktop`).<br>• **`inscricao` (`227_876531900.jpg`):** validação bloqueada sem apontar qual anexo ou campo impede o envio. | As mensagens de erro devem ser claras, indicar precisamente o problema e sugerir soluções adequadas. |
| **10. Ajuda e documentação** | • **Valor institucional vs. suporte insuficiente:** apesar de a maioria reconhecer a utilidade da plataforma (moda `5`, com `42,63%` de notas 5 no Hotjar `v3`), faltam tutoriais contextualizados, orientações passo a passo na recuperação de senha/cadastro e ajuda acessível no momento da inscrição em editais. | Embora o ideal seja que o sistema seja autoexplicativo, deve-se oferecer documentação acessível, focada na tarefa e de fácil consulta. |

---

### 3. Referências para incluir em REFERÊNCIAS (ABNT NBR 6023)

* BUDIU, Raluca. **The State of Mobile User Experience**. Nielsen Norman Group, 2023. Disponível em: https://www.nngroup.com/articles/state-mobile-ux/. Acesso em: 11 dez. 2026.
* NKOOM, Matilda. *Measuring What Matters: A Quantitative UX Evaluation Framework for AI-Assisted Home Search*. arXiv:2606.21663 [cs.HC], jun. 2026. Disponível em: https://arxiv.org/abs/2606.21663. Acesso em: 5 dez. 2026.
* PEREIRA, Clarissa Evelin; MORAIS, Cleber; SERRANO, Paulo Henrique Souto Maior. Avaliações de Usuários do Aplicativo “gov.br” como Base para Análise de Usabilidade. **Brazilian Journal of Information Science**, v. 18, e024037, 2024. DOI: https://doi.org/10.36311/1981-1640.2024.v18.e024037.


---

## Guia Operacional — Aplicação de Nkoom (2026), Taxa de Erros, Conclusão de Tarefa e *Lostness*

### 1. Aplicação do alerta metodológico de Nkoom (2026) nos nossos dados (recorte 01/02/2024–28/02/2026)

O cruzamento entre **GA4** (`01/02/2024` a `28/02/2026`, `2.389.670` sessões no banco `mapas`) e **Hotjar** (`22/02/2024` a `05/12/2026`, `800` respostas, sendo `352` com comentário em `q2_comentario`) ilustra exatamente por que tempo de sessão e páginas vistas não podem ser lidos como satisfação positiva isolada:

| Fonte / Indicador | `desktop` | `mobile` / `phone` | Leitura pelo alerta de Nkoom (2026) |
| :--- | :---: | :---: | :--- |
| **GA4 — Sessões** | 1.389.782 | 986.371 | Alto volume nos dois canais (621.280 usuários ativos no mobile vs. 407.882 no desktop) |
| **GA4 — Páginas / sessão** | **5,50** | **3,00** | Mais páginas no desktop não significa navegação fluida; pode refletir retrabalho/tentativas |
| **GA4 — Duração média ponderada** | **492,14 s** (~8 min 12 s) | **157,72 s** (~2 min 38 s) | Permanência maior no desktop coexiste com maior insatisfação declarada |
| **GA4 — Taxa de engajamento** | **60,72%** | **36,08%** | Mobile tem abandono precoce alto, mas ainda assim nota média superior no Hotjar |
| **Hotjar — Média `q1_avaliacao_1a5`** | **3,23** (n=231) | **3,56** (n=563) | Desktop tem satisfação média menor que `phone` |
| **Hotjar — Insatisfação (notas 1–2)** | **34,2%** (79/231) | **30,0%** (169/563) | Mais de 1/3 das avaliações no desktop são críticas (1 ou 2) |

**Conclusão interpretativa:** No `desktop`, os `492,14 s` e `5,50 páginas/sessão` não indicam sucesso pleno da jornada: quando cruzados com o Hotjar, revelam usuários retidos em travamentos, recuperação de senha e fluxos burocráticos. No `mobile` (`phone`), a duração curta (`157,72 s`) reflete desistência diante de barreiras de interface (ex.: leitura de editais/anexos).

### 2. Satisfação segmentada por `pagina_secao` × `dispositivo` (`hotjar.respostas_v2` / `v3`)

Segmentando `q1_avaliacao_1a5` por `pagina_secao` e `dispositivo`, aparecem dois padrões distintos:

* **Gargalo transversal (`autenticacao`):** pior seção em ambos os dispositivos:
  * `desktop` (`n=55`): média `1,89` | `76,4%` de notas 1–2
  * `phone` (`n=99`): média `2,12` | `71,7%` de notas 1–2
* **Assimetria mobile vs. desktop (`oportunidade`, `(home)` e `inscricao`):**
  * `oportunidade`: no `phone` (`n=51`), média `3,06` e `43,1%` de notas 1–2; no `desktop` (`n=18`), média `3,61` e `27,8%` de notas 1–2. Relatos no `phone` apontam quebra de leitura (*"Os campos com as informações ficam cortados..."*, *"links para baixar o edital e os anexos, tem o texto cortado ao meio"*).
  * `(home)`: no `desktop` (`n=8`), média `2,75` (`50,0%` notas 1–2); no `phone` (`n=28`), média `3,21` (`39,3%` notas 1–2).
  * `inscricao`: concentra mais respostas no `desktop` (`n=55`, média `3,82`, `16,4%` notas 1–2) do que no `phone` (`n=29`, média `4,03`, `13,8%` notas 1–2), mas os comentários negativos registram bloqueio total de conclusão (*"O sistema trava demais"*, *"Não está enviando o projeto e nem salvando"*).
  * Seções de consulta/gestão têm notas mais altas (`agente` no `phone`: média `4,45`, `8,0%` notas 1–2; `painel` no `phone`: média `4,22`, `13,8%` notas 1–2).

### 3. Como aplicar Taxa de Erros e Conclusão de Tarefa com os dados disponíveis

* **Limitação atual do GA4:** As tabelas extraídas (`ga4.dispositivos_navegadores`, `aquisicao_canais`, `geografia`, `serie_diaria`) são agregadas e não trazem eventos de erro HTTP/JS.
* **Operacionalização possível hoje (triangulação Hotjar + banco do Mapa Cultural):**
  * **Taxa de incidência de erros/barreiras nos comentários do Hotjar (`q2_comentario`):** usando triagem lexical nos `352` relatos textuais, é possível calcular a proporção de comentários que relatam erro/falha funcional e barreira de autenticação por seção e dispositivo:
    * Em `autenticacao`: na triagem inicial, relatos de erro/falha aparecem em `15/34` comentários no `desktop` (`44,1%`) e `15/57` no `phone` (`26,3%`); menções a senha/login/recuperação/CPF atingem `28/34` no `desktop` (`82,4%`) e `36/57` no `phone` (`63,2%`). *(Na view `hotjar.vw_nkoom_secao_dispositivo`, com regex ampliada para `nao envia|nao salva`, `desktop` sobe para `16/34` = `47,1%` e `oportunidade` `phone` para `7/25` = `28,0%`.)*
    * Em `oportunidade` (`phone`): `6/25` comentários (`24,0%`, ou `28,0%` na regex ampliada) citam erro/falha/inoperância, contra `0/6` no `desktop`.
    * *(Nota metodológica: como o filtro por palavras-chave não captura todas as formulações — ex.: "Não está enviando o projeto e nem salvando" em `inscricao` — recomenda-se codificação manual/temática das 352 respostas para a tabela final da dissertação.)*
  * **Conclusão de tarefa no banco do Mapa Cultural (`public`):** cruzar a duração/profundidade do GA4 com a taxa de conclusão de inscrições no PostgreSQL (comparando rascunhos não enviados vs. inscrições efetivamente submetidas em `registration`), atendendo diretamente à exigência de Nkoom (2026) de não avaliar duração/páginas sem taxa de conclusão.

### 4. Como tratar Desorientação Navegacional (*Lostness*) — o que dá e o que não dá para fazer hoje

A métrica formal de *Lostness* ($L = \sqrt{(N/S - 1)^2 + (R/N - 1)^2}$) depende de três grandezas por sessão/tarefa: páginas únicas visitadas ($N$), total de páginas percorridas ($S$) e caminho mínimo ótimo ($R$).

* **Lacuna nos dados atuais:** Com as tabelas agregadas do `ga4` no PostgreSQL, não é possível calcular o índice $L$ exato, pois não há sequência de páginas por sessão nem fluxo ótimo $R$ instrumentado por tarefa.

### 5. Ressalvas Metodológicas — Correspondência com Heurísticas de Nielsen e Triagem Lexical

* **Dado empírico direto vs. enquadramento heurístico:** As métricas de navegação e funil (GA4), as notas e relatos espontâneos (`hotjar.respostas_v3`, `n = 800`) e as capturas de tela (`hotjar_capturas/capturas/`) constituem evidências empíricas diretas. Já a vinculação desses achados às 10 heurísticas de Nielsen representa uma **classificação analítico-interpretativa** realizada na etapa de análise (triangulação), uma vez que nem o Hotjar nem o GA4 registram violações heurísticas de forma nativa.
* **Triagem lexical nos relatos do Hotjar (`q2_comentario`):** Os percentuais de menção a *"erro/falha"* e *"desorientação"* nos `352` relatos textuais foram obtidos por **busca automatizada via expressões regulares (regex) e palavras-chave** no PostgreSQL (`hotjar.vw_nkoom_secao_dispositivo`). Como formulações coloquiais ou indiretas podem escapar ao filtro lexical, recomenda-se explicitar esse procedimento na seção de Metodologia e, para a versão final da tabela na dissertação, validar ou refinar as categorias por **codificação manual/temática**.
* **Recortes temporais distintos do GA4:** Nas análises comparativas, observar o recorte utilizado em cada tabela — a série histórica consolidada por dispositivo abrange `01/06/2023` a `02/12/2026` (`4.048.282` sessões), o recorte alinhado à janela inicial do Hotjar abrange `01/02/2024` a `28/02/2026` (`2.389.670` sessões), e as Explorações de Funil e Caminho refletem a janela máxima de retenção de eventos de 2 meses (`05/10/2026` a `05/12/2026`).
