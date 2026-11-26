# r23b (D050): o português do jogo sem acentos e sem cedilha (a Press Start 2P não tem esses glifos).
# Troca só o 2º texto dos pares [EN, PT] em scripts/txt.gd e nos JSON de dados/. O inglês não muda.
import json, re, sys, os
MAPA = str.maketrans("çãáàâéêíõóôúÇÃÁÀÂÉÊÍÕÓÔÚüÜ", "caaaaeeiooouCAAAAEEIOOOUuU")
def sem(s): return s.translate(MAPA)
raiz = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
n = 0
# txt.gd
p = os.path.join(raiz, "scripts", "txt.gd")
s = open(p, encoding="utf-8").read()
BS = chr(92)
LIT = '"(?:[^"' + BS + BS + ']|' + BS + BS + '.)*"'
par = re.compile(BS + '[(' + BS + 's*)(' + LIT + ')(' + BS + 's*,' + BS + 's*)(' + LIT + ')(' + BS + 's*)' + BS + ']', re.S)
def troca(m):
    global n
    novo = sem(m.group(4))
    if novo != m.group(4): n += 1
    return "[" + m.group(1) + m.group(2) + m.group(3) + novo + m.group(5) + "]"
s2 = par.sub(troca, s)
s2 = s2.replace('"Fonts: Jersey 10 (Sarah Cadigan-Fried) and Pixelify Sans (Stefie Justprince), SIL Open Font License 1.1.', '"Font: Press Start 2P — The Press Start 2P Project Authors (SIL OFL 1.1).')
s2 = s2.replace('"Fontes: Jersey 10 (Sarah Cadigan-Fried) e Pixelify Sans (Stefie Justprince), SIL Open Font License 1.1.', '"Fonte: Press Start 2P — The Press Start 2P Project Authors (SIL OFL 1.1).')
open(p, "w", encoding="utf-8").write(s2)
# JSON
def anda(x):
    global n
    if isinstance(x, dict):
        return {k: (v if k.startswith("_") else anda(v)) for k, v in x.items()}
    if isinstance(x, list):
        if len(x) == 2 and all(isinstance(i, str) for i in x):
            if sem(x[1]) != x[1]: n += 1
            return [x[0], sem(x[1])]
        return [anda(i) for i in x]
    return x
for f in ["narrativa.json", "capitulos.json"]:
    p = os.path.join(raiz, "dados", f)
    d = json.load(open(p, encoding="utf-8"))
    json.dump(anda(d), open(p, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("textos trocados:", n)
