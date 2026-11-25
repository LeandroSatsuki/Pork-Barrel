"""Ícones PROVISÓRIOS dos nós novos da árvore r2 (D034), 32x32, no estilo dos atuais: paleta do jogo,
contorno escuro de 1 px, e as variantes _apagado e _silhueta calculadas como as do pixel.js.
Também gera cafeteira e lareira do escritório. Uso: python ui-proto/icones_arvore_r2.py"""
import json, os
from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
SAIDA = os.path.join(AQUI, "..", "game", "ui", "sprites")
PAL = {k: tuple(int(v[i:i + 2], 16) for i in (1, 3, 5)) for k, v in json.load(open(os.path.join(SAIDA, "paleta.json"))).items()}
K = PAL["K"]


class Ic:
    def __init__(s, w=32, h=32):
        s.w, s.h = w, h
        s.im = Image.new("RGBA", (w, h), (0, 0, 0, 0))

    def px(s, x, y, c):
        if 0 <= x < s.w and 0 <= y < s.h:
            s.im.putpixel((x, y), PAL[c] + (255,))

    def ret(s, x, y, w, h, c):
        for j in range(y, y + h):
            for i in range(x, x + w):
                s.px(i, j, c)

    def elipse(s, cx, cy, rx, ry, c):
        for j in range(-ry, ry + 1):
            for i in range(-rx, rx + 1):
                if (i * i) / max(rx * rx, 1) + (j * j) / max(ry * ry, 1) <= 1:
                    s.px(cx + i, cy + j, c)

    def linha(s, x0, y0, x1, y1, c):
        n = max(abs(x1 - x0), abs(y1 - y0), 1)
        for k in range(n + 1):
            s.px(round(x0 + (x1 - x0) * k / n), round(y0 + (y1 - y0) * k / n), c)

    def contorno(s):
        a = s.im.copy()
        for y in range(s.h):
            for x in range(s.w):
                if a.getpixel((x, y))[3]:
                    continue
                if any(0 <= x + dx < s.w and 0 <= y + dy < s.h and a.getpixel((x + dx, y + dy))[3] for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                    s.im.putpixel((x, y), K + (255,))

    def grava(s, nome, variantes=True):
        s.contorno()
        s.im.save(os.path.join(SAIDA, nome + ".png"))
        if not variantes:
            return
        ap = s.im.copy()
        si = s.im.copy()
        for y in range(s.h):
            for x in range(s.w):
                r, g, b, a = s.im.getpixel((x, y))
                if not a:
                    continue
                if (r, g, b) == K:
                    si.putpixel((x, y), (201, 168, 120, 255))
                    continue
                l = int(0.42 * (0.3 * r + 0.59 * g + 0.11 * b) + 50)
                ap.putpixel((x, y), (l, max(l - 15, 0), max(l - 18, 0), 255))
                si.putpixel((x, y), (226, 200, 152, 255))
        ap.save(os.path.join(SAIDA, nome + "_apagado.png"))
        si.save(os.path.join(SAIDA, nome + "_silhueta.png"))


def balde(fundo=True):
    i = Ic()
    for y in range(10, 27):
        m = (y - 10) // 4
        i.ret(8 + m, y, 16 - 2 * m, 1, "I" if y % 5 else "J")
    i.ret(8, 10, 16, 2, "i")
    i.linha(7, 11, 16, 3, "J"); i.linha(16, 3, 25, 11, "J")
    if fundo:
        i.ret(11, 14, 4, 4, "C"); i.ret(17, 15, 3, 3, "c")
    else:
        i.elipse(16, 24, 5, 2, "p"); i.elipse(16, 24, 3, 1, "x")
        for k in range(4):
            i.px(5 + k * 7, 28 + (k % 2), "y")
    return i


def carrinho():
    i = Ic()
    i.ret(5, 11, 19, 8, "O"); i.ret(5, 11, 19, 2, "o"); i.ret(5, 18, 19, 1, "D")
    i.linha(24, 15, 30, 9, "E"); i.linha(24, 17, 30, 11, "E")
    i.elipse(10, 23, 4, 4, "J"); i.elipse(10, 23, 2, 2, "I"); i.px(10, 23, "K")
    i.ret(19, 19, 2, 7, "E")
    i.ret(9, 7, 6, 4, "Y"); i.ret(10, 6, 4, 1, "y")
    return i


def fole():
    i = Ic()
    i.elipse(13, 17, 9, 7, "O"); i.elipse(13, 17, 7, 5, "o")
    for k in range(3):
        i.linha(6 + k * 4, 12, 6 + k * 4, 22, "D")
    i.ret(21, 15, 8, 3, "J"); i.ret(28, 14, 2, 5, "I")
    i.ret(2, 15, 4, 4, "E")
    i.px(30, 8, "Y"); i.px(29, 6, "r"); i.px(31, 5, "y")
    return i


def lupa():
    i = Ic()
    i.elipse(13, 12, 9, 9, "J"); i.elipse(13, 12, 7, 7, "b"); i.elipse(11, 10, 2, 2, "W")
    for k in range(9):
        i.ret(19 + k, 18 + k, 3, 3, "E")
    return i


def relogio():
    i = Ic()
    i.elipse(16, 17, 11, 11, "Y"); i.elipse(16, 17, 9, 9, "W")
    i.ret(14, 3, 4, 3, "Y"); i.ret(15, 1, 2, 2, "y")
    i.linha(16, 17, 16, 10, "K"); i.linha(16, 17, 21, 17, "K")
    for a, b in ((16, 9), (24, 17), (16, 25), (8, 17)):
        i.px(a, b, "J")
    return i


def cafe():
    i = Ic()
    i.ret(8, 13, 14, 14, "W"); i.ret(8, 17, 14, 4, "X"); i.ret(9, 12, 12, 2, "P")
    i.ret(22, 15, 4, 2, "W"); i.ret(25, 15, 2, 7, "W"); i.ret(22, 21, 4, 2, "W")
    i.ret(10, 12, 10, 1, "E")
    for k, x in enumerate((11, 15, 19)):
        i.px(x, 9 - k % 2, "I"); i.px(x + 1, 7 - k % 2, "I"); i.px(x, 5, "i")
    return i


def juninho():
    i = Ic()
    i.ret(9, 22, 14, 10, "W"); i.ret(15, 22, 2, 8, "X"); i.ret(10, 26, 4, 3, "b")
    i.elipse(16, 13, 7, 8, "s")
    i.ret(9, 5, 14, 4, "O"); i.ret(8, 7, 3, 4, "O")
    i.ret(12, 12, 2, 2, "K"); i.ret(18, 12, 2, 2, "K"); i.ret(13, 17, 6, 1, "K")
    i.ret(23, 17, 5, 7, "W"); i.ret(23, 19, 5, 2, "X")
    return i


def lareira():
    i = Ic()
    i.ret(3, 6, 26, 24, "D"); i.ret(3, 6, 26, 3, "G")
    for y in range(10, 30, 4):
        for x in range(3 + (y // 4 % 2) * 3, 29, 6):
            i.ret(x, y, 5, 3, "T")
    i.ret(9, 15, 14, 15, "K")
    i.elipse(16, 25, 5, 4, "Y"); i.elipse(16, 26, 3, 3, "y"); i.elipse(13, 27, 2, 2, "r"); i.elipse(19, 27, 2, 2, "r")
    return i


def cafeteira():
    i = Ic(24, 28)
    i.ret(6, 8, 12, 18, "J"); i.ret(6, 8, 12, 3, "I"); i.ret(8, 4, 8, 4, "J"); i.ret(10, 2, 4, 2, "K")
    i.ret(18, 11, 4, 2, "J"); i.ret(21, 11, 2, 8, "J")
    i.ret(9, 14, 6, 6, "X"); i.ret(11, 16, 2, 2, "y")
    i.px(9, 0, "i"); i.px(14, 1, "i")
    return i


balde().grava("balde")
balde(False).grava("balde_sem_fundo")
carrinho().grava("carrinho")
fole().grava("fole")
lupa().grava("lupa")
relogio().grava("relogio")
cafe().grava("cafe")
juninho().grava("juninho")
lareira().grava("lareira")
cafeteira().grava("cafeteira", False)
# lareira grande do escritório (2x, sem variantes)
g = lareira()
g.contorno()
g.im.resize((64, 64), Image.NEAREST).save(os.path.join(SAIDA, "lareira_escritorio.png"))
print("ícones ok")


# r13: cofrinho de porco (economias no escritório), 32x26
def cofrinho():
    i = Ic(34, 28)
    i.elipse(16, 15, 13, 9, "s"); i.elipse(17, 17, 10, 6, "S")
    i.ret(8, 22, 4, 5, "S"); i.ret(21, 22, 4, 5, "S")
    i.elipse(29, 14, 3, 3, "S"); i.px(28, 13, "T"); i.px(30, 13, "T")
    i.ret(9, 5, 4, 4, "s"); i.ret(10, 6, 2, 2, "T")
    i.ret(13, 7, 7, 2, "K")
    i.px(24, 11, "K")
    i.px(2, 13, "S"); i.px(1, 12, "S"); i.px(2, 11, "S")
    return i


cofrinho().grava("cofrinho", False)
print("cofrinho ok")
