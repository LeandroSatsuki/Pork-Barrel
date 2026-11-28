# Exporta o jogo normal e a entrada de revisão que abre na Forja sem gravar.
$ErrorActionPreference = 'Stop'
$gameDir = (Resolve-Path (Join-Path $PSScriptRoot '../game')).Path
$engine = (Resolve-Path (Join-Path $PSScriptRoot '../../../tools/godot/Godot_v4.6.2-stable_win64.exe')).Path
$saida = Join-Path $gameDir 'build/web-hud-vistoria'
New-Item -ItemType Directory -Path $saida -Force | Out-Null
$log = Join-Path $saida 'exportacao.log'
$opcoes = @('--headless', '--path', ('"' + $gameDir + '"'), '--log-file', ('"' + $log + '"'),
    '--export-release', 'Web', 'build/web-hud-vistoria/index.html')
$job = Start-Process -WindowStyle Hidden -FilePath $engine -ArgumentList $opcoes -PassThru -Wait
if ($job.ExitCode -ne 0 -or (Select-String -Quiet -Pattern 'SCRIPT ERROR:|ERROR:' -LiteralPath $log)) {
    throw "Falha ao exportar. Consulte $log"
}
$pagina = [IO.File]::ReadAllText((Join-Path $saida 'index.html'))
if (!$pagina.Contains('"args":[]')) { throw 'A configuração de argumentos do exportador mudou.' }
$argsForja = '"args":["--","--lab-sem-save","--lab-jump=local","--lab-contrato-seed=1","--lab-lang=pt","--lab-cartao"]'
[IO.File]::WriteAllText((Join-Path $saida 'vistoria.html'), $pagina.Replace('"args":[]', $argsForja))
