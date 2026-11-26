"""Gera color_script.png: a faixa de cor dos 5 cenarios (predominante 60 / subordinada 30 / acento 10 + chip da prova)."""
from PIL import Image, ImageDraw

FICHAS = [  # nome, sombra, predominante, subordinada, contratemperatura, acento, prova
    ("FORJA  noite de fogo",       "#1a0e18", "#62283a", "#5c3438", "#5a5468", "#ff7a14", "#78c620"),
    ("MOINHO  manha de farinha",   "#5a3c30", "#b08a62", "#c6bea8", "#3a7e88", "#3a5a8a", "#f4f0e6"),
    ("TORRE  noite de lua",        "#0c0e1a", "#28324e", "#3a4866", "#8a2c32", "#d0aa48", "#3cd8d8"),
    ("PORTO  tarde de maresia",    "#16323c", "#3a7e88", "#625a59", "#b4aa98", "#d24030", "#8e1e3a"),
    ("MANSAO  noite de gala",      "#10281e", "#2c5a40", "#52302c", "#34508a", "#d89a2a", "#8e1e3a"),
]
W, H = 960, 96
im = Image.new("RGB", (W, H * len(FICHAS)), "#101010")
d = ImageDraw.Draw(im)
for i, (nome, som, pre, sub, contra, ace, prova) in enumerate(FICHAS):
    y = i * H
    x = 0
    for cor, frac in ((som, 0.15), (pre, 0.45), (sub, 0.25), (contra, 0.08), (ace, 0.05)):
        w = int(W * frac)
        d.rectangle([x, y, x + w, y + H - 4], fill=cor)
        x += w
    d.rectangle([x, y, W, y + H - 4], fill="#101010")
    d.rectangle([x + 6, y + 30, W - 6, y + H - 34], fill=prova)   # chip da prova (tem de saltar sobre todo o resto)
    d.text((8, y + 6), nome, fill="#ffffff")
    d.text((8, y + H - 20), "sombra 15 | predominante 45 | subordinada 25 | contratemperatura 8 | acento 5 | chip = prova", fill="#dddddd")
im.save(__file__.replace("color_script.py", "color_script.png"))
