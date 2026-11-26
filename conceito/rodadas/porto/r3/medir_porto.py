"""Porto r1: mede as texturas do lote contra as regras I6 (arquitetura: contraste de vizinho <= 2,5 e faixa de L* <= 40),
I8 (prova x ficha) e os pares de cor do conceito (lama x agua, agua do Porto x agua do Moinho).
Usa lab() de pesquisa/identidade-visual/medir.py. Le os PNG embutidos nos GLB de game/assets/modelos/porto.
Uso: python medir_porto.py   (imprime a tabela em Markdown; nao escreve nada em game/)
"""
import io
import json
import os
import struct
import sys

import numpy as np
from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.abspath(os.path.join(AQUI, "..", "..", "..", ".."))
sys.path.insert(0, os.path.join(RAIZ, "pesquisa", "identidade-visual"))
from medir import lab  # noqa: E402

PORTO = os.path.join(RAIZ, "game", "assets", "modelos", "porto")
ARQ = ("vao_carga", "varanda", "carreira", "cais", "baixio", "parede_2x3", "parede_janela_2x3", "parede_portao_2x3", "telhado_agua",
       "tesoura", "trapiche", "prancha", "coca_conves", "piso_tabua_2x2", "calcada_2x2")


def imagens(glb):
    data = open(glb, "rb").read()
    n = struct.unpack_from("<I", data, 12)[0]
    doc = json.loads(data[20:20 + n])
    bin0 = 20 + n + 8
    for im in doc.get("images", []):
        v = doc["bufferViews"][im["bufferView"]]
        raw = data[bin0 + v.get("byteOffset", 0): bin0 + v.get("byteOffset", 0) + v["byteLength"]]
        yield im.get("name", "tex"), Image.open(io.BytesIO(raw)).convert("RGBA")


def mede(im):
    a = np.asarray(im).astype(float)
    m = a[..., 3] > 128
    L = lab(a[..., :3])
    Lm = L[m]
    C = np.hypot(Lm[:, 1], Lm[:, 2])
    d = np.abs(np.diff(L[..., 0], axis=1))[m[:, 1:] & m[:, :-1]]
    p5, p95 = np.percentile(Lm[:, 0], [5, 95])
    h = (np.degrees(np.arctan2(Lm[:, 2].mean(), Lm[:, 1].mean())) + 360) % 360
    return dict(px=f"{im.size[0]}x{im.size[1]}", L=Lm[:, 0].mean(), p5=p5, p95=p95, dv=d.mean(), C=C.mean(), h=h)


def cor(hexa):
    rgb = np.array([[int(hexa[i:i + 2], 16) for i in (1, 3, 5)]], float)
    L, a, b = lab(rgb)[0]
    return L, np.hypot(a, b), (np.degrees(np.arctan2(b, a)) + 360) % 360


def main():
    print("## Texturas (PNG, sem luz)\n")
    print("| Textura | px | L* medio | L* p5-p95 (faixa) | dL vizinho | C* medio | I6 |")
    print("|---|---|---|---|---|---|---|")
    for f in sorted(os.listdir(PORTO)):
        if not f.endswith(".glb"):
            continue
        for nome, im in imagens(os.path.join(PORTO, f)):
            r = mede(im)
            arq = f[:-4] in ARQ
            ok = ("passa" if r["dv"] <= 2.5 and r["p95"] - r["p5"] <= 40 else "FALHA") if arq else "objeto"
            print(f"| {f[:-4]} ({nome}) | {r['px']} | {r['L']:.0f} | {r['p5']:.0f}-{r['p95']:.0f} ({r['p95'] - r['p5']:.0f}) | "
                  f"{r['dv']:.2f} | {r['C']:.0f} | {ok} |")
    for sub, nomes in (("agua", ("agua_mar.png", "agua_raso.png")), ("fundo", ("ceu_porto.png",))):
        for n in nomes:
            p = os.path.join(PORTO, sub, n)
            if os.path.exists(p):
                r = mede(Image.open(p).convert("RGBA"))
                print(f"| {sub}/{n} | {r['px']} | {r['L']:.0f} | {r['p5']:.0f}-{r['p95']:.0f} ({r['p95'] - r['p5']:.0f}) | {r['dv']:.2f} | "
                      f"{r['C']:.0f} | — |")
    moinho = os.path.join(RAIZ, "game", "assets", "modelos", "moinho")
    agua_m = None
    for raiz, _d, fs in os.walk(moinho):
        for f in fs:
            if f.startswith("agua") and f.endswith(".png"):
                agua_m = os.path.join(raiz, f)
    print("\n## Pares de cor (hex da paleta, sem luz)\n")
    print("| Par | A (L*, C*, h) | B (L*, C*, h) | dL* | d matiz | Regra | |")
    print("|---|---|---|---|---|---|---|")

    def par(nome, a, b, regra, teste):
        La, Ca, ha = cor(a)
        Lb, Cb, hb = cor(b)
        dh = abs((ha - hb + 180) % 360 - 180)
        print(f"| {nome} | {a} ({La:.0f}, {Ca:.0f}, {ha:.0f}) | {b} ({Lb:.0f}, {Cb:.0f}, {hb:.0f}) | {abs(La - Lb):.0f} | {dh:.0f} | {regra} | "
              f"{'passa' if teste(abs(La - Lb), dh) else 'FALHA'} |")
    par("lama x canal fundo (baixa)", "#a6a898", "#144876", "dL* >= 25 (porto_lama_legivel)", lambda dl, dh: dl >= 25)
    par("lama x mar raso", "#a6a898", "#40ac8c", "dL* >= 25", lambda dl, dh: dl >= 25)
    par("mar do Porto x canal do Moinho", "#144876", "#3a7e88", "dL* ou matiz >= 25 (porto_agua_x_moinho)", lambda dl, dh: dl >= 25 or dh >= 25)
    par("vinho (prova) x verde-mar", "#8e1e3a", "#2c7c88", ">= 90 graus ou dL* >= 30 (I8)", lambda dl, dh: dh >= 90 or dl >= 30)
    # o piso de tabua de sal quase nao tem croma (C* 3): contra ele o matiz nao mede nada; a mancha separa por croma.
    # A I8 passa pela 1a clausula (matiz contra o predominante, linha de cima); aqui a 2a clausula (dL* >= 30) fica registrada.
    par("vinho (prova) x tabua de sal, so a 2a clausula da I8", "#8e1e3a", "#aa926e", "dL* >= 30 (a 1a clausula ja passou)",
        lambda dl, dh: dl >= 30)
    par("vinho (prova) x vermelho de boia", "#8e1e3a", "#d24030", "dL* >= 25 ou matiz >= 60 (porto_cores_prova)", lambda dl, dh: dl >= 25 or dh >= 60)
    par("vinho novo (vinho_porto) x vermelho de boia", "#5e1438", "#d24030", "dL* >= 25 ou matiz >= 60 (porto_cores_prova)", lambda dl, dh: dl >= 25 or dh >= 60)
    par("vinho novo x piso de tabua", "#5e1438", "#aa926e", "dL* >= 30", lambda dl, dh: dl >= 30)
    par("mar raso do Porto x canal do Moinho", "#40ac8c", "#3a7e88", "dL* ou matiz >= 25", lambda dl, dh: dl >= 25 or dh >= 25)
    par("vermelho de boia x verde-mar", "#d24030", "#2c7c88", "foco: >= 90 graus (I5)", lambda dl, dh: dh >= 90)
    par("caixote x tabua de sal (piso)", "#684e36", "#aa926e", "objeto x fundo: dL* >= 25 (X-008)", lambda dl, dh: dl >= 25)
    par("preto-breu (marca) x caixote", "#12121a", "#684e36", "dL* >= 30", lambda dl, dh: dl >= 30)
    if agua_m:
        r = mede(Image.open(agua_m).convert("RGBA"))
        rp = mede(Image.open(os.path.join(PORTO, "agua", "agua_mar.png")).convert("RGBA"))
        print(f"\nAgua do Moinho ({os.path.relpath(agua_m, RAIZ)}): L* {r['L']:.0f}, C* {r['C']:.0f}, matiz {r['h']:.0f}. "
              f"Agua do Porto (agua_mar.png): L* {rp['L']:.0f}, C* {rp['C']:.0f}, matiz {rp['h']:.0f}. "
              f"dL* = {abs(r['L'] - rp['L']):.0f}.")


if __name__ == "__main__":
    main()
