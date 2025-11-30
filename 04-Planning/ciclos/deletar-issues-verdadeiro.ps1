# Script para DELETAR issues (não apenas fechar) usando API REST
$meuRepo = "Stramp/Lost-Mines-Phandelver"
$ghPath = "C:\Program Files\GitHub CLI\gh.exe"

Write-Host "Obtendo token de autenticação..." -ForegroundColor Yellow

# Obtém o token do GitHub CLI
$token = & $ghPath auth token
if (-not $token) {
    Write-Host "ERRO: Não foi possível obter token. Execute: gh auth login" -ForegroundColor Red
    exit 1
}

Write-Host "Listando issues abertas..." -ForegroundColor Yellow

# Lista todas as issues abertas
$issues = & $ghPath issue list --repo $meuRepo --state open --json number,title --limit 200
$issuesList = $issues | ConvertFrom-Json

if ($issuesList.Count -eq 0) {
    Write-Host "Nenhuma issue aberta encontrada." -ForegroundColor Green
    exit 0
}

Write-Host "Encontradas $($issuesList.Count) issues. DELETANDO via API REST..." -ForegroundColor Yellow

$headers = @{
    "Authorization" = "token $token"
    "Accept" = "application/vnd.github.v3+json"
}

$deleted = 0
$errors = 0

$issuesList | ForEach-Object {
    $issueNumber = $_.number
    $issueTitle = $_.title
    
    Write-Host "Deletando issue #${issueNumber}: ${issueTitle}" -ForegroundColor Cyan
    
    try {
        # API REST do GitHub para deletar issue
        $url = "https://api.github.com/repos/$meuRepo/issues/$issueNumber"
        $response = Invoke-RestMethod -Uri $url -Method Delete -Headers $headers -ErrorAction Stop
        $deleted++
        Write-Host "  OK Deletada com sucesso" -ForegroundColor Green
    }
    catch {
        # Se não conseguir deletar (algumas issues podem ter restrições), tenta fechar
        Write-Host "  AVISO Nao foi possivel deletar, fechando..." -ForegroundColor Yellow
        try {
            & $ghPath issue close $issueNumber --repo $meuRepo --comment "Issue criada incorretamente - deletada via script"
        }
        catch {
            Write-Host "  ERRO Erro ao processar issue #${issueNumber}" -ForegroundColor Red
            $errors++
        }
    }
    
    # Pequeno delay para não sobrecarregar a API
    Start-Sleep -Milliseconds 500
}

Write-Host ""
Write-Host "Concluido!" -ForegroundColor Green
Write-Host "Deletadas: $deleted" -ForegroundColor Green
if ($errors -gt 0) {
    Write-Host "Erros: $errors" -ForegroundColor Red
}
