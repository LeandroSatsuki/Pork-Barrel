"""Rodada 1 de identidade visual (D054): mede antes x depois com as mesmas funcoes de ../medir.py.
Uso: py -3.12 medir_rodada1.py img1.png img2.png ...   (redimensiona para 640x360 numa copia temporaria)
Imprime: matiz dominante, arco 90, quente/frio, L* p50, calmos/agitados, chiado, massas/textura e a maior cor unica."""
import os
import sys
import tempfile

from PIL import Image

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from medir import medir  # noqa: E402

print("| Imagem | arco 90 % | quente/frio % | L* p50 | calmos/agitados % | chiado | massas/textura | maior cor % |")
print("|---|---|---|---|---|---|---|---|")
for caminho in sys.argv[1:]:
    with tempfile.TemporaryDirectory() as d:
        tmp = os.path.join(d, "x.png")
        Image.open(caminho).convert("RGB").resize((640, 360), Image.NEAREST).save(tmp)
        r = medir(tmp)
    print(f"| {os.path.basename(caminho)} | {r['matiz_arco90_pct']} | {r['quente_pct']}/{r['frio_pct']} | {r['L_p50']} | "
          f"{r['blocos_calmos_pct']}/{r['blocos_agitados_pct']} | {r['chiado']} | {r['massas_sobre_textura']} | {r['maior_cor_pct']} |")
