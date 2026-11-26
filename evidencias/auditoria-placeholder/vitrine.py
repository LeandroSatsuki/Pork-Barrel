"""Vitrine de danos (r34): lista os danos com --lab-vitrine-danos e fotografa cada um de ~1,6 m, estragado e consertado.
Uso: python vitrine.py <cenario> <dia> <prefixo> "<cx,cz;cx,cz...>" "<pisos y,y...>"  (centros de sala e alturas de piso)"""
import os, re, subprocess, sys, math
AQUI = os.path.dirname(os.path.abspath(__file__))
cen, dia, pre, centros, pisos = sys.argv[1:6]
cs = [tuple(float(v) for v in c.split(",")) for c in centros.split(";")]
ps = sorted(float(v) for v in pisos.split(","))
subprocess.run([sys.executable, "capturar.py", pre + "_lista", cen, dia, "2", "0,50,0", "0,0,0", "--lab-listar-provas", "--lab-vitrine-danos"], cwd=AQUI, capture_output=True)
txt = open(os.path.join(AQUI, "_log_%s_lista.txt" % pre), encoding="utf-8", errors="replace").read()
ds = re.findall(r"LAB prova (?:dano|goteira) (\S+) sup=(\S+) pos=\(([-\d.]+), ([-\d.]+), ([-\d.]+)\)", txt)
print(cen, dia, len(ds), "danos")
for i, (nome, sup, x, y, z) in enumerate(ds[:12]):
    x, y, z = float(x), float(y), float(z)
    c = min(cs, key=lambda q: (q[0] - x) ** 2 + (q[1] - z) ** 2)
    dx, dz = c[0] - x, c[1] - z
    n = math.hypot(dx, dz) or 1.0
    k = min(1.7, n)
    piso = max([p for p in ps if p <= y + 0.06] or [ps[0]])
    pos = "%.2f,%.2f,%.2f" % (x + dx / n * k, piso + 0.1, z + dz / n * k)
    alvo = "%.2f,%.2f,%.2f" % (x, y, z)
    print(" ", i, nome, sup, alvo, "<-", pos)
    for est, extra in (("e", []), ("c", ["--lab-consertar-tudo"])):
        subprocess.run([sys.executable, "capturar.py", "%s_%02d_%s_%s" % (pre, i, nome.replace("p_dano_", ""), est), cen, dia, "2", pos, alvo, "--lab-vitrine-danos"] + extra, cwd=AQUI, capture_output=True)
