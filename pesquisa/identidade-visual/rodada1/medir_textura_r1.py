"""Rodada 1 (D054): mesma medida de ../medir_textura.py, mas sobre os PNG que forem passados (antes e depois).
Uso: py -3.12 medir_textura_r1.py nome=caminho.png ..."""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from medir import lab  # noqa: E402

print("| Textura | px | L* medio | L* p5-p95 (faixa) | dL vizinho | C* medio |")
print("|---|---|---|---|---|---|")
for arg in sys.argv[1:]:
    nome, p = arg.split("=", 1)
    im = Image.open(p).convert("RGBA")
    a = np.asarray(im).astype(float)
    m = a[..., 3] > 128
    L = lab(a[..., :3])
    Lm = L[m]
    C = np.hypot(Lm[:, 1], Lm[:, 2])
    d = np.abs(np.diff(L[..., 0], axis=1))[m[:, 1:] & m[:, :-1]]
    p5, p95 = np.percentile(Lm[:, 0], [5, 95])
    print(f"| {nome} | {im.size[0]}x{im.size[1]} | {Lm[:,0].mean():.0f} | {p5:.0f}-{p95:.0f} ({p95-p5:.0f}) | {d.mean():.2f} | {C.mean():.0f} |")
