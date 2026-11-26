"""Porto r1: prepara as capturas montadas para o medir.py (D054) e roda a medida.
O lineup grava 1600 x 800; o medir.py foi calibrado em 640 x 360. Aqui cada montado_verao_*.png e recortada em 16:9 no
centro e reduzida a 640 x 360 por amostragem de ponto (NEAREST, como um render de baixa resolucao), em medidas/.
Depois chama pesquisa/identidade-visual/medir.py --dir medidas (grava metricas.md, metricas.json e paletas/).
As caixas do HUD que o medir.py desconta continuam descontadas (nao ha HUD aqui: so tiram 3 cantos do alto).
Uso: python medir_cenas.py
"""
import glob
import os
import subprocess
import sys

from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.abspath(os.path.join(AQUI, "..", "..", "..", ".."))
OUT = os.path.join(AQUI, "medidas")
os.makedirs(os.path.join(OUT, "paletas"), exist_ok=True)
nomes = []
for f in sorted(glob.glob(os.path.join(AQUI, "montado_verao_*.png"))):
    im = Image.open(f).convert("RGB")
    w, h = im.size
    lw = int(round(h * 16 / 9))
    x0 = (w - lw) // 2
    im = im.crop((x0, 0, x0 + lw, h)).resize((640, 360), Image.NEAREST)
    nome = os.path.basename(f)[:-4]
    im.save(os.path.join(OUT, nome + ".png"))
    nomes.append(nome)
subprocess.run([sys.executable, os.path.join(RAIZ, "pesquisa", "identidade-visual", "medir.py"), "--dir", OUT] + nomes, check=True)
