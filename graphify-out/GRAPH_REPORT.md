# Graph Report - Projeto_Clima_X_Dengue  (2026-11-30)

## Corpus Check
- 71 files · ~66,738 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 999 nodes · 2225 edges · 58 communities (46 shown, 7 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 74 edges (avg confidence: 0.89)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `261203ff`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- server.py
- run_interpretability
- charts.js
- get_feature_columns
- avaliar
- dlnm.py
- atualizacao_incremental.py
- 🦟 Prodigia
- Plano de Experimento Final — Clima × Arboviroses
- app.js
- Preditor
- .prever
- Plano v5 — Limpeza e Resultado Publicável
- ingestor_sinan_sorotipo.py
- Cenarios
- GLMBinomialNegativa
- baselines.py
- main.py
- experimento_v7.py
- _expanding_window_splits
- build_ml_features
- TestAplicacaoV51
- CurvaClima
- test_experimento.py
- README.md
- exportar
- CLAUDE.md — Projeto Clima × Arboviroses (Região Sul)
- Arquitetura de Dados — APIs públicas → SQLite → Painel → Efeito e Previsão
- ml_orchestrator.py
- mini_panel
- predictor.py
- .features_previsao
- pre-commit
- analise_efeito/__init__.py
- CidadeNaoEncontrada
- hf_space/README.md
- TestFeatureEngineering
- .test_pipeline_end_to_end
- data_fetcher.py
- Protocolo v7 — Pré-registro
- Protocolo v6 — Pré-registro
- artefatos.py
- grupos_de_features
- experimento_v5.py
- alerta_risco.py
- test_prediction_service.py
- main.js
- test_experimento_v7.py
- TestSemVazamento
- Protocolo v5 — Pré-registro (fixado antes de ingerir dados de 2026)
- TestRt
- build_base_panel
- painel_grade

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
- `api_predict()` --uses--> `ModeloIndisponivel`  [INFERRED]
  app/server.py → src/prediction_service/predictor.py
- `api_predict()` --uses--> `PredictRequest`  [INFERRED]
  app/server.py → src/prediction_service/schemas.py
- `_erro_http()` --uses--> `CidadeNaoEncontrada`  [INFERRED]
  app/server.py → src/prediction_service/predictor.py
- `_erro_http()` --uses--> `ModeloIndisponivel`  [INFERRED]
  app/server.py → src/prediction_service/predictor.py
- `api_ranking()` --uses--> `RankingItem`  [INFERRED]
  app/server.py → src/prediction_service/schemas.py

## Import Cycles
- None detected.

## Communities (58 total, 7 thin omitted)

### Community 0 - "server.py"
Cohesion: 0.10
Nodes (35): api_cenario(), api_cidades(), api_confiabilidade(), api_doencas(), api_historico(), api_modelo_info(), api_municipios(), api_previsao() (+27 more)

### Community 1 - "run_interpretability"
Cohesion: 0.25
Nodes (17): compute_shap_values(), plot_partial_dependence(), plot_shap_importance(), plot_top_pdps(), DataFrame, ndarray, Path, Módulo de interpretabilidade do modelo XGBoost (v4 multi-doença). Fornece: -… (+9 more)

### Community 2 - "charts.js"
Cohesion: 0.80
Nodes (4): getPlotlyConfig(), getPlotlyLayout(), renderChartHeatmap(), renderChartSazonal()

### Community 3 - "get_feature_columns"
Cohesion: 0.17
Nodes (15): get_feature_columns(), is_clima_parcimonioso(), is_imunidade_longa(), is_rt(), is_rt_bruto(), is_suscetibilidade(), is_vizinhos(), _prefixo_doenca() (+7 more)

### Community 4 - "avaliar"
Cohesion: 0.25
Nodes (12): avaliar(), _ler(), DataFrame, Path, Monitoramento ao vivo (docs/PROTOCOLO_V5.md, "Produção v5.1"). 1. registrar():…, Acrescenta as previsões do lote; ignora as que já tinham sido emitidas. Retorna…, Desempenho por doença × horizonte das previsões cujo mês-alvo já foi observado…, registrar() (+4 more)

### Community 5 - "dlnm.py"
Cohesion: 0.16
Nodes (21): ajustar(), _coef_cov(), cross_basis(), plotar(), preparar(), DataFrame, ndarray, Path (+13 more)

### Community 6 - "atualizacao_incremental.py"
Cohesion: 0.06
Nodes (64): Connection, date, atualizar(), atualizar_enso(), cidades_do_banco(), coletar_clima(), coletar_clima_historico(), coletar_saude() (+56 more)

### Community 7 - "🦟 Prodigia"
Cohesion: 0.10
Nodes (20): A aplicação: Prodigia, [▶ Abrir o Prodigia](https://ruigabriel1.github.io/Projeto_Clima_X_Dengue/), Alerta de risco de dengue e chikungunya para os 1.190 municípios do Sul do Brasil, Arquitetura, Cinco algoritmos no mesmo problema, Como a IA foi usada, e onde ela foi barrada, Depois de 2026: o diagnóstico, a v6 e a v7, El Niño e La Niña: fora da versão atual, exploratório para as próximas (+12 more)

### Community 8 - "Plano de Experimento Final — Clima × Arboviroses"
Cohesion: 0.10
Nodes (19): 1.1 Variáveis do experimento, 1.2 O que muda em cada horizonte, 1.3 Métricas (fixadas agora, antes de rodar), 1.4 Validação, 1.5 Implementação, 4.1 Retreinar no painel completo (2015–2025), 4.2 Empacotar, 4.3 API de previsão (+11 more)

### Community 9 - "app.js"
Cohesion: 0.11
Nodes (46): alerta(), api(), apiEstatica(), aplicarTema(), ativarAba(), atualizarLoader(), autocompletar(), cacheDados (+38 more)

### Community 10 - "Preditor"
Cohesion: 0.13
Nodes (8): FonteDados, Nível de alerta oficial do InfoDengue (1–4) no mês informado, se disponível., Preditor, Path, TestExperimentoV6, TestExperimentoV7, TestAPI, TestPreditor

### Community 11 - ".prever"
Cohesion: 0.22
Nodes (11): nivel_por_probabilidade(), _fmt_mes(), margem_modelo(), ModeloIndisponivel, DataFrame, ndarray, RuntimeError, "Quantos casos em <mês>?". Até 3 meses após o último mês consolidado: previsão… (+3 more)

### Community 12 - "Plano v5 — Limpeza e Resultado Publicável"
Cohesion: 0.15
Nodes (12): Plano v5 — Limpeza e Resultado Publicável, Step 0 — Pré-registro do protocolo v5, Step 10 — Revisão final, Step 1 — Podar o Modelo B, as projeções SSP e o que o dashboard mostra delas, Step 2 — Remover o código legado e consolidar a estrutura, Step 3 — Ingestão idempotente de 2026, Step 4 — Ajustes de modelagem v5 (features e alvo), Step 5 — Experimento v5 (desenvolvimento 2018–2024) (+4 more)

### Community 14 - "ingestor_sinan_sorotipo.py"
Cohesion: 0.17
Nodes (21): agregar(), baixar(), contar(), dir_cache(), executar(), ler_campos_dbf(), main(), processar_ano() (+13 more)

### Community 16 - "Cenarios"
Cohesion: 0.25
Nodes (7): LookupError, Cenarios, DataFrame, Path, Fator (e envelope) por mês-calendário. Na região: média dos fatores das cidades…, Faixa (× fator climático) para os `meses` seguintes ao último mês consolidado., P10/P50/P90 dos casos por mês-calendário (índice 1–12). code='sul' soma a…

### Community 17 - "GLMBinomialNegativa"
Cohesion: 0.22
Nodes (7): GLMBinomialNegativa, DataFrame, ndarray, Prediz casos a partir do GLM ajustado., GLM Binomial Negativa com offset log(população). Usa variáveis climáticas +…, Seleciona features do Modelo B (sem lags de dengue)., Ajusta o GLM NB com offset log(pop).

### Community 18 - "baselines.py"
Cohesion: 0.19
Nodes (12): evaluate_baselines(), _lag_col_name(), NaiveSazonalBaseline, PersistenciaBaseline, Modelos de baseline para comparação com o XGBoost (multi-doença). Todos usam a…, Avalia persistência, naive sazonal e GLM NB com Expanding Window. Retorna lista…, Constrói o nome da coluna de lag para a doença-alvo., Prever = último valor conhecido no momento da previsão (<doença>_lag<h>). No… (+4 more)

### Community 19 - "main.py"
Cohesion: 0.06
Nodes (58): command_analise(), command_atualizar_dados(), command_atualizar_mensal(), command_dlnm(), command_empacotar(), command_experimento(), command_experimento_v5(), command_experimento_v6() (+50 more)

### Community 20 - "experimento_v7.py"
Cohesion: 0.06
Nodes (70): base_v51(), decidir(), efeito(), features_variantes(), preparar(), protocolo_registrado(), ProtocoloNaoRegistrado, DataFrame (+62 more)

### Community 21 - "_expanding_window_splits"
Cohesion: 0.21
Nodes (9): clip_outliers_per_city(), _expanding_window_splits(), Series, Clipping P<percentile> **por cidade** usando o próprio df como referência.…, Gera splits Expanding Window (Walk Forward): Treina em anos < t, testa no ano…, Testes unitários para o pipeline ML v4 (multi-doença). Testa a feature…, Garante que clipping é por cidade e não global., Verifica que EW gera splits corretos. (+1 more)

### Community 22 - "build_ml_features"
Cohesion: 0.20
Nodes (6): build_ml_features(), Constrói as features a partir do painel base. Args: panel: saída de…, parametrize, TestFeaturesV5, TestFeaturesV6, Verifica que os lags de chikungunya são criados quando solicitado.

### Community 23 - "TestAplicacaoV51"
Cohesion: 0.18
Nodes (3): Produção v5.1: previsão por mês, ranking, cenário, monitoramento e endpoints., Doença fora da lista não monta caminho de arquivo; output/ não é servido; token…, TestAplicacaoV51

### Community 24 - "CurvaClima"
Cohesion: 0.24
Nodes (5): CurvaClima, ndarray, Longo prazo (até 5 anos) — CENÁRIO, não previsão (docs/PROTOCOLO_V5.md,…, Curva exposição-resposta do DLNM reduzida à parte quente e monotônica., (fator, lo, hi) do risco para t_normal + delta em relação a t_normal.

### Community 25 - "test_experimento.py"
Cohesion: 0.18
Nodes (20): alvo_treino(), _build_base_margin(), fit_predict_fold(), limiares_por_cidade(), margem_persistencia(), _persist_col(), DataFrame, ndarray (+12 more)

### Community 26 - "README.md"
Cohesion: 0.20
Nodes (5): Chikungunya, Dengue, Efeitos (ΔMAE com − sem, IC 95% bootstrap por município), Efeitos (ΔMAE com − sem, IC 95% bootstrap por município), Experimento v6 — formulação, vizinhos e imunidade longa (protocolo v6)

### Community 27 - "exportar"
Cohesion: 0.24
Nodes (13): _cenario(), _dump(), exportar(), _gravar(), _pagina(), _proximos_meses(), Path, Versão estática da aplicação (GitHub Pages): as mesmas 5 abas, com as respostas… (+5 more)

### Community 28 - "CLAUDE.md — Projeto Clima × Arboviroses (Região Sul)"
Cohesion: 0.29
Nodes (6): Arquitetura, CLAUDE.md — Projeto Clima × Arboviroses (Região Sul), Comandos, Convenções, Grafo do código (graphify): consulte antes de abrir arquivos, Regras metodológicas (não violar)

### Community 29 - "Arquitetura de Dados — APIs públicas → SQLite → Painel → Efeito e Previsão"
Cohesion: 0.29
Nodes (6): 1. Bronze — ingestão, 2. Silver — painel, 3. Gold — duas análises separadas, 4. Serviço, 5. Evolução histórica, Arquitetura de Dados — APIs públicas → SQLite → Painel → Efeito e Previsão

### Community 30 - "ml_orchestrator.py"
Cohesion: 0.32
Nodes (7): DataFrame, Path, Orquestrador MLOps principal v4 (multi-doença). Acopla ingestão, validação,…, Executa o pipeline completo de ML (hiperparâmetros fixos, sem tunagem). Args:…, Executa o pipeline para uma doença específica., run_pipeline(), _run_single_disease()

### Community 31 - "mini_panel"
Cohesion: 0.40
Nodes (4): mini_panel(), fixture, Fixtures compartilhados: painel sintético (não depende do banco)., Cria um painel sintético com 2 cidades × 72 meses (6 anos) e 3 doenças.

### Community 32 - "predictor.py"
Cohesion: 0.27
Nodes (11): BaseModel, Preditor de produção v5 — ALERTA DE RISCO (docs/PROTOCOLO_V5.md). Produto…, CenarioResponse, FaixaMes, PontoCenario, PredictResponse, PrevisaoMesResponse, RankingItem (+3 more)

### Community 33 - ".features_previsao"
Cohesion: 0.33
Nodes (3): DataFrame, Linhas de features do mês-alvo (último observado + h) de todas as cidades. Com…, Painel + h meses futuros por cidade (após o último mês com alvo observado).

### Community 36 - "CidadeNaoEncontrada"
Cohesion: 0.33
Nodes (6): api_predict(), api_recarregar(), Previsão de casos para um município, doença e horizonte (1–3 meses). Rota…, Relê o banco depois de uma ingestão (protegido pela variável de ambiente…, post, CidadeNaoEncontrada

### Community 38 - "TestFeatureEngineering"
Cohesion: 0.15
Nodes (7): Garante que colunas proibidas não aparecem nas features., Verifica que dengue_lag1 corresponde ao valor do mês anterior., O rolling de memória epidêmica NÃO deve incluir o mês corrente., Verifica que o output tem features e menos linhas que o input (warm-up)., Verifica que get_feature_columns exclui colunas de identificação., No modo forecast, nenhuma variável do mês-alvo pode ser feature., TestFeatureEngineering

### Community 39 - ".test_pipeline_end_to_end"
Cohesion: 0.25
Nodes (5): parametrize, Testa o fluxo completo: features → treino → predição, por doença., build_ml_features roda sem erro para cada doença., Features de uma doença NÃO devem incluir a coluna-alvo de outra., TestIntegration

### Community 41 - "Protocolo v7 — Pré-registro"
Cohesion: 0.20
Nodes (10): Base e candidatas (fixas), Dados, Desvios, Exploratório (não entra na decisão), Hipóteses, O que já se sabia (e motivou a v7), Protocolo v7 — Pré-registro, Regra de decisão (sequencial, fixa, por doença) (+2 more)

### Community 43 - "Protocolo v6 — Pré-registro"
Cohesion: 0.22
Nodes (9): Desvios, Exploratório (não entra na decisão), Hipóteses, Motivação (o que a v5 errou), Mudanças candidatas (fixas), Protocolo v6 — Pré-registro, Regra de decisão (sequencial, fixa), Teste: modo sombra prospectivo (uso único) (+1 more)

### Community 44 - "artefatos.py"
Cohesion: 0.16
Nodes (16): _arquivos(), conferir_zip(), empacotar(), extrair(), garantir(), Path, Artefatos de execução (o que o git não versiona): modelos de produção, snapshot…, Garante modelos e banco locais. Retorna True se precisou baixar. (+8 more)

### Community 45 - "grupos_de_features"
Cohesion: 0.20
Nodes (10): _anomalia_expanding(), grupos_de_features(), _incidencia_vizinhos(), DataFrame, Series, Grupos do protocolo v5: casos (sempre), clima_parcimonioso e suscetibilidade., Rolling por cidade aplicado sobre a série já deslocada (nunca inclui…, Anomalia = valor - média do MESMO mês nos anos ANTERIORES da mesma cidade.… (+2 more)

### Community 47 - "experimento_v5.py"
Cohesion: 0.05
Nodes (61): Caminhos e constantes do projeto. Nenhum efeito colateral além de criar os…, aplicar(), combinar(), escolher_peso(), pesos_cross_fit(), DataFrame, ndarray, Path (+53 more)

### Community 48 - "alerta_risco.py"
Cohesion: 0.10
Nodes (31): benchmark_infodengue(), desempenho(), niveis_infodengue(), previsoes_teste_2026(), DataFrame, Path, Produto v5: alerta de risco (docs/PROTOCOLO_V5.md). 1. benchmark_infodengue():…, Curva de confiabilidade (10 faixas) da probabilidade do modelo escolhido, OOF… (+23 more)

### Community 50 - "test_prediction_service.py"
Cohesion: 0.25
Nodes (6): field_validator, PredictRequest, parametrize, Testes do serviço de previsão v5 (alerta de risco): schemas, níveis, intervalo,…, TestNiveis, TestSchemas

### Community 52 - "test_experimento_v7.py"
Cohesion: 0.20
Nodes (6): painel_v7(), fixture, Protocolo v7: features de Rt, nível regional (GLM + reconciliação), sorotipo,…, 9 cidades (3 por UF) × 2010–2020, sazonal, com Rt; chikungunya só a partir de…, sorotipo_sint(), TestNivelRegional

### Community 54 - "Protocolo v5 — Pré-registro (fixado antes de ingerir dados de 2026)"
Cohesion: 0.25
Nodes (8): Análise de efeito (DLNM) — responde H1, Desvios, Experimento preditivo — responde H2 e H3, Hipóteses, Holdout prospectivo, Produção v5.1 (registrado em 2026-11-06, depois do teste de 2026 e antes do retreino), Protocolo v5 — Pré-registro (fixado antes de ingerir dados de 2026), Regra de decisão (fixa)

### Community 56 - "build_base_panel"
Cohesion: 0.06
Nodes (61): bootstrap_delta_mae(), decidir_config(), diagnostico_grupos_clima(), _fmt(), plot_skill(), DataFrame, Path, Fase 2 — Análise e decisão (docs/PLANO_EXPERIMENTO_FINAL.md). Lê… (+53 more)

### Community 59 - "painel_grade"
Cohesion: 0.67
Nodes (3): painel_grade(), fixture, 12 cidades numa grade de coordenadas × 4 anos (para os vizinhos do protocolo…

## Knowledge Gaps
- **93 isolated node(s):** `MESES_LONGO`, `ICONE`, `NIVEIS`, `ORDEM_NIVEL`, `COR` (+88 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 387 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **7 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `build_ml_features()` connect `build_ml_features` to `.features_previsao`, `get_feature_columns`, `TestFeatureEngineering`, `.test_pipeline_end_to_end`, `data_fetcher.py`, `grupos_de_features`, `experimento_v5.py`, `alerta_risco.py`, `baselines.py`, `experimento_v7.py`, `TestSemVazamento`, `test_experimento_v7.py`, `TestRt`, `build_base_panel`, `test_experimento.py`, `_expanding_window_splits`, `ml_orchestrator.py`?**
  _High betweenness centrality (0.063) - this node is a cross-community bridge._
- **Why does `Preditor` connect `Preditor` to `server.py`, `predictor.py`, `avaliar`, `.prever`, `Cenarios`, `test_prediction_service.py`, `test_experimento_v7.py`, `TestAplicacaoV51`, `test_experimento.py`?**
  _High betweenness centrality (0.052) - this node is a cross-community bridge._
- **Why does `build_base_panel()` connect `build_base_panel` to `.features_previsao`, `dlnm.py`, `data_fetcher.py`, `experimento_v5.py`, `alerta_risco.py`, `main.py`, `experimento_v7.py`, `ml_orchestrator.py`?**
  _High betweenness centrality (0.045) - this node is a cross-community bridge._
- **Are the 10 inferred relationships involving `Preditor` (e.g. with `Cenarios` and `FonteDados`) actually correct?**
  _`Preditor` has 10 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MESES_LONGO`, `ICONE`, `NIVEIS` to the rest of the system?**
  _93 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `server.py` be split into smaller, more focused modules?**
  _Cohesion score 0.0960960960960961 - nodes in this community are weakly interconnected._
- **Should `atualizacao_incremental.py` be split into smaller, more focused modules?**
  _Cohesion score 0.06277436347673397 - nodes in this community are weakly interconnected._