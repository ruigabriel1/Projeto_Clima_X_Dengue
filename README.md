<div align="center">

# 🦟 Prodigia

### Alerta de risco de dengue e chikungunya para os 1.190 municípios do Sul do Brasil

**O calor aumenta a dengue no Sul do Brasil. Mas isso ajuda a prever o próximo surto?**

Dados públicos de **1.190 municípios** (PR, SC, RS), **2015–2026**, um protocolo pré-registrado
e o **Prodigia**, uma aplicação web + API que entrega **alerta de risco** e casos previstos por município,
de 1 a 3 meses à frente, sempre com a margem de erro e o desempenho real medido em 2026.

### [▶ Abrir o Prodigia](https://ruigabriel1.github.io/Projeto_Clima_X_Dengue/)

Funciona no navegador e no celular, sem instalar nada. Versão estática (GitHub Pages) com as previsões das
1.190 cidades calculadas a cada atualização mensal; a API completa roda com Docker (ver [Rodando](#rodando)).

![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)
![XGBoost](https://img.shields.io/badge/XGBoost-Poisson-EB5E28)
![FastAPI](https://img.shields.io/badge/FastAPI-API%20de%20previsão-009688?logo=fastapi&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-ingestão%20idempotente-003B57?logo=sqlite&logoColor=white)
[![Testes](https://github.com/ruigabriel1/Projeto_Clima_X_Dengue/actions/workflows/testes.yml/badge.svg)](https://github.com/ruigabriel1/Projeto_Clima_X_Dengue/actions/workflows/testes.yml)
![Docker](https://img.shields.io/badge/Docker-pronto-2496ED?logo=docker&logoColor=white)
![Protocolo](https://img.shields.io/badge/protocolo-pré--registrado-6f42c1)
[![Licença](https://img.shields.io/badge/licença-PolyForm%20Noncommercial-lightgrey)](LICENSE)

</div>

---

## Em números

| | |
|---|---|
| **1,89 milhão** | casos de dengue notificados no Sul em 2024, **16×** os de 2015 e **6,1%** da população |
| **906 de 1.190** | municípios passaram do limiar epidêmico (300 casos por 100 mil) em 2024 |
| **+46%** | de risco de dengue depois de um mês quente, com o efeito máximo ~3 meses depois |
| **−12% / −37% / −46%** | de erro em relação a "repetir o último mês", prevendo 1, 2 e 3 meses à frente (validação 2018–2024) |
| **3 de 3** | horizontes em que o alerta ordenou o risco melhor que o último alerta do InfoDengue no teste único de 2026, na dengue e na chikungunya (na dengue, perdeu para "repetir o último mês") |
| **31 milhões** | de pessoas na área coberta: o Prodigia dá a previsão de cada um dos 1.190 municípios, todo mês, de graça |

## Em 30 segundos

| Pergunta | Resposta | Evidência |
|---|---|---|
| **O clima afeta o risco?** | **Sim.** Um mês quente (P90, ~24,5 °C) eleva o risco de dengue em **46%** nos 3 meses seguintes | DLNM, IC 95% [1,07–1,99] |
| **O clima ajuda a prever?** | **Pouco.** Melhora a previsão de dengue em ~1% e a de chikungunya em 0% | Experimento controlado, IC por bootstrap |
| **O que ajuda de verdade?** | O histórico de casos e a **imunidade acumulada** da população (−1% a −3,5% de erro) | Mesmo experimento |
| **O alerta funciona?** | Ordena o risco melhor que **o último alerta do InfoDengue usado como previsão** (AUC 0,76–0,82 contra 0,52–0,68). O alerta oficial descreve a semana atual, não prevê; a comparação é com quem o usasse para antecipar | Validação 2018–2024 |
| **E no futuro de verdade?** | No teste único de 2026 (meses nunca vistos), ainda supera o último alerta do InfoDengue (AUC 0,62–0,80 contra 0,53–0,60), mas **perde para "repetir o último mês"** na dengue e superestimou o ano de baixa em 1,5× a 3,5× | Teste prospectivo jan–ago/2026 |
| **Onde ele perde?** | Depois de um ano epidêmico, espera outra temporada grande: errou do mesmo jeito em 2025 e 2026. Nenhum modelo acerta o **tamanho** dos surtos | Dois testes únicos fora da amostra |
| **Por quê?** | O erro está no **tamanho da temporada em cada estado**, não na escolha das cidades: com o total de cada estado correto, o mesmo modelo erraria 4,2/6,0/7,3 casos por cidade-mês e venceria a persistência (5,8/8,7/10,8) | Diagnóstico do teste de 2026 |

> **Tese:** o clima tem efeito mensurável sobre as arboviroses, mas acrescenta pouco à previsão de curto
> prazo além do histórico de casos. A previsão útil é de **risco relativo**, não de magnitude.

---

## O efeito do clima

<p align="center"><img src="docs/resultados_v5/dlnm_dengue.png" width="820" alt="Curvas de risco relativo da dengue por temperatura e precipitação"></p>

Modelo de defasagem distribuída não linear (**DLNM**) por Poisson condicional, com efeitos fixos para a
sazonalidade de cada cidade e para os choques de cada ano em cada estado. Esse controle é o que impede de
confundir "um ano quente" com "um ano de surto" por outros motivos (sorotipo novo, imunidade).

| | Temperatura (P90 vs. mediana) | Precipitação (P90 vs. mediana) |
|---|---|---|
| Dengue | **1,46** [1,07–1,99] | 1,08 [0,94–1,23] |
| Chikungunya | **1,60** [1,04–2,48] | **1,68** [1,36–2,08] |

O efeito da temperatura na dengue cresce com a defasagem e chega ao máximo em ~3 meses, o tempo do ciclo
do mosquito somado à incubação e à notificação.

## O que aprendemos sobre previsão (incluindo o que deu errado)

<p align="center"><img src="docs/resultados_experimento/skill_por_horizonte.png" width="820" alt="Ganho sobre a persistência por horizonte"></p>

- **Primeira versão:** 26 variáveis de clima + índice El Niño **pioravam** a dengue em até 8%. O El Niño é um
  único valor por mês para as 1.190 cidades e virava um "identificador do ano": o modelo decorava surtos
  passados.
- **Teste único em 2025:** a validação prometia ganho, mas o ano real desmentiu. Depois do recorde de 2024,
  o modelo previu outra temporada grande, e 2025 caiu 68% na região inteira.
- **Versão atual:** só 2 variáveis de clima escolhidas antes de ver os dados, imunidade acumulada como
  feature e foco em risco relativo. O ganho do clima ficou pequeno mas real; o do El Niño era ilusão.

## Cinco algoritmos no mesmo problema

Comparação **exploratória**, registrada no protocolo antes de rodar e sem efeito sobre o modelo de produção:
mesmos dados (2015–2024), mesmas features, mesma validação ano a ano (2018–2024) e parâmetros fixados antes,
sem busca. 2025 e 2026 não entram. Dengue, erro médio em casos por município por mês (menor é melhor) e AUC do
risco alto (maior é melhor):

| Algoritmo | Erro 1 mês | Erro 2 meses | Erro 3 meses | AUC 1 / 2 / 3 meses | Total previsto ÷ real (3 meses) |
|---|---|---|---|---|---|
| **Prodigia** (XGBoost Poisson, produção) | 23,4 | **27,7** | **29,9** | 0,82 / 0,78 / 0,76 | 0,34 |
| Árvore de decisão (CART) | **19,6** | 28,9 | 33,1 | 0,79 / 0,76 / 0,74 | 0,44 |
| Repetir o último mês | 26,6 | 44,3 | 55,0 | 0,84 / 0,78 / 0,72 | 0,98 |
| Rede neural (MLP) | 208,6 | 184,5 | 136,3 | **0,87 / 0,82 / 0,80** | 3,2 |
| Regressão linear | 924,5 | 746,0 | 591,7 | 0,77 / 0,74 / 0,70 | 15,1 |

- O Prodigia tem o menor erro a 2 e 3 meses; **a 1 mês, a árvore de decisão erra menos**.
- A rede neural **ordena** melhor quem tem mais risco, mas erra muito o **tamanho** (3 a 6 vezes o total real). A
  regressão linear, sobre o log da incidência, chega a 15–25 vezes: contagem de casos pede um modelo de contagem.
- Nada foi trocado depois de ver isso (seria ajustar ao resultado). A rede neural como ordenadora de risco fica
  como hipótese para um protocolo futuro.
- **Perfis de temporada (K-Means, descritivo):** os municípios caem em 3 perfis. Dois concentram ~84% dos casos de
  janeiro a maio, com pico em março (152 municípios) ou em abril (149, a maioria no RS); o maior (584, a maioria no
  PR) tem pico em abril e uma temporada mais espalhada (72% de janeiro a maio).

Resultados em [`docs/resultados_comparacao/`](docs/resultados_comparacao/); regras no desvio de 2026-11-22 do
[`PROTOCOLO_V5.md`](docs/PROTOCOLO_V5.md).

## Depois de 2026: o diagnóstico, a v6 e a v7

<p align="center"><img src="docs/resultados_v7/diagnostico_nivel_regional_2026.png" width="820" alt="Erro do modelo, da persistência e do modelo com o total de cada estado correto, por horizonte"></p>

O modelo divide bem o risco entre as cidades, mas chega atrasado à **virada da temporada**: nos anos de epidemia
(2019–2024) previu só 20% a 50% dos casos; em 2026, ano de queda, previu 1,5 a 3,5 vezes o real. A barra verde é
um oráculo (usa o total real de cada estado), o teto do que um modelo de nível regional poderia ganhar.

- **v6** ([protocolo](docs/PROTOCOLO_V6.md), [resultados](docs/resultados_v6/relatorio.md)): três ideias testadas pela
  regra pré-registrada. Partir da persistência e aprender só a mudança reduziu o erro da dengue em 23% a 1 mês e
  4% a 2 meses (e piorou 5% a 3 meses); vizinhos e imunidade de 4–5 anos foram rejeitados. Não corrigiu a queda
  pós-epidemia e baixou a AUC; por isso a v6 roda **em modo sombra** ao lado da v5.1 até ago/2027, sem aparecer
  na aplicação.
- **v7** ([protocolo](docs/PROTOCOLO_V7.md)), pré-registrada antes de qualquer execução: histórico desde 2010 (mais
  ciclos de subida e queda), o Rt estimado pelo InfoDengue e um modelo do **total de cada estado** redistribuído entre
  as cidades. A regra agora exige reduzir o erro **sem** piorar a ordem de risco (ΔAUC ≥ −0,01). O sorotipo
  circulante (SINAN) foi reprovado no portão de cobertura fixado antes: só 55% das janelas de 3 meses tinham
  exames suficientes. **Resultado** ([relatório](docs/resultados_v7/relatorio.md)): o **Rt entrou**, nas duas
  doenças. Na dengue, reduziu o erro em 24%, 13% e 5% a 1, 2 e 3 meses em relação ao modelo sem ele, sem piorar a
  AUC. O histórico desde 2010 não reduziu o erro com segurança, e o total de cada estado piorou o erro em 8% a 32%
  a 2–3 meses; os dois ficaram de fora. Mesmo com o Rt, no recorte de 2026 os modelos seguem perdendo para a
  persistência a 2–3 meses. A v7 emite em modo sombra desde 07/12/2026; teste em jan–ago/2027.

### El Niño e La Niña: fora da versão atual, exploratório para as próximas

**Status: exploratório.** O índice do El Niño/La Niña (ONI, da NOAA) continua sendo coletado, mas **não entra** na
previsão (v5.1, v6 e v7) nem nos cenários de 5 anos.

**Por que foi retirado:**
- É **um único número por mês para as 1.190 cidades**. Como os surtos também acontecem em anos específicos, o
  modelo usava esse valor como um "identificador do ano" e **decorava** em que anos houve epidemia, em vez de
  aprender um efeito do clima. Com ele, o erro da dengue piorava em até 8%.
- De 2015 a 2026 houve só 2 ou 3 episódios de El Niño, e cada um coincidiu com outras causas de surto (sorotipo novo,
  imunidade baixa). Com tão poucos casos, não dá para separar o efeito do El Niño do efeito desses fatores.
- No DLNM (efeito do clima), o controle por estado × ano já absorve o que muda de um ano para outro, incluindo o El
  Niño. Por isso o efeito da temperatura (+46%) não se confunde com "ano de El Niño".
- Nos cenários de 5 anos, a faixa histórica já mistura anos de El Niño, La Niña e neutros, mas não separa um do outro.

**O que precisaria para voltar:** uma hipótese nova, registrada antes de testar, usando o índice onde ele não vira
identificador de ano (por exemplo, no modelo do total de cada estado, com o histórico desde 2010), avaliada pela
mesma regra pré-registrada e num teste prospectivo próprio. Até lá, qualquer análise com El Niño ou La Niña é
rotulada como exploratória.

## A aplicação: Prodigia

O **Prodigia** é a aplicação web (FastAPI + Plotly) servida pelo mesmo processo da API, com o modelo de produção **v5.1**
(treinado com todos os meses consolidados, 2015-01 a 2026-09):

| Aba | Pergunta | O que responde |
|---|---|---|
| **Previsão por mês** | "Quantos casos em dezembro em Curitiba?" | Até 3 meses à frente: casos com intervalo de 90%, risco relativo, a persistência ao lado e como o modelo se saiu naquele horizonte em 2026. Além disso: a faixa histórica do mês e a data em que a previsão passa a existir |
| **Ranking de risco** | "Onde o risco está mais alto no mês que vem?" | Cidades ordenadas pela probabilidade de ficar acima do próprio padrão, com filtro por UF e população |
| **Próximos 5 anos** | "O que esperar nos próximos anos?" | **Cenário, não previsão:** faixa P10–P90 de cada mês e o efeito de +1/+2 °C pela curva do DLNM (só na parte quente e monotônica da curva) |
| **Quão confiável é** | "Posso confiar?" | AUC, erro, cobertura do intervalo e total previsto ÷ real no teste de 2026, contra persistência e InfoDengue, e o desempenho ao vivo das previsões registradas |

Por que não há previsão para 5 anos: o modelo depende dos casos dos últimos meses; encadear previsões
multiplicaria o erro (a 3 meses ele já superestimou 2026 em 3,5×). Mostrar isso como previsão seria decorar.

## O que a API entrega

```http
GET  /api/previsao?codigo=4106902&doenca=dengue&ano=2026&mes=12   # previsão, faixa ou valor real
GET  /api/ranking?doenca=dengue&h=1&pop_min=10000                 # ranking de risco
GET  /api/cenario?codigo=sul&doenca=dengue&delta_temp=1           # cenário de 5 anos
GET  /api/confiabilidade?doenca=dengue                            # desempenho por horizonte
POST /api/predict
{"codigo_ibge": "4106902", "doenca": "dengue", "meses_a_frente": 2}
```

| Campo | O que é |
|---|---|
| `probabilidade_risco_alto` | Probabilidade calibrada de a incidência passar do P75 histórico **da própria cidade** |
| `nivel_risco` | baixo · médio · alto · crítico |
| `alerta_infodengue_ultimo` | Alerta oficial (1–4) do último mês, para comparação |
| `casos_previstos`, `intervalo_confianca` | Magnitude, sempre com intervalo de 90% |
| `confiabilidade`, `avisos`, `nota` | Quando não confiar: pouco histórico, clima ausente, meses não consolidados |

Cobertura: Região Sul (fora dela → 404). Zika recebe uma explicação em vez de previsão (dados insuficientes).

## Engenharia de dados

| Etapa | Como foi feito |
|---|---|
| **Ingestão** | 5 fontes públicas (InfoDengue, Open-Meteo, NOAA, IBGE e microdados do SINAN/DATASUS) para 1.190 municípios; semanas e dias agregados em meses. São ~488 mil registros município × mês de casos e clima, de 2009 a 2026, sem custo de dados |
| **Carga** | Incremental e **idempotente** no SQLite: upsert por município × ano × mês, índice único, retomada após falha ou limite de requisições |
| **Histórico imutável** | Meses já usados em análises nunca são sobrescritos; o ano corrente só entra com meses fechados e consolidados |
| **Qualidade** | Checagem de duplicatas, faixas físicas, cobertura e colunas que vazariam o alvo; 2015–2025 conferido contra a fonte (totais idênticos) |
| **Features** | Lags, médias móveis, incidência acumulada e clima defasado, todos calculados só com informação até t − h |
| **Monitoramento** | Toda previsão mensal é registrada **antes** de o mês acontecer e comparada com o real quando os dados consolidam; só a primeira emissão conta. Versões candidatas (v6, v7) emitem em modo sombra |
| **Agendamento** | Tarefas do Windows rodam a coleta e as previsões uma vez por mês (a partir do dia 7, retomando se o computador desligar no meio) e a cópia semanal do InfoDengue toda segunda |
| **Versões dos dados** | O InfoDengue recalcula o histórico; toda semana, as últimas 12 semanas são guardadas como estavam naquela data, para avaliar correções de atraso (nowcast) no futuro |
| **Empacotamento** | Docker com dependências fixas; modelos e snapshot do banco publicados como Release e conferidos por SHA-256 na inicialização |
| **Testes** | 110 testes com dados sintéticos: idempotência da carga, ausência de vazamento, travas de holdout, API, cenários, artefatos; rodam no GitHub Actions a cada push |

Fontes, tabelas e cobertura em [`data/README.md`](data/README.md).

## Como a IA foi usada, e onde ela foi barrada

O projeto foi desenvolvido com apoio de um agente de IA (Claude Code) para código, revisão e análise.
O que tornou isso confiável foram as regras em volta dele:

- **Pré-registro:** hipóteses, métricas e regra de decisão foram commitadas ([`docs/PROTOCOLO_V5.md`](docs/PROTOCOLO_V5.md))
  **antes** de baixar os dados do teste. Os desvios ficam registrados com data.
- **Holdouts de uso único:** 2025 e 2026 só podem ser testados uma vez; o código grava uma trava.
- **Caça a vazamento:** testes automáticos garantem que nenhuma variável usa informação do futuro. Três
  vazamentos reais foram pegos dessa forma, incluindo o alerta oficial do próprio mês entrando como variável.
- **Comparação honesta:** todo resultado é comparado com "repetir o último mês" e com o alerta oficial.

## Arquitetura

```mermaid
flowchart LR
    A[InfoDengue · Open-Meteo · NOAA · IBGE · SINAN] -->|upsert idempotente| B[(SQLite)]
    B --> C[Painel 1.190 municípios × mês]
    C --> D[DLNM<br/>efeito do clima]
    C --> E[Features sem vazamento<br/>lags ≥ horizonte]
    E --> F[XGBoost Poisson<br/>offset populacional]
    F --> G[Calibração isotônica<br/>risco relativo]
    G --> H[Prodigia<br/>FastAPI + aplicação web]
    G --> S[Site estático<br/>GitHub Pages]
    H --> I[Monitoramento<br/>previsto × real]
```

Detalhes de cada camada em [`docs/ARQUITETURA_DE_DADOS.md`](docs/ARQUITETURA_DE_DADOS.md).

## Rodando

**Com Docker** (baixa os modelos e o banco da Release na primeira execução):

```bash
docker build -t prodigia .
docker run -p 8000:8000 prodigia          # http://localhost:8000  ·  API em /docs
```

**Com Python** (pipeline completo):

Antes da primeira ingestão, copie a malha municipal (`data/geodados/`) de uma instalação existente: ela
fica fora do git e o robô usa os centróides dela para buscar o clima ([detalhes](data/README.md)).

```bash
python -m venv .venv && .venv/Scripts/pip install -r requirements.txt

python main.py atualizar-dados          # baixa/atualiza os dados públicos
python main.py atualizar-dados --alvo backfill   # v7: casos 2010–2014 e clima desde jul/2009 (só insere)
python main.py sorotipo                 # v7: sorotipo por estado e mês (SINAN)
python main.py dlnm                     # efeito do clima
python main.py experimento-v5           # clima × imunidade acumulada
python main.py modelo-risco --producao  # modelos de produção v5.1 (todos os meses consolidados)
python main.py atualizar-mensal         # rotina mensal: dados novos + monitoramento + previsões
python main.py experimento-v7 && python main.py modelo-v7   # v7: experimento pré-registrado e modelo da sombra
powershell -ExecutionPolicy Bypass -File deploy/agendador/registrar_tarefas.ps1   # agenda a rotina mensal e a cópia semanal
python main.py serve                    # aplicação + API em http://localhost:8000
python main.py empacotar                # zip de modelos + banco para a Release
python -m src.ml_pipeline.comparacao_algoritmos   # comparação exploratória de algoritmos
python -m pytest -q                     # 110 testes, só com dados sintéticos
```

## Estrutura

```
src/processamento/       ingestão das fontes públicas (InfoDengue, Open-Meteo, NOAA, IBGE, SINAN)
src/analise_efeito/      DLNM
src/ml_pipeline/         features, experimentos v4–v7, alerta de risco, testes únicos, comparação de algoritmos
src/prediction_service/  preditor, cenários, monitoramento, rotina mensal, artefatos, site estático
app/                     FastAPI + aplicação web do Prodigia
data/                    banco SQLite e malha municipal (fora do git; ver data/README.md)
deploy/hf_space/         Dockerfile e cartão do Hugging Face Space
deploy/agendador/        tarefas do Windows: coleta mensal + previsões e cópia semanal do InfoDengue
docs/                    protocolos, arquitetura de dados, resultados versionados (resultados_*)
tests/                   pytest, só dados sintéticos
.github/workflows/       testes a cada push e publicação do site estático
```

## Próximos passos

- [x] Teste prospectivo **único** em jan–ago/2026 (resultado em [`docs/resultados_v5/`](docs/resultados_v5/teste_prospectivo_2026.md))
- [x] Combinação modelo + persistência (ajuda a 1 mês; não passou na regra pré-registrada)
- [x] Aplicação web, monitoramento ao vivo e empacotamento Docker
- [x] Diagnóstico do erro de 2026: o problema é o nível da temporada por estado
- [x] v6 testada pela regra pré-registrada; em modo sombra até ago/2027
- [x] v7 pré-registrada (histórico 2010+, Rt, nível regional); sorotipo reprovado no portão de cobertura
- [x] Comparação exploratória com 4 outros algoritmos e perfis de temporada por K-Means ([resultados](docs/resultados_comparacao/))
- [x] v7: coleta de 2010–2014 (casos) e desde jul/2009 (clima)
- [x] v7: experimento rodado (o Rt entrou) e emitindo em modo sombra desde 07/12/2026
- [x] Coleta mensal e cópia semanal do InfoDengue agendadas
- [ ] Avaliação única da v6 e da v7 contra a v5.1, depois que ago/2027 consolidar
- [ ] Correção de atraso de notificação (nowcasting) com as cópias semanais do InfoDengue
- [ ] **Exploratório (próximas versões):** El Niño e La Niña no modelo do total por estado, com pré-registro e teste próprio
- [ ] Artigo científico com os resultados

## Limitações

- Os casos são notificações: há subnotificação e atraso.
- O clima é da reanálise ERA5 no centro de cada município, não de estações locais.
- Só ~10 anos de dinâmica entre anos: sorotipo e imunidade dominam e não são observados diretamente.
- O efeito da temperatura ainda cresce no lag 3: a janela de 0–3 meses pode ser curta.
- El Niño e La Niña não estão no modelo (ver acima): o efeito deles sobre as arboviroses no Sul não foi estimado.

## Licença

[PolyForm Noncommercial 1.0.0](LICENSE): uso livre para pesquisa, ensino, saúde pública e fins pessoais, sem fins
lucrativos. **Uso comercial** (venda, assinatura, serviço pago ou uso interno em empresa com fins lucrativos)
**exige licença à parte**: ruigabrieloliveira1@gmail.com.

---

<div align="center">

**Rui Gabriel Oliveira** · engenharia de dados, modelagem e API
Pesquisa de mestrado de Fernando R. D. J. de Oliveira (UNOESC) ·
Melhor trabalho da Região Sul no IV Symposium One Health / Saúde Única (2026)

[LinkedIn](https://www.linkedin.com/in/rui-gabriel-oliveira/) · [GitHub](https://github.com/ruigabriel1)

</div>
