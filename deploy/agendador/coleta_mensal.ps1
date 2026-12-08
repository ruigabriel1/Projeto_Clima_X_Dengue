# Coleta mensal + previsões do mês (v5.1 e sombra v6/v7), chamada pela tarefa "Prodigia - coleta mensal".
# A tarefa dispara todo dia às 20h e no login; este script decide se há trabalho:
#   - só a partir do dia 7 (o arquivo ERA5 do Open-Meteo tem ~5 dias de atraso);
#   - uma vez por mês: o arquivo output/logs/coleta_mensal_AAAA-MM.ok marca o mês como feito;
#   - se o computador desligar no meio, a próxima execução retoma a mesma rodada (mensal-AAAA-MM).
$ErrorActionPreference = "Stop"
$raiz = (Resolve-Path "$PSScriptRoot\..\..").Path
$py = Join-Path $raiz ".venv\Scripts\python.exe"
$logs = Join-Path $raiz "output\logs"
New-Item -ItemType Directory -Force $logs | Out-Null

$hoje = Get-Date
$mes = $hoje.ToString("yyyy-MM")
$marca = Join-Path $logs "coleta_mensal_$mes.ok"
$log = Join-Path $logs "coleta_mensal_$mes.log"
if ($hoje.Day -lt 7 -or (Test-Path $marca)) { exit 0 }

# Não roda junto com outra coleta: espera até 3 h a outra terminar.
function Test-ColetaRodando {
    [bool](Get-CimInstance Win32_Process -Filter "Name='python.exe'" |
        Where-Object { $_.CommandLine -match "atualizar-dados|atualizar-mensal" })
}
$espera = 0
while ((Test-ColetaRodando) -and $espera -lt 180) { Start-Sleep -Seconds 60; $espera++ }
if (Test-ColetaRodando) { exit 0 }

Set-Location $raiz
$env:PYTHONIOENCODING = "utf-8"
function Invoke-Etapa([string]$argumentos) {
    Add-Content -Path $log -Value "`r`n==== $(Get-Date -Format s) main.py $argumentos" -Encoding utf8
    cmd /c "`"$py`" main.py $argumentos >> `"$log`" 2>&1"
    if ($LASTEXITCODE -ne 0) {
        Add-Content -Path $log -Value "==== falhou (código $LASTEXITCODE); a próxima execução retoma" -Encoding utf8
        exit $LASTEXITCODE
    }
}

Invoke-Etapa "atualizar-dados --alvo todos --rodada mensal-$mes"
Invoke-Etapa "atualizar-mensal --sem-ingestao"
Set-Content -Path $marca -Value (Get-Date -Format s) -Encoding utf8
