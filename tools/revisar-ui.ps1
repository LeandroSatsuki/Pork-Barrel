param([switch]$Reexportar)

$ErrorActionPreference = 'Stop'
$projeto = Split-Path -Parent $PSScriptRoot
$laboratorio = Split-Path -Parent (Split-Path -Parent $projeto)
$jogo = Join-Path $projeto 'game'
$pasta = Join-Path $jogo 'build/web-ui-agencia'
$porta = 8148
$url = "http://127.0.0.1:$porta/"
$python = (Get-Command python).Source

if ($Reexportar -or -not (Test-Path -LiteralPath (Join-Path $pasta 'index.html'))) {
    $godot = Join-Path $laboratorio 'tools/godot/Godot_v4.6.2-stable_win64.exe'
    New-Item -ItemType Directory -Path $pasta -Force | Out-Null
    & $godot --headless --path $jogo --export-release Web 'build/web-ui-agencia/index.html' | Out-Host
    if ($LASTEXITCODE -ne 0) { throw 'O Godot não concluiu o export.' }
    & $python (Join-Path $laboratorio 'tools/serve-web/carimbar_build.py') $pasta
    if ($LASTEXITCODE -ne 0) { throw 'Falha ao identificar o pacote da revisão.' }
}

$ocupada = Get-NetTCPConnection -State Listen -LocalPort $porta -ErrorAction SilentlyContinue
if (-not $ocupada) {
    $servidor = Join-Path $laboratorio 'tools/serve-web/serve_nocache.py'
    Start-Process -FilePath $python -ArgumentList @('"-u"', ('"' + $servidor + '"'), "$porta", ('"' + $pasta + '"')) -WindowStyle Hidden
}

# Um serviço de outro projeto nessa porta não deve passar por essa revisão.
$htmlLocal = [IO.File]::ReadAllText((Join-Path $pasta 'index.html'))
$resposta = $null
for ($tentativa = 0; $tentativa -lt 12; $tentativa++) {
    try { $resposta = (Invoke-WebRequest -UseBasicParsing -Uri $url -TimeoutSec 2).Content; break }
    catch { Start-Sleep -Milliseconds 250 }
}
if ($resposta -cne $htmlLocal) { throw "A porta $porta não está servindo o pacote desta revisão." }
Write-Output $url
