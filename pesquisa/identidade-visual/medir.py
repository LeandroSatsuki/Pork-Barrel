"""Mede a identidade de cor de cada captura (Pork Barrel, D054).

Uso: python medir.py [nome ...]  -> le capturas.json, escreve metricas.json, metricas.md e paletas/<nome>.png

Mede, fora das caixas do HUD:
- cores dominantes (k-means em CIELAB, k=6) com % de area;
- distribuicao de matiz: maior arco de 30 graus, arco de 90, quente x frio, acento fora do dominante;
- faixa de valor: L* p5/p50/p95 e % escuro/medio/claro;
- saturacao: S medio do HSV e C* medio;
- descanso x detalhe: desvio de L* por bloco de 16 px (blocos calmos), diferenca de L* entre pixels vizinhos (chiado)
  e massas/textura (variacao de L* ENTRE blocos dividida pela variacao DENTRO dos blocos; abaixo de 1 a textura
  fala mais alto que as massas: e o "embaralha").
"""
import colorsys
import json
import os
import sys

import numpy as np
from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
CAPS = AQUI   # r26: --dir <pasta> mede as capturas de outra pasta (e grava metricas e paletas lá)
HUD = [(0, 0, 90, 46), (270, 0, 368, 44), (552, 0, 640, 46)]  # caixas do HUD em 640x360 (x0, y0, x1, y1)


def lab(rgb):
    c = rgb / 255.0
    c = np.where(c > 0.04045, ((c + 0.055) / 1.055) ** 2.4, c / 12.92)
    m = np.array([[0.4124, 0.3576, 0.1805], [0.2126, 0.7152, 0.0722], [0.0193, 0.1192, 0.9505]])
    xyz = c @ m.T / np.array([0.95047, 1.0, 1.08883])
    f = np.where(xyz > 0.008856, np.cbrt(xyz), 7.787 * xyz + 16 / 116)
    return np.stack([116 * f[..., 1] - 16, 500 * (f[..., 0] - f[..., 1]), 200 * (f[..., 1] - f[..., 2])], -1)


def hsv(rgb):
    c = rgb / 255.0
    mx, mn = c.max(-1), c.min(-1)
    d = mx - mn
    s = np.where(mx > 0, d / np.maximum(mx, 1e-9), 0)
    r, g, b = c[..., 0], c[..., 1], c[..., 2]
    dd = np.maximum(d, 1e-9)
    h = np.where(mx == r, ((g - b) / dd) % 6, np.where(mx == g, (b - r) / dd + 2, (r - g) / dd + 4)) * 60
    return np.where(d > 0, h, 0), s, mx


def kmeans(x, k=6, it=25, seed=3):
    rng = np.random.default_rng(seed)
    c = x[rng.choice(len(x), k, replace=False)].copy()
    a = np.zeros(len(x), int)
    for _ in range(it):
        d = ((x[:, None, :] - c[None]) ** 2).sum(-1)
        a = d.argmin(1)
        for i in range(k):
            if (a == i).any():
                c[i] = x[a == i].mean(0)
    return c, a


NOMES = [(15, "vermelho"), (45, "laranja"), (70, "amarelo"), (160, "verde"), (200, "ciano"), (260, "azul"),
         (300, "violeta"), (345, "magenta"), (361, "vermelho")]


def nome_matiz(h):
    for lim, n in NOMES:
        if h < lim:
            return n
    return "?"


def medir(caminho):
    im = np.asarray(Image.open(caminho).convert("RGB")).astype(np.float64)
    alt, larg, _ = im.shape
    m = np.ones((alt, larg), bool)
    for x0, y0, x1, y1 in HUD:
        m[y0:y1, x0:x1] = False
    px = im[m]
    L = lab(px)
    h, s, _v = hsv(px)
    C = np.hypot(L[:, 1], L[:, 2])

    # cores dominantes
    _cen, a = kmeans(L, 6)
    dom = []
    for i in range(6):
        sel = a == i
        if not sel.any():
            continue
        rgb = px[sel].mean(0)
        hh = colorsys.rgb_to_hsv(*(rgb / 255))[0] * 360
        dom.append({"hex": "#%02x%02x%02x" % tuple(int(round(t)) for t in rgb), "area": round(100 * sel.mean(), 1),
                    "L": round(float(L[sel, 0].mean()), 1), "C": round(float(C[sel].mean()), 1), "matiz": round(hh)})
    dom.sort(key=lambda d: -d["area"])

    # matiz: so pixel com cor de verdade (C* > 8 e L* entre 8 e 95)
    crom = (C > 8) & (L[:, 0] > 8) & (L[:, 0] < 95)
    hist = np.bincount(h[crom].astype(int) % 360, minlength=360).astype(float)
    tot = max(hist.sum(), 1)
    jan = np.array([np.roll(hist, -i)[:30].sum() for i in range(360)])
    centro = (int(jan.argmax()) + 15) % 360

    def arco(c, meia):
        return hist[[(int(c) + k) % 360 for k in range(-meia, meia)]].sum() / tot

    quente = hist[list(range(0, 90)) + list(range(330, 360))].sum() / tot
    frio = hist[150:300].sum() / tot
    # acento: matiz a mais de 90 graus do dominante E saturado (C* > 25) E visivel (L* > 20), sobre TODA a area
    hd = np.abs(((h - centro + 180) % 360) - 180)
    acento = float(((hd > 90) & (C > 25) & (L[:, 0] > 20)).mean())

    p5, p50, p95 = np.percentile(L[:, 0], [5, 50, 95])

    # descanso x detalhe
    lim = np.zeros((alt, larg))
    lim[m] = L[:, 0]
    desv = []
    for y in range(0, alt - 15, 16):
        for x in range(0, larg - 15, 16):
            if m[y:y + 16, x:x + 16].all():
                desv.append(lim[y:y + 16, x:x + 16].std())
    desv = np.array(desv)
    # "apertar os olhos": quanto o valor varia ENTRE blocos (massas) contra DENTRO dos blocos (textura)
    medias = [lim[y:y + 16, x:x + 16].mean() for y in range(0, alt - 15, 16) for x in range(0, larg - 15, 16)
              if m[y:y + 16, x:x + 16].all()]
    massas = float(np.std(medias) / max(desv.mean(), 1e-6))
    # foco: os 2% de pixels mais claros cabem numa janela de 128x96 (5% da tela)? 1.0 = um foco so; ~0.05 = espalhado
    claro = np.zeros((alt, larg))
    claro[m] = (L[:, 0] >= np.percentile(L[:, 0], 98)).astype(float)
    ii = np.pad(claro.cumsum(0).cumsum(1), ((1, 0), (1, 0)))
    jan_f = ii[96:, 128:] - ii[:-96, 128:] - ii[96:, :-128] + ii[:-96, :-128]
    foco = float(jan_f.max() / max(claro.sum(), 1))
    dl = np.abs(np.diff(lim, axis=1))[m[:, 1:] & m[:, :-1]]

    return {
        "dominantes": dom,
        "matiz_arco30_centro": centro, "matiz_arco30_nome": nome_matiz(centro),
        "matiz_arco30_pct": round(100 * jan.max() / tot, 1), "matiz_arco90_pct": round(100 * arco(centro, 45), 1),
        "cromatico_pct": round(100 * crom.mean(), 1),
        "quente_pct": round(100 * quente, 1), "frio_pct": round(100 * frio, 1),
        "acento_pct_area": round(100 * acento, 1),
        "L_p5": round(float(p5), 1), "L_p50": round(float(p50), 1), "L_p95": round(float(p95), 1),
        "L_faixa": round(float(p95 - p5), 1),
        "escuro_pct": round(100 * float((L[:, 0] < 25).mean()), 1),
        "medio_pct": round(100 * float(((L[:, 0] >= 25) & (L[:, 0] < 60)).mean()), 1),
        "claro_pct": round(100 * float((L[:, 0] >= 60).mean()), 1),
        "S_medio": round(float(s.mean()), 3), "C_medio": round(float(C.mean()), 1),
        "bloco16_desvio_L": round(float(desv.mean()), 2),
        "blocos_calmos_pct": round(100 * float((desv < 2.5).mean()), 1),
        "blocos_agitados_pct": round(100 * float((desv > 8).mean()), 1),
        "chiado": round(float(dl.mean()), 2),
        "massas_sobre_textura": round(massas, 2), "foco_concentracao": round(foco, 2),
        "maior_cor_pct": dom[0]["area"],
    }


def paleta_png(nome, r):
    os.makedirs(os.path.join(CAPS, "paletas"), exist_ok=True)
    out = Image.new("RGB", (640, 400))
    out.paste(Image.open(os.path.join(CAPS, nome + ".png")).convert("RGB"), (0, 0))
    x = 0
    for d in r["dominantes"]:
        w = max(int(round(640 * d["area"] / 100)), 1)
        out.paste(Image.new("RGB", (w, 40), d["hex"]), (x, 360))
        x += w
    out.save(os.path.join(CAPS, "paletas", nome + ".png"))


if __name__ == "__main__":
    args = sys.argv[1:]
    if "--dir" in args:
        i = args.index("--dir")
        CAPS = os.path.abspath(args[i + 1])
        args = args[:i] + args[i + 2:]
    nomes = args or [n for n in json.load(open(os.path.join(AQUI, "capturas.json"))).keys() if os.path.exists(os.path.join(CAPS, n + ".png"))]
    R = {}
    for n in nomes:
        R[n] = medir(os.path.join(CAPS, n + ".png"))
        paleta_png(n, R[n])
    json.dump(R, open(os.path.join(CAPS, "metricas.json"), "w"), indent=1)
    with open(os.path.join(CAPS, "metricas.md"), "w", encoding="utf-8") as f:
        f.write("| Captura | Matiz dominante | % arco 30 | % arco 90 | Quente/Frio % | Acento % area | L* p5/p50/p95 | "
                "Escuro/Medio/Claro % | S | C* | Calmos % | Agitados % | Chiado | Massas/textura |\n|---|---|---|---|---|---|---|---|---|---|---|---|---|---|\n")
        for n, r in R.items():
            f.write(f"| {n} | {r['matiz_arco30_nome']} {r['matiz_arco30_centro']} | {r['matiz_arco30_pct']} | "
                    f"{r['matiz_arco90_pct']} | {r['quente_pct']}/{r['frio_pct']} | {r['acento_pct_area']} | "
                    f"{r['L_p5']}/{r['L_p50']}/{r['L_p95']} | {r['escuro_pct']}/{r['medio_pct']}/{r['claro_pct']} | "
                    f"{r['S_medio']} | {r['C_medio']} | {r['blocos_calmos_pct']} | {r['blocos_agitados_pct']} | {r['chiado']} | {r['massas_sobre_textura']} |\n")
        f.write("\n## Dominantes (k=6, CIELAB)\n")
        for n, r in R.items():
            f.write(f"- **{n}:** " + " · ".join(
                f"{d['hex']} {d['area']}% (L{d['L']:.0f} C{d['C']:.0f} h{d['matiz']})" for d in r["dominantes"]) + "\n")
    print(open(os.path.join(CAPS, "metricas.md"), encoding="utf-8").read())
