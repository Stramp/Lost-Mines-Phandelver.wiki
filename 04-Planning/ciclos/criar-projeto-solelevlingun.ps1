# Script para criar projeto GitHub
$nomeProjeto = "SoloLevilingUN"
$ghPath = "C:\Program Files\GitHub CLI\gh.exe"

# Verifica se gh está disponível
if (-not (Test-Path $ghPath)) {
    Write-Host "ERRO: GitHub CLI não encontrado em $ghPath" -ForegroundColor Red
    exit 1
}

Write-Host "Criando Projeto: $nomeProjeto..." -ForegroundColor Yellow

# Cria o projeto
$projectJson = & $ghPath project create --title $nomeProjeto --owner "@me" --format json
$projectObj = $projectJson | ConvertFrom-Json
$projectNumber = $projectObj.number
$projectUrl = $projectObj.url

Write-Host ""
Write-Host "Projeto criado com sucesso!" -ForegroundColor Green
Write-Host "Numero: $projectNumber" -ForegroundColor Cyan
Write-Host "URL: $projectUrl" -ForegroundColor Cyan

