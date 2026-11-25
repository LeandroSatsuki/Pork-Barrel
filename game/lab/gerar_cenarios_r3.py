"""Gera os cenários r3 do LabProbe (tools/godot-lab) para o Frame & Deny.

Blocos de passos por ação (entrada real de mouse e teclado). O "limpa tudo" usa a contagem
de provas que o jogo imprime (linha CONTAGEM) para cada seed.
Uso: python lab/gerar_cenarios_r3.py   (grava em lab/scenarios/r3_*.json)
"""
import json, os

AQUI = os.path.dirname(os.path.abspath(__file__))
SAIDA = os.path.join(AQUI, "scenarios")


def esfregar():
    return [{"log": "esfregar"}, {"goto": "perto:mancha", "timeout": 6}, {"aim": "mancha", "frames": 6},
            {"button": "left", "hold": -1},
            {"wiggle": [220, 160], "hz": 2.5, "ratio": 1.37, "dur": 6, "until": "lab_livre"},
            {"release": "left"}]


def brasa():
    return [{"log": "brasa"}, {"goto": "perto:brasa", "timeout": 6}, {"aim": "brasa", "frames": 6},
            {"button": "left", "hold": -1},
            {"wiggle": [160, 120], "hz": 2.5, "ratio": 1.37, "dur": 4, "until": "lab_livre"},
            {"release": "left"}]


def jogar():
    return [{"log": "jogar fora"}, {"goto": "perto:resto", "timeout": 6}, {"aim": "resto", "frames": 6},
            {"button": "left", "hold": 0.08}, {"wait": 0.15},
            {"goto": "perto:fornalha", "timeout": 6}, {"aim": "fornalha", "frames": 6},
            {"button": "left", "hold": 0.05}, {"wait": 0.5}]


def consertar(pregos, errar=False, alvo="dano"):
    passos = [{"log": "consertar " + alvo}, {"goto": "perto:" + alvo, "timeout": 7}, {"aim": alvo, "frames": 6}, {"wait": 0.1}]
    if errar:
        # clique cedo demais: o prego entorta; o clique seguinte endireita
        passos += [{"log": "errar o anel"}, {"button": "left", "hold": 0.05}, {"wait": 0.2},
                   {"button": "left", "hold": 0.05}, {"wait": 0.1}]
    for _ in range(pregos):
        passos += [{"wait_until": "lab_anel_pronto", "timeout": 2.0}, {"button": "left", "hold": 0.04}, {"wait": 0.12}]
    return passos


def guardar():
    return [{"log": "guardar"}, {"goto": "perto:guardar", "timeout": 7}, {"aim": "guardar", "frames": 6},
            {"button": "left", "hold": 0.08}, {"wait": 0.15},
            {"goto": "perto:slot", "timeout": 8}, {"aim": "slot", "frames": 6}, {"wait": 0.5},
            {"button": "left", "hold": 0.05}, {"wait": 0.5}]


def queimar(parar=False, sair=False):
    passos = [{"log": "queimar"}, {"goto": "perto:queimar", "timeout": 7}, {"aim": "queimar", "frames": 6},
              {"button": "left", "hold": 0.08}, {"wait": 0.15},
              {"goto": "perto:fornalha", "timeout": 6}, {"aim": "fornalha", "frames": 6},
              {"button": "left", "hold": 0.05}, {"wait": 0.4}, {"aim": "fogo", "frames": 4}]
    bombas = 8
    if sair:
        passos += [{"button": "left", "hold": 0.04}, {"wait": 0.25}] * 3
        passos += [{"log": "sair da fornalha"}, {"goto": [0.0, 2.2], "timeout": 5}, {"wait": 1.0},
                   {"log": "voltar e terminar"}, {"goto": "perto:queimar", "timeout": 7}, {"aim": "queimar", "frames": 6},
                   {"button": "left", "hold": 0.08}, {"wait": 0.15},
                   {"goto": "perto:fornalha", "timeout": 6}, {"aim": "fornalha", "frames": 6},
                   {"button": "left", "hold": 0.05}, {"wait": 0.4}, {"aim": "fogo", "frames": 4}]
    if parar:
        passos += [{"button": "left", "hold": 0.04}, {"wait": 0.25}] * 4
        passos += [{"log": "fole parado"}, {"wait": 3.0}]
        bombas = 10
    passos += [{"button": "left", "hold": 0.04}, {"wait": 0.25}] * bombas
    return passos


def levar(soltar=False):
    passos = [{"log": "levar ao carro"}, {"goto": "perto:artefato", "timeout": 8}, {"aim": "artefato", "frames": 6},
              {"button": "left", "hold": -1}, {"wait": 0.3}]
    if soltar:
        passos += [{"log": "soltar no caminho"}, {"release": "left"}, {"wait": 1.0},
                   {"goto": "perto:artefato", "timeout": 6}, {"aim": "artefato", "frames": 6},
                   {"button": "left", "hold": -1}, {"wait": 0.3}]
    passos += [{"aim": [0.0, 0.8, 6.0], "frames": 40}, {"goto": [0.0, 2.4], "timeout": 8},
               {"goto": [0.0, 4.0], "timeout": 8}, {"release": "left"}, {"wait": 0.5}]
    return passos


def quebrar():
    # pega o artefato e gira a câmera de uma vez: o objeto bate em algo acima de 3,5 m/s
    return [{"log": "quebrar"}, {"goto": "perto:artefato", "timeout": 8}, {"aim": "artefato", "frames": 6},
            {"button": "left", "hold": -1}, {"wait": 0.4},
            {"mouse": [1500, 0], "frames": 3}, {"wait": 0.5}, {"mouse": [-1500, 0], "frames": 3}, {"wait": 0.5},
            {"release": "left"}, {"wait": 1.0}]


def fim():
    return [{"log": "sino"}, {"press": "interact", "hold": 0.8}, {"wait": 6.5}]


def grava(nome, desc, passos):
    with open(os.path.join(SAIDA, nome + ".json"), "w", encoding="utf-8") as f:
        json.dump({"description": desc, "steps": [{"wait": 0.5}] + passos}, f, ensure_ascii=False, indent=1)


CONTAGENS = {  # seed -> contagem do P (linha CONTAGEM do jogo)
    7: {"sin": "slime", "mancha": 5, "resto": 2, "dano": [3], "goteira": [2], "guardar": 3, "queimar": 0, "brasa": 0},
    8: {"sin": "roubo", "mancha": 6, "resto": 0, "dano": [3, 3], "goteira": [], "guardar": 8, "queimar": 1, "brasa": 0},
    9: {"sin": "dragao", "mancha": 6, "resto": 3, "dano": [3], "goteira": [], "guardar": 3, "queimar": 1, "brasa": 2},
}

if __name__ == "__main__":
    for sd, ct in CONTAGENS.items():
        p = []
        p += levar() if ct["sin"] == "roubo" else []
        for n in ct["goteira"]:
            p += consertar(n, alvo="goteira")
        for _ in range(ct["brasa"]):
            p += brasa()
        for _ in range(ct["mancha"]):
            p += esfregar()
        for _ in range(ct["resto"]):
            p += jogar()
        for n in ct["dano"]:
            p += consertar(n)
        for _ in range(ct["guardar"]):
            p += guardar()
        for _ in range(ct["queimar"]):
            p += queimar()
        p += levar() if ct["sin"] != "roubo" else []
        p += fim()
        grava("r3_limpa_tudo_seed%d" % sd, "Robô limpa tudo no P da seed %d (%s), na ordem das ações, e toca o sino." % (sd, ct["sin"]), p)
    grava("r3_anel", "Consertar: erra o anel uma vez (prego entorta, +1 clique) e acerta o resto no tempo.",
          consertar(3, errar=True) + consertar(3) + fim())
    grava("r3_guardar", "Guardar: leva 3 objetos aos contornos certos.", guardar() * 3 + fim())
    grava("r3_fole", "Queimar: para o fole no meio (a barra cai) e termina; depois sai da fornalha com outra prova.",
          queimar(parar=True) + fim())
    grava("r3_fogo_sair", "Queimar: sai de perto da fornalha no meio (a prova cai do fogo, a barra fica) e volta para terminar.",
          queimar(sair=True) + fim())
    grava("r3_levar", "Levar ao carro: solta no caminho (cai, não quebra), pega de novo e entrega.", levar(soltar=True) + fim())
    grava("r3_quebrar", "Levar ao carro: gira a câmera de uma vez carregando; o artefato bate e quebra em cacos.", quebrar() + fim())
    print("ok")
