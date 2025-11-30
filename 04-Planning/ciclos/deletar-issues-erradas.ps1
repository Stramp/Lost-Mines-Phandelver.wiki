# Script para fechar issues criadas incorretamente
$meuRepo = "Stramp/Lost-Mines-Phandelver"
$ghPath = "C:\Program Files\GitHub CLI\gh.exe"

Write-Host "Listando issues abertas..." -ForegroundColor Yellow

# Lista todas as issues abertas
$issues = & $ghPath issue list --repo $meuRepo --state open --json number,title --limit 200
$issuesList = $issues | ConvertFrom-Json

if ($issuesList.Count -eq 0) {
    Write-Host "Nenhuma issue aberta encontrada." -ForegroundColor Green
    exit 0
}

Write-Host "Encontradas $($issuesList.Count) issues abertas. Fechando..." -ForegroundColor Yellow

$issuesList | ForEach-Object {
    Write-Host "Fechando issue #$($_.number): $($_.title)" -ForegroundColor Cyan
    & $ghPath issue close $_.number --repo $meuRepo --comment "Issue criada incorretamente pelo script - será recriada corretamente"
}

Write-Host "Concluído! Todas as issues foram fechadas." -ForegroundColor Green

