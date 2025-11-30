# Script para reabrir todas as issues fechadas
$meuRepo = "Stramp/Lost-Mines-Phandelver"
$ghPath = "C:\Program Files\GitHub CLI\gh.exe"

Write-Host "Listando issues fechadas..." -ForegroundColor Yellow

# Lista todas as issues fechadas
$issues = & $ghPath issue list --repo $meuRepo --state closed --json number,title --limit 200
$issuesList = $issues | ConvertFrom-Json

if ($issuesList.Count -eq 0) {
    Write-Host "Nenhuma issue fechada encontrada." -ForegroundColor Green
    exit 0
}

Write-Host "Encontradas $($issuesList.Count) issues fechadas. Reabrindo..." -ForegroundColor Yellow

$reabertas = 0

$issuesList | ForEach-Object {
    $issueNumber = $_.number
    $issueTitle = $_.title
    
    Write-Host "Reabrindo issue #${issueNumber}: ${issueTitle}" -ForegroundColor Cyan
    
    try {
        & $ghPath issue reopen $issueNumber --repo $meuRepo
        $reabertas++
        Write-Host "  OK Reaberta" -ForegroundColor Green
    }
    catch {
        Write-Host "  ERRO Nao foi possivel reabrir issue #${issueNumber}" -ForegroundColor Red
    }
    
    # Pequeno delay para não sobrecarregar a API
    Start-Sleep -Milliseconds 300
}

Write-Host ""
Write-Host "Concluido!" -ForegroundColor Green
Write-Host "Reabertas: $reabertas de $($issuesList.Count)" -ForegroundColor Green

