"""r8 (D033): cenários do robô "limpa tudo" no P, M e G de cada acontecimento, e o r3_levar consertado.

Roda o jogo uma vez por (seed, tamanho) para ler a linha CONTAGEM, monta os passos com os blocos do
gerar_cenarios_r3.py e grava lab/scenarios/r8_limpa_<sin>_<tam>.json. O goto do LabProbe segue as portas
(lab_rota), então os passos são os mesmos em qualquer sala.
Uso: python lab/gerar_cenarios_r8.py            (procura seeds, conta e grava)
     python lab/gerar_cenarios_r8.py --rodar    (também roda os 9 cenários e imprime o resumo)
"""
import json, os, re, subprocess, sys, concurrent.futures as cf

AQUI = os.path.dirname(os.path.abspath(__file__))
JOGO = os.path.dirname(AQUI)
SAIDA = os.path.join(AQUI, "scenarios")
LOGS = os.path.join(JOGO, "..", "evidencias", "greybox", os.environ.get("LOGS_RODADA", "r8-logs"))
GODOT = r"E:/Laboratory Game/tools/godot/Godot_v4.6.2-stable_win64_console.exe"
sys.path.insert(0, AQUI)
import gerar_cenarios_r3 as r3  # noqa: E402

TAM = {"P": 0, "M": 1, "G": 2}
# r16: R8_EXTRA="--lab-cenario=moinho" R8_PREFIXO=r16 roda o mesmo robô em outro cenário
EXTRA = os.environ.get("R8_EXTRA", "").split()
PREF = os.environ.get("R8_PREFIXO", "r8")


def godot(args, timeout=400):
    # r16: o _console.exe falha neste Windows (CreateProcess 193); usa o executável GUI com --log-file
    import tempfile
    fd, log = tempfile.mkstemp(suffix=".log")
    os.close(fd)
    try:
        subprocess.run([GODOT.replace("_console", ""), "--log-file", log, "--headless", "--path", JOGO, "--", "--lab-sem-save"] + EXTRA + args,
                       capture_output=True, timeout=timeout)
        return open(log, encoding="utf-8", errors="replace").read()
    finally:
        os.remove(log)


def contagem(seed, dia):
    t = godot(["--lab-jump=local", "--lab-contrato-seed=%d" % seed, "--lab-dia=%d" % dia,
               "--lab-scenario=res://lab/scenarios/r8_parado.json"], 60)
    m = re.search(r"CONTRATO semana=\d+ dia=\d+ sinistro=(\w+) tamanho=(\w)", t)
    c = re.search(r"CONTAGEM (\{.*?\}) pregos=\[([^\]]*)\]", t)
    cont = json.loads(c.group(1))
    pregos = [int(x) for x in c.group(2).split(",") if x.strip()]
    pregos = [p for p in pregos if p > 0]
    nd = cont.get("dano", 0)
    return m.group(1), {"mancha": cont.get("mancha", 0), "resto": cont.get("resto", 0), "dano": pregos[:nd],
                        "goteira": pregos[nd:nd + cont.get("goteira", 0)], "guardar": cont.get("guardar", 0),
                        "queimar": cont.get("queimar", 0), "brasa": cont.get("brasa", 0)}


def levar():
    # pega, leva pela rota de portas até a carroça (onde ela estiver), mira nela e solta
    return [{"log": "levar ao carro"}, {"goto": "perto:artefato", "timeout": 10}, {"aim": "artefato", "frames": 6},
            {"button": "left", "hold": -1}, {"wait": 0.3},
            {"goto": "perto:carroca", "timeout": 16, "olhar": True},   # r22: com a regra nova da quebra, o robô carrega na velocidade normal
            {"aim": "carroca", "frames": 30}, {"wait": 0.4},
            {"release": "left"}, {"wait": 0.8}]


def se_tem(tipo, bloco):
    # r21: o robô só faz o bloco se ainda há tarefa desse tipo que valha agora (lab_tem: na Torre, lê o Relógio de Flores)
    return [{"se_tem": tipo, "senao_pula": len(bloco)}] + bloco


def rodada(ct, pre=""):
    # pre="rep:": repassada; o bloco só roda se sobrou prova num canteiro (deixada para trás porque dormia)
    p = []
    for n in ct["goteira"]:
        p += se_tem(pre + "goteira", r3.consertar(n, alvo="goteira"))
    for _ in range(ct["brasa"]):
        p += se_tem(pre + "brasa", r3.brasa())
    for _ in range(ct["mancha"]):
        p += se_tem(pre + "mancha", r3.esfregar())
    for _ in range(ct["resto"]):
        p += se_tem(pre + "resto", r3.jogar())
    for n in ct["dano"]:
        p += se_tem(pre + "dano", r3.consertar(n))
    for _ in range(ct["guardar"]):
        p += se_tem(pre + "guardar", r3.guardar())
    for _ in range(ct["queimar"]):
        p += se_tem(pre + "queimar", r3.queimar())
    return p


def passos(sin, ct):
    p = []
    p += levar() if sin == "roubo" else []
    p += rodada(ct)
    p += levar() if sin != "roubo" else []
    # r21: uma repassada (r21c: era duas) só para o que ficou num canteiro que dormia (na Torre G); fora disso os blocos pulam
    p += [{"log": "repasse 1"}] + rodada(ct, "rep:")
    p += r3.fim()
    return p


def grava(nome, desc, ps):
    with open(os.path.join(SAIDA, nome + ".json"), "w", encoding="utf-8") as f:
        json.dump({"description": desc, "steps": [{"wait": 0.5}] + ps}, f, ensure_ascii=False, indent=1)


def resumo(t):
    erros = len(re.findall(r"SCRIPT ERROR|^ERROR", t, re.M))
    enc = re.search(r"encerrar motivo=(\w+) t=([\d.]+) tempo_restante=([\d.]+) restantes=(\d+)", t)
    laudo = re.search(r"laudo comissao=(\d+) pedido=(\d+) pago=(\d+)", t)
    return {"erros": erros, "falhas_rota": t.count("GOTO FALHOU"), "rotas": len(re.findall(r"rota \d+ pontos", t)),
            "entregue": "artefato_entregue" in t, "quebrou": "artefato quebrou" in t,
            "encerrar": enc.groups() if enc else None, "laudo": laudo.groups() if laudo else None}


if __name__ == "__main__":
    os.makedirs(LOGS, exist_ok=True)
    with open(os.path.join(SAIDA, "r8_parado.json"), "w") as f:
        json.dump({"steps": [{"wait": 1.0}]}, f)
    seeds = {}
    s = 1
    while len(seeds) < 3 and s < 60:
        sin, _ = contagem(s, 0)
        seeds.setdefault(sin, s)
        s += 1
    jobs = []
    for sin, sd in sorted(seeds.items()):
        for tam, dia in TAM.items():
            _, ct = contagem(sd, dia)
            nome = "%s_limpa_%s_%s" % (PREF, sin, tam)
            grava(nome, "Robô limpa tudo no %s (%s, contrato-seed %d): %s" % (tam, sin, sd, json.dumps(ct)), passos(sin, ct))
            jobs.append((nome, sd, dia, ct))
            print(nome, sd, ct)
    if PREF == "r8":
        grava("r3_levar", "Levar ao carro: pega o artefato, leva pela rota até a carroça e entrega (r8: de verdade).", levar() + r3.fim())
    if "--rodar" in sys.argv:
        def roda(j):
            nome, sd, dia, ct = j
            # r16: fecha o jogo pouco depois do relógio do tamanho (o robô não fica preso nas telas seguintes)
            t = godot(["--lab-jump=local", "--lab-contrato-seed=%d" % sd, "--lab-dia=%d" % dia,
                       "--lab-quit-after=%d" % [150, 190, 240][dia],
                       "--lab-scenario=res://lab/scenarios/%s.json" % nome], 600)
            open(os.path.join(LOGS, nome + ".log"), "w", encoding="utf-8").write(t)
            return nome, resumo(t)
        with cf.ThreadPoolExecutor(3) as ex:
            for nome, rs in ex.map(roda, jobs):
                print(nome, json.dumps(rs))
