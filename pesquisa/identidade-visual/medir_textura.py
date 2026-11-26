"""Mede o contraste interno das texturas de parede e piso de cada cenario (o que vira "chiado" na tela).
Uso: python medir_textura.py  (le os PNG em game/assets/modelos; nao escreve nada em game/)"""
import os
import numpy as np
from PIL import Image
from medir import lab

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "game", "assets", "modelos")
TEX = {
    "forja parede": "kit/parede_2x3_0.png", "forja piso": "kit/piso_2x2_0.png", "forja teto": "kit/teto_2x2_0.png",
    "moinho parede baixa": "moinho/kit/parede_2x3_0.png", "moinho parede alta": "moinho/r2/parede_alta_0.png",
    "moinho piso": "moinho/kit/piso_2x2_0.png", "moinho teto": "moinho/kit/teto_2x2_0.png",
    "torre parede": "torre/parede_curva_0.png", "torre piso": "torre/piso_terreo_lajota.png", "torre poco": "torre/poco_0.png",
}
print("| Textura | px | L* medio | L* p5-p95 (faixa) | dL vizinho | C* medio | matiz medio |")
print("|---|---|---|---|---|---|---|")
for nome, rel in TEX.items():
    p = os.path.join(RAIZ, rel)
    if not os.path.exists(p):
        print(f"| {nome} | (sem arquivo {rel}) |||||"); continue
    im = Image.open(p).convert("RGBA")
    a = np.asarray(im).astype(float)
    m = a[..., 3] > 128
    L = lab(a[..., :3])
    Lm = L[m]
    C = np.hypot(Lm[:, 1], Lm[:, 2])
    h = (np.degrees(np.arctan2(Lm[:, 2].mean(), Lm[:, 1].mean())) + 360) % 360
    d = np.abs(np.diff(L[..., 0], axis=1))[m[:, 1:] & m[:, :-1]]
    p5, p95 = np.percentile(Lm[:, 0], [5, 95])
    print(f"| {nome} | {im.size[0]}x{im.size[1]} | {Lm[:,0].mean():.0f} | {p5:.0f}-{p95:.0f} ({p95-p5:.0f}) | {d.mean():.2f} | {C.mean():.0f} | {h:.0f} (Lab) |")
