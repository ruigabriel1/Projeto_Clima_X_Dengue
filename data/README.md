# Dados

Os dados **não ficam no repositório** porque são grandes (~100 MB) e regeneráveis. Todas as fontes são
**públicas e abertas**, e um único comando monta o banco local:

```bash
python main.py atualizar-dados                    # cria/atualiza data/processed/dengue_analytics.db
python main.py atualizar-dados --alvo backfill    # v7: casos 2010–2014, clima desde jul/2009 (só insere)
python main.py sorotipo                           # v7: sorotipo por UF × mês (microdados do SINAN)
```

A atualização é idempotente (upsert por município × ano × mês), retoma de onde parou se a internet cair
e nunca sobrescreve meses antigos já usados nas análises.

## Fontes

| Fonte | O que vem | Tabela | Acesso |
|---|---|---|---|
| [InfoDengue](https://info.dengue.mat.br/services/api) (Fiocruz/FGV) | Casos mensais de dengue, chikungunya e zika notificados ao SINAN; nível de alerta oficial; Rt | `ingestao_saude` (e cópias semanais em `ingestao_infodengue_snapshot`) | API pública |
| [Open-Meteo](https://open-meteo.com/en/docs/historical-weather-api) (reanálise ERA5) | Temperatura, precipitação, vento e temperatura do solo no centróide de cada município | `ingestao_clima` | API pública (tem limite por hora; o robô espera e continua) |
| [NOAA CPC](https://www.cpc.ncep.noaa.gov/data/indices/oni.ascii.txt) | Índice ONI (El Niño / La Niña) | `ingestao_enso` | Arquivo público |
| [IBGE SIDRA](https://apisidra.ibge.gov.br/) (tabela 6579) | População estimada por município | `ingestao_populacao` | API pública |
| SINAN/DATASUS (FTP) | Sorotipo dos casos com exame, por UF × mês (v7) | `ingestao_sorotipo` | Arquivos .dbc públicos (cache fora do OneDrive) |

`ingestao_progresso` guarda até onde cada rodada chegou, para retomar depois de uma falha.

## Cobertura atual

- 1.190 municípios de PR, SC e RS, mensal. Casos desde janeiro/2010 e clima desde julho/2009 (backfill da
  v7); os modelos v4–v6 usam só 2015 em diante.
- 2015–2025 completo e conferido contra a fonte (totais idênticos ao InfoDengue em novembro/2026).
- Zika só tem dados até o início de 2024 na fonte, por isso não é modelada.

## Estrutura

```
data/
├── processed/dengue_analytics.db   banco SQLite (gerado; fora do git)
└── geodados/                        malha municipal em GeoPackage (fora do git)
```

A malha `geodados/cache_municipios_sul.gpkg` dá os centróides usados para buscar o clima de cada município.
Ela **não é regenerada por nenhum código** do projeto: num clone novo, copie a pasta `geodados/` de uma
instalação existente antes de rodar `atualizar-dados`.

Os casos são notificações: há subnotificação e atraso, principalmente nos meses mais recentes. Por isso a
API de previsão ignora meses ingeridos menos de 28 dias após o fim do mês.
