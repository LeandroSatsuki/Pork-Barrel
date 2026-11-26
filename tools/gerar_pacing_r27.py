"""r27: gera as configs do pacing_r27.mjs (antes = r26, uma moeda; depois = coroas + horas) e roda."""
import json, os, subprocess, sys
AQUI = os.path.dirname(os.path.abspath(__file__))
SAI = os.path.join(AQUI, "..", "evidencias", "pacing-r27")
ARV = [["lupa", 200, 1.02], ["culpar_gato", 300, 1.04], ["relogio_bolso", 450, 1.04], ["letra_dourada", 600, 1.05], ["carimbo_ouro", 800, 1.04], ["contrato_duplo", 1100, 1.10]], \
      [["cafe", 150, 1.02], ["rato", 300, 1.03], ["juninho", 450, 1.03], ["corvo", 600, 1.02], ["primo", 750, 1.04], ["lareira", 1000, 1.03]]
EDNA = [("balde", 150, 1.04, None), ("balde_1", 300, 1.02, "balde"), ("balde_2", 500, 1.02, "balde_1"), ("carrinho", 350, 1.03, None),
        ("carrinho_1", 450, 1.01, "carrinho"), ("carrinho_2", 650, 1.01, "carrinho_1"), ("esfregao_1", 300, 1.04, None), ("esfregao_2", 600, 1.03, "esfregao_1"),
        ("martelo_1", 350, 1.03, None), ("martelo_2", 650, 1.02, "martelo_1"), ("fole_1", 300, 1.02, None), ("fole_2", 550, 1.02, "fole_1")]
HORAS = float(sys.argv[1]) if len(sys.argv) > 1 else 0.03   # horas por coroa do preço antigo
TETO = int(sys.argv[2]) if len(sys.argv) > 2 else 15
COTA = float(sys.argv[3]) if len(sys.argv) > 3 else 0.65


def ups(moeda_arv, k):
    u = []
    for ramo in ARV:
        for i, (n, c, g) in enumerate(ramo):
            d = {"id": n, "custo": max(1, round(c * k)) if moeda_arv == "horas" else c, "ganho": g, "moeda": moeda_arv}
            if i:
                d["requer"] = [ramo[i - 1][0]]
            u.append(d)
    for n, c, g, r in EDNA:
        d = {"id": "edna_" + n, "custo": c, "ganho": g, "moeda": "coroas"}
        if r:
            d["requer"] = ["edna_" + r]
        u.append(d)
    return u


base = {"comissao_base": 700, "variacao": 0.25, "pedido_semana": 3 * 590, "cota_sobe": 0.15,
        "areas": [{"id": "forja", "ganho": 1.0}, {"id": "moinho", "ganho": 1.04}, {"id": "torre", "ganho": 1.05}],
        "horas_por_s": 0.5, "horas_teto": TETO,
        # robô r26 = o rápido: pressa média 15 coroas, laudo limpo em 17 de 27, sobra ~30 s; o mediano: 55% da comissão
        "jogadores": {"rapido": {"habilidade": 1.0, "pressa_coroas": 15, "limpo": 0.65, "sobra": 30, "metas_h": 11},
                      "mediano": {"habilidade": 0.55, "pressa_coroas": 3, "limpo": 0.3, "sobra": 15, "metas_h": 6}}}
antes = dict(base, jogo="r26: árvore e Edna em coroas; pressa em coroas", cota_frac=0.65, pressa_coroas=True, upgrades=ups("coroas", 1),
             jogadores={k: dict(v, limpo=0, metas_h=0) for k, v in base["jogadores"].items()})
depois = dict(base, jogo="r27: Edna em coroas; Plano de Carreira em horas (%.3f h por coroa antiga; teto %d h/turno; cota %.2f)" % (HORAS, TETO, COTA),
              cota_frac=COTA, pressa_coroas=False, upgrades=ups("horas", HORAS))
os.makedirs(SAI, exist_ok=True)
for nome, cfg in [("antes", antes), ("depois", depois)]:
    p = os.path.join(SAI, nome + ".json")
    json.dump(cfg, open(p, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    o = subprocess.run(["node", os.path.join(AQUI, "pacing_r27.mjs"), p, "--md", os.path.join(SAI, nome + ".md")], capture_output=True, text=True)
    print(nome, o.stdout.strip().splitlines()[-1], o.stderr[-300:])
print("arvore em horas:", sum(max(1, round(c * HORAS)) for r in ARV for _, c, _ in r), [(n, max(1, round(c * HORAS))) for r in ARV for n, c, _ in r])
