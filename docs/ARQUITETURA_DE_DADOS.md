# Arquitetura de Dados — APIs públicas → SQLite → Painel → Efeito e Previsão

```mermaid
flowchart TD
    subgraph Fontes["Fontes públicas"]
        A1["InfoDengue (Fiocruz)\ncasos semanais + nível de alerta"]
        A2["Open-Meteo / ERA5\nclima diário"]
        A3["NOAA\níndice ONI (ENSO)"]
        A4["IBGE SIDRA\npopulação"]
        A5["SINAN/DATASUS\nsorotipo por UF × mês (v7)"]
    end

    subgraph Bronze["Bronze — ingestão (src/processamento)"]
        R1["atualizacao_incremental.py\nupsert idempotente + retomada"]
        DB[("dengue_analytics.db\nSQLite, índice UNIQUE por município×ano×mês")]
    end

    subgraph Silver["Silver — painel (src/ml_pipeline/data_ingestion.py)"]
        P1["build_base_panel()\n1.190 municípios × meses, validado"]
    end

    subgraph Gold["Gold — análises"]
        E1["DLNM (src/analise_efeito)\nefeito do clima com defasagem"]
        F1["build_ml_features()\nlags ≥ h, suscetibilidade, clima parcimonioso"]
        F1 --> X1["XGBoost Poisson (offset pop)\nexperimento v5 + alerta de risco"]
    end

    subgraph Servico["Serviço (src/prediction_service + app/)"]
        X1 --> PR["Preditor v5.1\nrisco, ranking, cenários"]
        PR --> API["FastAPI + aplicação web"]
        PR --> SITE["site estático (GitHub Pages)"]
        PR --> MON["monitoramento mensal\nprevisto × real; sombra v6/v7"]
    end

    A1 & A2 & A3 & A4 & A5 --> R1 --> DB --> P1
    P1 --> E1
    P1 --> F1
```

## 1. Bronze — ingestão

- `src/processamento/ingestor_api_sul.py`: funções de coleta (InfoDengue agrega semanas em meses, inclusive
  o pior `nivel` de alerta do mês; Open-Meteo agrega dias em médias/somas mensais; NOAA converte o ONI
  trimestral em mensal).
- `src/processamento/atualizacao_incremental.py` (`python main.py atualizar-dados`):
  - **upsert** por (município, ano, mês) com índice UNIQUE — rodar de novo não duplica;
  - **histórico imutável**: meses < 2026 já existentes só recebem as colunas `NIVEL_*`; casos e clima usados
    nos experimentos publicados não são sobrescritos;
  - só meses **fechados**; coluna `INGERIDO_EM` registra a data da ingestão (usada para definir os meses
    "consolidados" do holdout 2026);
  - progresso por cidade em `ingestao_progresso` — uma rodada interrompida retoma de onde parou.
- População: `src/processamento/ingestor_ibge_populacao.py` (SIDRA), interpolada nos anos sem estimativa.
- **Backfill da v7** (`atualizar-dados --alvo backfill`): casos 2010–2014, clima desde jul/2009 e população;
  só insere meses inexistentes.
- **Cópias semanais** do InfoDengue em `ingestao_infodengue_snapshot` (últimas 12 semanas como estavam na data
  da coleta), para avaliar correção de atraso no futuro.
- **Sorotipo** (`src/processamento/ingestor_sinan_sorotipo.py`, `python main.py sorotipo`): microdados .dbc do
  SINAN, com cache fora do OneDrive; tabela `ingestao_sorotipo`.
- A lista de municípios e seus centróides vêm de `data/geodados/cache_municipios_sul.gpkg` (fora do git).

## 2. Silver — painel

`build_base_panel()` junta saúde, clima, ENSO e população, remove as colunas `CASOS_EST_*`
(estimativas de nowcasting, idênticas ao alvo = vazamento), limita umidade a 100%, padroniza nomes e
códigos (6 dígitos). `validate_panel()` checa duplicatas, cobertura, faixas físicas e vazamento.

## 3. Gold — duas análises separadas

- **Efeito (inferência):** `src/analise_efeito/dlnm.py` — Poisson condicional com efeitos fixos
  cidade×mês-calendário e UF×ano, cross-basis de temperatura e chuva (lags 0–3 meses).
- **Previsão (produto):** `build_ml_features(panel, doenca, horizonte)` gera apenas features com informação
  até t−h; `get_feature_columns(..., clima, suscetibilidade)` seleciona os grupos do protocolo v5.
  O alerta de risco é calibrado e servido em `/api/predict`.
- **Comparação exploratória** (`src/ml_pipeline/comparacao_algoritmos.py`): outros algoritmos no mesmo
  problema, sem efeito sobre a produção (desvio de 2026-11-22 do `PROTOCOLO_V5.md`).

## 4. Serviço

- `src/prediction_service/`: preditor (h ≤ 3 modelo; h > 3 só faixa histórica), cenários de 5 anos,
  monitoramento (só a primeira emissão conta), rotina mensal (`atualizar-mensal`), artefatos com SHA-256
  (`empacotar`) e site estático.
- `app/server.py`: FastAPI com a aplicação web e a API; `Dockerfile` e `deploy/hf_space/` baixam os
  artefatos da Release.

---

## 5. Evolução histórica

- **v1 (CSVs):** SINAN e INMET em arquivos largos, 48 CSVs por faixa de latitude. Abandonada por falhas de
  medição do INMET (-9999) e manutenção manual.
- **v2–v3 (APIs + SQLite):** robô de ingestão e banco local; modelos por faixa de latitude e projeções SSP.
- **v4 (experimento final):** XGBoost Poisson, expanding window, teste único em 2025
  (`docs/resultados_experimento/`). Mostrou que o clima com 26 variáveis + ENSO piorava a dengue e que o
  modelo de contagem perdia para a persistência em 2025.
- **v5 / v5.1 (produção):** poda das projeções SSP e do legado, ingestão idempotente, DLNM para o efeito do
  clima, clima parcimonioso, suscetibilidade e produto de alerta de risco com holdout prospectivo 2026
  (`docs/PROTOCOLO_V5.md`). A v5.1 é o mesmo modelo treinado com todos os meses consolidados.
- **v6 (modo sombra):** persistência + mudança, vizinhos e imunidade de 4–5 anos (`docs/PROTOCOLO_V6.md`).
- **v7 (pré-registrada):** histórico desde 2010, Rt e modelo do total por UF (`docs/PROTOCOLO_V7.md`).
