# Graph Report - Projeto_Clima_X_Dengue  (2026-12-11)

## Corpus Check
- 75 files · ~69,511 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 978 nodes · 2203 edges · 56 communities (43 shown, 5 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 74 edges (avg confidence: 0.89)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `4ebbb1b2`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- server.py
- build_base_panel
- charts.js
- get_feature_columns
- avaliar
- dlnm.py
- atualizacao_incremental.py
- 🦟 Prodigia
- analise_experimento.py
- app.js
- FonteDados
- .prever
- config.py
- ingestor_sinan_sorotipo.py
- Cenarios
- evaluate_baselines
- Preditor
- main.py
- experimento_v7.py
- CurvaClima
- build_ml_features
- TestAplicacaoV51
- run
- fit_predict_fold
- README.md
- exportar
- CLAUDE.md — Projeto Clima × Arboviroses (Região Sul)
- Arquitetura de Dados — APIs públicas → SQLite → Painel → Efeito e Previsão
- TestSemVazamento
- mini_panel
- test_experimento.py
- painel_grade
- pre-commit
- analise_efeito/__init__.py
- hf_space/README.md
- comparacao_algoritmos.py
- Protocolo v7 — Pré-registro
- Protocolo v6 — Pré-registro
- test_prediction_service.py
- combinacao.py
- alerta_risco.py
- PredictRequest
- main.js
- test_experimento_v7.py
- Protocolo v5 — Pré-registro (fixado antes de ingerir dados de 2026)
- predictor.py
- api_predict
- Experimento v7 — histórico 2010+, Rt, nível regional e sorotipo (protocolo v7)

## God Nodes (most connected - your core abstractions)
1. `build_ml_features()` - 49 edges
2. `get_feature_columns()` - 48 edges
3. `Preditor` - 40 edges
4. `build_base_panel()` - 34 edges
5. `fit_predict_fold()` - 32 edges
6. `FonteDados` - 32 edges
7. `configurar_log()` - 28 edges
8. `limiares_por_cidade()` - 22 edges
9. `_expanding_window_splits()` - 22 edges
10. `main()` - 20 edges

## Surprising Connections (you probably didn't know these)
- `api_predict()` --uses--> `CidadeNaoEncontrada`  [INFERRED]
  app/server.py → src/prediction_service/predictor.py
- `api_predict()` --uses--> `ModeloIndisponivel`  [INFERRED]
  app/server.py → src/prediction_service/predictor.py
- `api_predict()` --uses--> `PredictRequest`  [INFERRED]
  app/server.py → src/prediction_service/schemas.py
- `_erro_http()` --uses--> `CidadeNaoEncontrada`  [INFERRED]
  app/server.py → src/prediction_service/predictor.py
- `_erro_http()` --uses--> `ModeloIndisponivel`  [INFERRED]
  app/server.py → src/prediction_service/predictor.py

## Import Cycles
- None detected.

## Communities (56 total, 5 thin omitted)

### Community 0 - "server.py"
Cohesion: 0.10
Nodes (35): api_cenario(), api_cidades(), api_confiabilidade(), api_doencas(), api_historico(), api_modelo_info(), api_municipios(), api_previsao() (+27 more)

### Community 1 - "build_base_panel"
Cohesion: 0.10
Nodes (35): build_base_panel(), DataFrame, Path, Módulo responsável por construir o painel base a partir do banco de dados…, Valida o painel base e retorna um dicionário-relatório de qualidade. Levanta…, Lê as tabelas desacopladas do SQLite e devolve um DataFrame unificado, pronto…, validate_panel(), compute_shap_values() (+27 more)

### Community 2 - "charts.js"
Cohesion: 0.80
Nodes (4): getPlotlyConfig(), getPlotlyLayout(), renderChartHeatmap(), renderChartSazonal()

### Community 3 - "get_feature_columns"
Cohesion: 0.09
Nodes (26): Modelos de baseline para comparação com o XGBoost (multi-doença). Todos usam a…, nome(), Experimento v5 (docs/PROTOCOLO_V5.md) — responde H2 (clima) e H3…, rodar(), get_feature_columns(), is_clima_parcimonioso(), is_imunidade_longa(), is_rt() (+18 more)

### Community 4 - "avaliar"
Cohesion: 0.23
Nodes (13): avaliar(), _ler(), DataFrame, Path, Monitoramento ao vivo (docs/PROTOCOLO_V5.md, "Produção v5.1"). 1. registrar():…, Acrescenta as previsões do lote; ignora as que já tinham sido emitidas. Retorna…, Desempenho por doença × horizonte das previsões cujo mês-alvo já foi observado…, registrar() (+5 more)

### Community 5 - "dlnm.py"
Cohesion: 0.16
Nodes (21): ajustar(), _coef_cov(), cross_basis(), plotar(), preparar(), DataFrame, ndarray, Path (+13 more)

### Community 6 - "atualizacao_incremental.py"
Cohesion: 0.06
Nodes (63): Connection, date, atualizar(), atualizar_enso(), cidades_do_banco(), coletar_clima(), coletar_clima_historico(), coletar_saude() (+55 more)

### Community 7 - "🦟 Prodigia"
Cohesion: 0.10
Nodes (20): A aplicação: Prodigia, [▶ Abrir o Prodigia](https://ruigabriel1.github.io/Projeto_Clima_X_Dengue/), Alerta de risco de dengue e chikungunya para os 1.190 municípios do Sul do Brasil, Arquitetura, Cinco algoritmos no mesmo problema, Como a IA foi usada, e onde ela foi barrada, Depois de 2026: o diagnóstico, a v6 e a v7, El Niño e La Niña: fora da versão atual, exploratório para as próximas (+12 more)

### Community 8 - "analise_experimento.py"
Cohesion: 0.21
Nodes (19): decidir_config(), diagnostico_grupos_clima(), _fmt(), plot_skill(), DataFrame, Path, Fase 2 — Análise e decisão (docs/PLANO_EXPERIMENTO_FINAL.md). Lê…, Treina o modelo COM clima em 2015–2024 e devolve o ranking SHAP (média |SHAP|). (+11 more)

### Community 9 - "app.js"
Cohesion: 0.11
Nodes (46): alerta(), api(), apiEstatica(), aplicarTema(), ativarAba(), atualizarLoader(), autocompletar(), cacheDados (+38 more)

### Community 10 - "FonteDados"
Cohesion: 0.12
Nodes (8): Path, FonteDados, DataFrame, Linhas de features do mês-alvo (último observado + h) de todas as cidades. Com…, Nível de alerta oficial do InfoDengue (1–4) no mês informado, se disponível., Painel + h meses futuros por cidade (após o último mês com alvo observado)., TestExperimentoV6, TestAPI

### Community 11 - ".prever"
Cohesion: 0.19
Nodes (13): nivel_por_probabilidade(), aplicar_intervalo(), _fmt_mes(), margem_modelo(), ModeloIndisponivel, DataFrame, ndarray, RuntimeError (+5 more)

### Community 12 - "config.py"
Cohesion: 0.17
Nodes (14): Caminhos e constantes do projeto. Nenhum efeito colateral além de criar os…, calibrar_intervalo(), estatisticas_cidades(), main(), DataFrame, ndarray, Path, Fase 4.1 — Modelo final para produção (docs/PLANO_EXPERIMENTO_FINAL.md).… (+6 more)

### Community 14 - "ingestor_sinan_sorotipo.py"
Cohesion: 0.17
Nodes (21): agregar(), baixar(), contar(), dir_cache(), executar(), ler_campos_dbf(), main(), processar_ano() (+13 more)

### Community 16 - "Cenarios"
Cohesion: 0.32
Nodes (6): LookupError, Cenarios, DataFrame, Fator (e envelope) por mês-calendário. Na região: média dos fatores das cidades…, Faixa (× fator climático) para os `meses` seguintes ao último mês consolidado., P10/P50/P90 dos casos por mês-calendário (índice 1–12). code='sul' soma a…

### Community 17 - "evaluate_baselines"
Cohesion: 0.12
Nodes (16): evaluate_baselines(), GLMBinomialNegativa, _lag_col_name(), NaiveSazonalBaseline, PersistenciaBaseline, DataFrame, ndarray, Prediz casos a partir do GLM ajustado. (+8 more)

### Community 18 - "Preditor"
Cohesion: 0.23
Nodes (3): Preditor, Path, TestPreditor

### Community 19 - "main.py"
Cohesion: 0.06
Nodes (58): command_analise(), command_atualizar_dados(), command_atualizar_mensal(), command_dlnm(), command_empacotar(), command_experimento(), command_experimento_v5(), command_experimento_v6() (+50 more)

### Community 20 - "experimento_v7.py"
Cohesion: 0.06
Nodes (72): bootstrap_delta_mae(), ΔMAE = MAE(a) − MAE(b) com IC 95% por bootstrap de CIDADES (preserva a…, metricas(), base_v51(), decidir(), efeito(), features_variantes(), preparar() (+64 more)

### Community 21 - "CurvaClima"
Cohesion: 0.20
Nodes (6): CurvaClima, ndarray, Longo prazo (até 5 anos) — CENÁRIO, não previsão (docs/PROTOCOLO_V5.md,…, Curva exposição-resposta do DLNM reduzida à parte quente e monotônica., (fator, lo, hi) do risco para t_normal + delta em relação a t_normal., Fonte de dados do serviço de previsão. A fonte de verdade é o SQLite…

### Community 22 - "build_ml_features"
Cohesion: 0.05
Nodes (32): _anomalia_expanding(), build_ml_features(), grupos_de_features(), _incidencia_vizinhos(), DataFrame, Series, Constrói as features a partir do painel base. Args: panel: saída de…, Grupos do protocolo v5: casos (sempre), clima_parcimonioso e suscetibilidade. (+24 more)

### Community 23 - "TestAplicacaoV51"
Cohesion: 0.18
Nodes (3): Produção v5.1: previsão por mês, ranking, cenário, monitoramento e endpoints., Doença fora da lista não monta caminho de arquivo; output/ não é servido; token…, TestAplicacaoV51

### Community 24 - "run"
Cohesion: 0.22
Nodes (13): decidir(), efeitos(), preparar(), DataFrame, Path, ΔMAE de cada grupo, com o outro grupo fixo no nível de menor MAE (regra do…, Grupo entra se reduzir o erro (IC 95% < 0) em ≥ 2 dos 3 horizontes., relatorio() (+5 more)

### Community 25 - "fit_predict_fold"
Cohesion: 0.16
Nodes (22): alvo_treino(), _build_base_margin(), clip_outliers_per_city(), fit_predict_fold(), limiares_por_cidade(), margem_persistencia(), _persist_col(), DataFrame (+14 more)

### Community 26 - "README.md"
Cohesion: 0.20
Nodes (5): Chikungunya, Dengue, Efeitos (ΔMAE com − sem, IC 95% bootstrap por município), Efeitos (ΔMAE com − sem, IC 95% bootstrap por município), Experimento v6 — formulação, vizinhos e imunidade longa (protocolo v6)

### Community 27 - "exportar"
Cohesion: 0.23
Nodes (14): CidadeNaoEncontrada, _cenario(), _dump(), exportar(), _gravar(), _pagina(), _proximos_meses(), Path (+6 more)

### Community 28 - "CLAUDE.md — Projeto Clima × Arboviroses (Região Sul)"
Cohesion: 0.29
Nodes (6): Arquitetura, CLAUDE.md — Projeto Clima × Arboviroses (Região Sul), Comandos, Convenções, Grafo do código (graphify): consulte antes de abrir arquivos, Regras metodológicas (não violar)

### Community 29 - "Arquitetura de Dados — APIs públicas → SQLite → Painel → Efeito e Previsão"
Cohesion: 0.29
Nodes (6): 1. Bronze — ingestão, 2. Silver — painel, 3. Gold — duas análises separadas, 4. Serviço, 5. Evolução histórica, Arquitetura de Dados — APIs públicas → SQLite → Painel → Efeito e Previsão

### Community 31 - "mini_panel"
Cohesion: 0.40
Nodes (4): mini_panel(), fixture, Fixtures compartilhados: painel sintético (não depende do banco)., Cria um painel sintético com 2 cidades × 72 meses (6 anos) e 3 doenças.

### Community 32 - "test_experimento.py"
Cohesion: 0.10
Nodes (29): git_commit(), _linha(), metricas_de_oof(), DataFrame, Path, Fase 1 — Experimento controlado (docs/PLANO_EXPERIMENTO_FINAL.md). Fatores:…, Métricas agregadas (todas as linhas do OOF) para cada modelo e baseline., Executa o experimento completo e grava os resultados. Retorna o DataFrame de… (+21 more)

### Community 33 - "painel_grade"
Cohesion: 0.67
Nodes (3): painel_grade(), fixture, 12 cidades numa grade de coordenadas × 4 anos (para os vizinhos do protocolo…

### Community 40 - "comparacao_algoritmos.py"
Cohesion: 0.14
Nodes (19): kmeans_sazonal(), main(), picos_populacao(), _pre(), prever_sklearn(), DataFrame, ndarray, Path (+11 more)

### Community 41 - "Protocolo v7 — Pré-registro"
Cohesion: 0.20
Nodes (10): Base e candidatas (fixas), Dados, Desvios, Exploratório (não entra na decisão), Hipóteses, O que já se sabia (e motivou a v7), Protocolo v7 — Pré-registro, Regra de decisão (sequencial, fixa, por doença) (+2 more)

### Community 43 - "Protocolo v6 — Pré-registro"
Cohesion: 0.22
Nodes (9): Desvios, Exploratório (não entra na decisão), Hipóteses, Motivação (o que a v5 errou), Mudanças candidatas (fixas), Protocolo v6 — Pré-registro, Regra de decisão (sequencial, fixa), Teste: modo sombra prospectivo (uso único) (+1 more)

### Community 44 - "test_prediction_service.py"
Cohesion: 0.08
Nodes (30): avaliar(), HoldoutJaUsado, markdown(), meses_consolidados(), _metricas(), DataFrame, Path, RuntimeError (+22 more)

### Community 47 - "combinacao.py"
Cohesion: 0.19
Nodes (15): aplicar(), combinar(), escolher_peso(), pesos_cross_fit(), DataFrame, ndarray, Path, Combinação modelo + persistência (docs/PROTOCOLO_V5.md, desvio de 2026-11-04,… (+7 more)

### Community 48 - "alerta_risco.py"
Cohesion: 0.27
Nodes (13): benchmark_infodengue(), desempenho(), niveis_infodengue(), previsoes_teste_2026(), DataFrame, Path, Produto v5: alerta de risco (docs/PROTOCOLO_V5.md). 1. benchmark_infodengue():…, Curva de confiabilidade (10 faixas) da probabilidade do modelo escolhido, OOF… (+5 more)

### Community 50 - "PredictRequest"
Cohesion: 0.28
Nodes (5): field_validator, PredictRequest, parametrize, TestNiveis, TestSchemas

### Community 52 - "test_experimento_v7.py"
Cohesion: 0.15
Nodes (7): painel_v7(), fixture, Protocolo v7: features de Rt, nível regional (GLM + reconciliação), sorotipo,…, 9 cidades (3 por UF) × 2010–2020, sazonal, com Rt; chikungunya só a partir de…, sorotipo_sint(), TestExperimentoV7, TestNivelRegional

### Community 54 - "Protocolo v5 — Pré-registro (fixado antes de ingerir dados de 2026)"
Cohesion: 0.25
Nodes (8): Análise de efeito (DLNM) — responde H1, Desvios, Experimento preditivo — responde H2 e H3, Hipóteses, Holdout prospectivo, Produção v5.1 (registrado em 2026-11-06, depois do teste de 2026 e antes do retreino), Protocolo v5 — Pré-registro (fixado antes de ingerir dados de 2026), Regra de decisão (fixa)

### Community 56 - "predictor.py"
Cohesion: 0.27
Nodes (11): BaseModel, Preditor de produção v5 — ALERTA DE RISCO (docs/PROTOCOLO_V5.md). Produto…, CenarioResponse, FaixaMes, PontoCenario, PredictResponse, PrevisaoMesResponse, RankingItem (+3 more)

### Community 59 - "api_predict"
Cohesion: 0.40
Nodes (5): api_predict(), api_recarregar(), Previsão de casos para um município, doença e horizonte (1–3 meses). Rota…, Relê o banco depois de uma ingestão (protegido pela variável de ambiente…, post

### Community 61 - "Experimento v7 — histórico 2010+, Rt, nível regional e sorotipo (protocolo v7)"
Cohesion: 0.33
Nodes (5): Chikungunya, Dengue, Efeitos (com − sem; IC 95% bootstrap por município), Efeitos (com − sem; IC 95% bootstrap por município), Experimento v7 — histórico 2010+, Rt, nível regional e sorotipo (protocolo v7)

## Knowledge Gaps
- **69 isolated node(s):** `MESES_LONGO`, `ICONE`, `NIVEIS`, `ORDEM_NIVEL`, `COR` (+64 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 366 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `build_ml_features()` connect `build_ml_features` to `test_experimento.py`, `build_base_panel`, `get_feature_columns`, `analise_experimento.py`, `comparacao_algoritmos.py`, `FonteDados`, `test_prediction_service.py`, `alerta_risco.py`, `evaluate_baselines`, `experimento_v7.py`, `CurvaClima`, `test_experimento_v7.py`, `run`, `TestSemVazamento`?**
  _High betweenness centrality (0.066) - this node is a cross-community bridge._
- **Why does `Preditor` connect `Preditor` to `server.py`, `test_experimento.py`, `avaliar`, `FonteDados`, `.prever`, `test_prediction_service.py`, `Cenarios`, `test_experimento_v7.py`, `TestAplicacaoV51`, `predictor.py`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._
- **Why does `build_base_panel()` connect `build_base_panel` to `test_experimento.py`, `get_feature_columns`, `dlnm.py`, `analise_experimento.py`, `comparacao_algoritmos.py`, `FonteDados`, `config.py`, `test_prediction_service.py`, `main.py`, `experimento_v7.py`, `CurvaClima`, `run`?**
  _High betweenness centrality (0.046) - this node is a cross-community bridge._
- **Are the 10 inferred relationships involving `Preditor` (e.g. with `Cenarios` and `FonteDados`) actually correct?**
  _`Preditor` has 10 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MESES_LONGO`, `ICONE`, `NIVEIS` to the rest of the system?**
  _69 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `server.py` be split into smaller, more focused modules?**
  _Cohesion score 0.0960960960960961 - nodes in this community are weakly interconnected._
- **Should `build_base_panel` be split into smaller, more focused modules?**
  _Cohesion score 0.09716599190283401 - nodes in this community are weakly interconnected._