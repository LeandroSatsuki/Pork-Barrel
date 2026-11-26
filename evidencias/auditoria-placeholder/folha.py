"""Junta capturas numa folha de contato (2 colunas, 640 px cada) com o nome em cima. Uso: python folha.py saida.png a.png b.png ..."""
import sys
from PIL import Image, ImageDraw
out, arqs = sys.argv[1], sys.argv[2:]
cols = 2
ims = [Image.open(a).convert("RGB") for a in arqs]
w, h = ims[0].size
rows = (len(ims) + cols - 1) // cols
f = Image.new("RGB", (w * cols, (h + 14) * rows), "black")
d = ImageDraw.Draw(f)
for i, im in enumerate(ims):
    x, y = (i % cols) * w, (i // cols) * (h + 14)
    d.text((x + 3, y + 1), arqs[i], fill="white")
    f.paste(im, (x, y + 14))
f.save(out)
