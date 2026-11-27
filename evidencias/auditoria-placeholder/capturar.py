"""Auditoria de placeholder (crítico isolado): teleporta o jogador (--lab-pos), vira a câmera para uma lista
de pontos e guarda um PNG por mira. Não mexe no jogo: usa só as flags --lab-* e o LabProbe que já existem.
Uso: python capturar.py <nome> <cenario> <dia 0|1|2> <seed> <x,y,z> "<ax,ay,az;ax,ay,az;...>" [extra flags...]
Saída: <nome>_<i>.png nesta pasta (640x360, o viewport do jogo)."""
import json, os, re, shutil, subprocess, sys, glob
AQUI = os.path.dirname(os.path.abspath(__file__))
JOGO = os.path.normpath(os.path.join(AQUI, "..", "..", "game"))
GODOT = r"E:\Laboratory Game\tools\godot\Godot_v4.6.2-stable_win64.exe"
FPS = 10
nome, cen, dia, seed, pos, miras = sys.argv[1:7]
extra = sys.argv[7:]
steps = [{"wait": 1.2}]
for i, m in enumerate(miras.split(";")):
    p = [float(v) for v in m.split(",")]
    steps += [{"aim": p, "frames": 6}, {"wait": 0.3}, {"aim": p, "frames": 6}, {"wait": 0.6}, {"log": "mira%d" % i}]
steps.append({"wait": 0.3})
tmp = os.path.join(AQUI, "_tmp_" + nome)
shutil.rmtree(tmp, ignore_errors=True)
os.makedirs(tmp)
sc = os.path.join(tmp, "cena.json")
json.dump({"description": "auditoria " + nome, "steps": steps}, open(sc, "w"))
log = os.path.join(tmp, "log.txt")
# Alvo congelado: o pacote exportado que o dono jogou (build/web/index.pck = BUILD r31b, 26/11 02:39).
# A pasta game/ estava sendo editada por outra sessão durante a auditoria (r32); AUDIT_FONTE=1 roda a pasta viva.
PACK = os.environ.get("AUDIT_PACK") or os.path.join(JOGO, "build", "web", "index.pck")
alvo = ["--path", JOGO] if os.environ.get("AUDIT_FONTE") else ["--main-pack", PACK]
args = [GODOT, "--log-file", log] + alvo + ["--write-movie", os.path.join(tmp, "f.png"), "--fixed-fps", str(FPS),
        "--", "--lab-sem-save", "--lab-jump=local", "--lab-cenario=" + cen, "--lab-dia=" + dia, "--lab-contrato-seed=" + seed,
        "--lab-pos=" + pos, "--lab-scenario=" + sc.replace("\\", "/"), "--lab-sem-dicas"] + extra
try:
    subprocess.run(args, timeout=120)
except subprocess.TimeoutExpired:
    print("TIMEOUT")
txt = open(log, encoding="utf-8", errors="replace").read()
fr = sorted(glob.glob(os.path.join(tmp, "f*.png")))
print("quadros:", len(fr))
for mt in re.finditer(r"LAB passo: mira(\d+) t=([\d.]+)", txt):
    i = int(mt.group(1)); t = float(mt.group(2))
    k = min(len(fr) - 1, max(0, int(t * FPS) - 2))
    shutil.copy(fr[k], os.path.join(AQUI, "%s_%d.png" % (nome, i)))
    for j in range(int(os.environ.get("AUDIT_SEQ", "0"))):   # AUDIT_SEQ=n: mais n quadros seguidos (0,1 s cada) antes do escolhido
        kk = max(0, k - j)
        shutil.copy(fr[kk], os.path.join(AQUI, "%s_%d_s%d.png" % (nome, i, j)))
for l in txt.splitlines():
    if "ERROR" in l or "FALHOU" in l or "entrou_local" in l or l.startswith("BUILD"):
        print(l[:200])
if "--manter" not in extra:
    shutil.copy(log, os.path.join(AQUI, "_log_%s.txt" % nome))
    shutil.rmtree(tmp, ignore_errors=True)
