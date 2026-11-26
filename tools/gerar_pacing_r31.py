"""r31 (D067): o nó de comissão no Plano de Carreira (horas). Parte do r27 'depois' (0,045 h por coroa antiga,
teto 15 h, cota 0,64) e testa degraus 10 -> 12 -> 15% e alternativas. Saída em evidencias/pacing-r31/."""
import json, os, subprocess, copy
AQUI = os.path.dirname(os.path.abspath(__file__))
BASE = os.path.join(AQUI, "..", "evidencias", "pacing-r27", "depois.json")
SAI = os.path.join(AQUI, "..", "evidencias", "pacing-r31")
os.makedirs(SAI, exist_ok=True)
base = json.load(open(BASE, encoding="utf-8"))


def com(degraus, custos, cota=0.64, requer_ramo=None):
    cfg = copy.deepcopy(base)
    cfg["cota_frac"] = cota
    ant = 10.0
    prev = requer_ramo
    for i, (pct, c) in enumerate(zip(degraus, custos)):
        u = {"id": "comissao_%d" % pct, "custo": c, "ganho": pct / ant, "moeda": "horas"}
        if prev:
            u["requer"] = [prev]
        cfg["upgrades"].append(u)
        prev = u["id"]
        ant = pct
    cfg["jogo"] = "r31: + comissao %s (custos %s h), cota %.2f" % ("->".join(str(d) for d in [10] + degraus), custos, cota)
    return cfg


casos = {
    "00_hoje": copy.deepcopy(base),
    "01_12_15": com([12, 15], [30, 55]),
    "02_12_15_caro": com([12, 15], [45, 80]),
    "03_12_14": com([12, 14], [30, 55]),
    "04_11_12": com([11, 12], [25, 45]),
    "05_12_15_cota070": com([12, 15], [30, 55], 0.70),
}
R = {}
for nome, cfg in casos.items():
    p = os.path.join(SAI, nome + ".json")
    json.dump(cfg, open(p, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    o = subprocess.run(["node", os.path.join(AQUI, "pacing_r27.mjs"), p, "--md", os.path.join(SAI, nome + ".md")], capture_output=True, text=True)
    R[nome] = json.loads(o.stdout.strip().splitlines()[-1])
    print(nome, cfg["jogo"])
    for perf, v in R[nome].items():
        print("   %-8s arvore %5.1f  edna %5.1f  coroas@11 %6d  @30 %6d  cota seguidas %.2f" % (perf, v["arvore"], v["edna"], v["c11"], v["c30"], v["seguidas"]))
json.dump(R, open(os.path.join(SAI, "resumo.json"), "w", encoding="utf-8"), indent=1)
