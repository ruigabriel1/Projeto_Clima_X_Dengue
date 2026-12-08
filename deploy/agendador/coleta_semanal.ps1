# Cópia semanal do InfoDengue (tabela ingestao_infodengue_snapshot), chamada pela tarefa "Prodigia - copia semanal".
# Guarda as últimas 12 semanas como a API as entrega em cada data: é o que permite avaliar o nowcast da v7.
# A tarefa dispara toda segunda às 20h e no login; uma vez por semana (marca output/logs/copia_semanal_<segunda>.ok).
# Também atualiza os meses de 2026+ em ingestao_saude, como a coleta mensal (o histórico < 2026 não muda).
$ErrorActionPreference = "Stop"
$raiz = (Resolve-Path "$PSScriptRoot\..\..").Path
$py = Join-Path $raiz ".venv\Scripts\python.exe"
$logs = Join-Path $raiz "output\logs"
New-Item -ItemType Directory -Force $logs | Out-Null

$hoje = (Get-Date).Date
$segunda = $hoje.AddDays(-(([int]$hoje.DayOfWeek + 6) % 7)).ToString("yyyy-MM-dd")
$marca = Join-Path $logs "copia_semanal_$segunda.ok"
$log = Join-Path $logs "copia_semanal_$segunda.log"
if (Test-Path $marca) { exit 0 }

# Se a coleta mensal (ou outra) estiver rodando, deixa para a próxima execução.
$rodando = Get-CimInstance Win32_Process -Filter "Name='python.exe'" |
    Where-Object { $_.CommandLine -match "atualizar-dados|atualizar-mensal" }
if ($rodando) { exit 0 }

Set-Location $raiz
$env:PYTHONIOENCODING = "utf-8"
Add-Content -Path $log -Value "`r`n==== $(Get-Date -Format s) atualizar-dados --alvo infodengue" -Encoding utf8
cmd /c "`"$py`" main.py atualizar-dados --alvo infodengue --rodada semanal-$segunda >> `"$log`" 2>&1"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Set-Content -Path $marca -Value (Get-Date -Format s) -Encoding utf8
