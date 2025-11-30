# --- CONFIGURAÇÃO ---

$meuRepo = "Stramp/Lost-Mines-Phandelver"

$pastaRaiz = "./Documentacao/04-Planning/ciclos"

$nomeProjeto = "Ciclos de Execução - Lost Mine of Phandelver"

# Caminho do GitHub CLI
$ghPath = "C:\Program Files\GitHub CLI\gh.exe"

# Verifica se gh está disponível
if (-not (Test-Path $ghPath)) {
    Write-Host "ERRO: GitHub CLI não encontrado em $ghPath" -ForegroundColor Red
    exit 1
}

# Adiciona ao PATH temporariamente
$env:Path += ";C:\Program Files\GitHub CLI"

# 1. Cria o Projeto e pega a URL

Write-Host "Criando Projeto: $nomeProjeto..."

$projectUrl = gh project create --title $nomeProjeto --owner "@me" --format json --jq .url



# 2. Varre todas as subpastas e arquivos .md (exceto arquivos de documentação)

Get-ChildItem -Path $pastaRaiz -Filter *.md -Recurse | Where-Object { 
    $_.Name -notmatch "^(00-indice|README|ESTRUTURA)" 
} | ForEach-Object {

    Write-Host "Processando: $($_.BaseName)"

    

    # Cria a Issue usando o conteúdo do arquivo como descrição

    $issueOutput = & $ghPath issue create --repo $meuRepo --title "$($_.BaseName)" --body-file "$($_.FullName)" --format json
    $issueUrl = $issueOutput | ConvertFrom-Json | Select-Object -ExpandProperty url

    

    # Adiciona a Issue ao Projeto recém-criado

    & $ghPath project item-add $projectNumber --url $issueUrl --owner "@me"

}



Write-Host "Concluído!"

