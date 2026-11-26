"""Junta antes | depois numa imagem so, com legenda. Uso: py -3.12 lado_a_lado.py saida.png antes.png depois.png "legenda"."""
import sys
from PIL import Image, ImageDraw
out, a, b = sys.argv[1:4]
leg = sys.argv[4] if len(sys.argv) > 4 else ""
A, B = Image.open(a).convert("RGB"), Image.open(b).convert("RGB")
h = 360
A = A.resize((int(A.width * h / A.height), h), Image.NEAREST)
B = B.resize((int(B.width * h / B.height), h), Image.NEAREST)
im = Image.new("RGB", (A.width + B.width + 8, h + 28), (16, 16, 20))
im.paste(A, (0, 28)); im.paste(B, (A.width + 8, 28))
d = ImageDraw.Draw(im)
d.text((6, 8), "ANTES", fill=(230, 230, 230)); d.text((A.width + 14, 8), "DEPOIS   " + leg, fill=(230, 230, 230))
im.save(out)
