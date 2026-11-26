# Captura o estado atual dos 3 cenarios com a luz do jogo (nativo, Movie Maker 640x360).
# Nao edita nada em game/. Uso: powershell -File capturar.ps1 [nome_da_captura] [-Saida pasta]
# r26: -Saida grava os PNG em outra pasta (para nao gravar por cima das capturas do estudo)
param([string]$So = "", [string]$Saida = "")
$raiz = Split-Path -Parent $MyInvocation.MyCommand.Path
if ($Saida -eq "") { $Saida = $raiz }
New-Item -ItemType Directory -Force $Saida | Out-Null
$proj = Resolve-Path (Join-Path $raiz "..\..\game")
$godot = Resolve-Path (Join-Path $raiz "..\..\..\..\tools\godot\Godot_v4.6.2-stable_win64.exe")
$tmp = Join-Path $env:TEMP "pb_identidade_visual"
New-Item -ItemType Directory -Force $tmp | Out-Null
$shots = Get-Content (Join-Path $raiz "capturas.json") -Raw | ConvertFrom-Json
foreach ($p in $shots.PSObject.Properties) {
  $n = $p.Name; $s = $p.Value
  if ($So -ne "" -and $n -ne $So) { continue }
  $d = Join-Path $tmp $n
  if (Test-Path $d) { Remove-Item -Recurse -Force $d }
  New-Item -ItemType Directory -Force $d | Out-Null
  $pos = ($s.pos | ForEach-Object { $_.ToString([cultureinfo]::InvariantCulture) }) -join ","
  $cen = Join-Path $raiz "cenarios_captura\$n.json"
  $args = @("--path", "`"$proj`"", "--write-movie", "`"$d\f.png`"", "--fixed-fps", "30", "--quit-after", "240", "--",
    "--lab-jump=local", "--lab-cenario=$($s.cenario)", "--lab-dia=2", "--lab-seed=7", "--lab-pos=$pos",
    "--lab-sem-dicas", "--lab-dbg-sem-som", "--lab-scenario=`"$cen`"", "--lab-out=`"$d\probe.csv`"")
  $pr = Start-Process -FilePath $godot -ArgumentList $args -PassThru -RedirectStandardOutput "$d\log.txt" -RedirectStandardError "$d\err.txt"
  if (-not $pr.WaitForExit(60000)) { $pr.Kill(); Write-Output "$n TIMEOUT" }
  $ult = Get-ChildItem $d -Filter "f*.png" | Sort-Object Name | Select-Object -Last 1
  if ($ult) { Copy-Item $ult.FullName (Join-Path $Saida "$n.png") -Force; Write-Output "$n ok ($($ult.Name))" } else { Write-Output "$n SEM QUADRO" }
}
