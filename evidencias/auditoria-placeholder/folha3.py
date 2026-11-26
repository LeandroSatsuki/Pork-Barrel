"""Folha reduzida (3 colunas, 480 px) para visão geral. Uso: python folha3.py saida.png a.png ..."""
import sys
from PIL import Image, ImageDraw
out, arqs = sys.argv[1], sys.argv[2:]
W, H, C = 480, 270, 3
rows = (len(arqs) + C - 1) // C
f = Image.new("RGB", (W * C, (H + 12) * rows), "black")
d = ImageDraw.Draw(f)
for i, a in enumerate(arqs):
    im = Image.open(a).convert("RGB").resize((W, H), Image.LANCZOS)
    x, y = (i % C) * W, (i // C) * (H + 12)
    d.text((x + 2, y), a, fill="white")
    f.paste(im, (x, y + 12))
f.save(out)
