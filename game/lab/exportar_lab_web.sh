#!/bin/sh
# Exporta um build Web de MEDIÇÃO em build/web/lab/ (com os cenários do LabProbe) e gera build/web/lab/quadros.html
# com args de lab e um medidor de cada iteração do laço (requestAnimationFrame) em window.__it.
# Uso: sh lab/exportar_lab_web.sh "<args separados por espaço>"
set -e
cd "$(dirname "$0")/.."
G="E:/Laboratory Game/tools/godot/Godot_v4.6.2-stable_win64.exe"
cp export_presets.cfg /tmp/export_presets.cfg.bak 2>/dev/null || cp export_presets.cfg export_presets.cfg.bak
sed -i 's#exclude_filter="lab/scenarios/\*, build/\*"#exclude_filter="build/*"#; s#include_filter="dados/\*.json"#include_filter="dados/*.json,lab/scenarios/*.json"#' export_presets.cfg
mkdir -p build/web/lab
"$G" --headless --path . --export-release "Web" build/web/lab/index.html > /dev/null 2>&1 || true
if [ -f /tmp/export_presets.cfg.bak ]; then cp /tmp/export_presets.cfg.bak export_presets.cfg; else mv export_presets.cfg.bak export_presets.cfg; fi
rm -f build/web/lab/index.html*.tmp
python - "$1" <<'EOF'
import sys, json
args = ["--"] + sys.argv[1].split()
p = 'build/web/lab/index.html'; s = open(p, encoding='utf-8').read()
s = s.replace('"args":[]', '"args":' + json.dumps(args), 1)
inj = '<script>window.__it=[];(function(){const r=window.requestAnimationFrame.bind(window);window.requestAnimationFrame=function(cb){return r(function(t){const a=performance.now();cb(t);window.__it.push(performance.now()-a);});};})();</script>'
s = s.replace('<head>', '<head>' + inj, 1)
open('build/web/lab/quadros.html', 'w', encoding='utf-8').write(s)
print('ok')
EOF
