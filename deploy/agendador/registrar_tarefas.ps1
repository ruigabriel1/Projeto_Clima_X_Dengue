# Registra no Agendador do Windows as tarefas da coleta (usuário atual, só com a sessão aberta).
# Rodar de novo atualiza as tarefas. Uso: powershell -ExecutionPolicy Bypass -File deploy\agendador\registrar_tarefas.ps1
$ErrorActionPreference = "Stop"
$pasta = $PSScriptRoot
$config = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries `
    -ExecutionTimeLimit (New-TimeSpan -Hours 12) -MultipleInstances IgnoreNew
$usuario = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive

function Register-Coleta($nome, $script, $gatilhoFixo, $descricao) {
    $acao = New-ScheduledTaskAction -Execute "powershell.exe" `
        -Argument "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$pasta\$script`""
    $login = New-ScheduledTaskTrigger -AtLogOn -User "$env:USERDOMAIN\$env:USERNAME"
    $login.Delay = "PT10M"
    Register-ScheduledTask -TaskName $nome -Action $acao -Trigger @($gatilhoFixo, $login) -Settings $config `
        -Principal $usuario -Description $descricao -Force | Out-Null
    Write-Output "registrada: $nome"
}

Register-Coleta "Prodigia - coleta mensal" "coleta_mensal.ps1" (New-ScheduledTaskTrigger -Daily -At "20:00") `
    "Coleta do mes fechado e previsoes v5.1/v6/v7 (a partir do dia 7, uma vez por mes)."
Register-Coleta "Prodigia - copia semanal" "coleta_semanal.ps1" `
    (New-ScheduledTaskTrigger -Weekly -DaysOfWeek Monday -At "20:00") `
    "Copia semanal do InfoDengue para o nowcast da v7 (uma vez por semana)."
