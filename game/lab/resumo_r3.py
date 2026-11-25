"""Resumo dos logs r3: erros, provas fechadas por tipo, tempo da última prova, falhas de rota e laudo."""
import re, sys, glob, os, collections

pasta = sys.argv[1] if len(sys.argv) > 1 else "."
padrao = sys.argv[2] if len(sys.argv) > 2 else "*.log"
for f in sorted(glob.glob(os.path.join(pasta, padrao))):
    t = open(f, encoding="utf-8", errors="replace").read()
    erros = len(re.findall(r"SCRIPT ERROR|^ERROR", t, re.M))
    fech = re.findall(r"prova_fechada tipo=(\w+) .*? dur=([\d.]+) t=([\d.]+)", t)
    por = collections.defaultdict(list)
    for tipo, dur, tt in fech:
        por[tipo].append(float(dur))
    ult = max([float(x[2]) for x in fech], default=0)
    cont = re.search(r"CONTAGEM (\{.*?\})", t)
    enc = re.search(r"encerrar motivo=(\w+) t=([\d.]+) tempo_restante=([\d.]+) restantes=(\d+)", t)
    laudo = re.search(r"laudo comissao=(\d+) pedido=(\d+) pago=(\d+)", t)
    print("== %s" % os.path.basename(f))
    print("  erros=%d  rotas_falhas=%d  contagem=%s" % (erros, t.count("GOTO FALHOU"), cont.group(1) if cont else "?"))
    print("  fechadas=%d  ultima_em=%.1f s  %s" % (len(fech), ult, {k: "%d (%.1f s cada)" % (len(v), sum(v) / len(v)) for k, v in por.items()}))
    if enc:
        print("  sino/relógio: %s em %s s, sobravam %s s, %s provas restantes" % enc.groups())
    if laudo:
        print("  laudo: comissão %s, pedido %s, pago %s" % laudo.groups())
    for k in ["prego torto", "fole parou", "fogo caiu", "artefato quebrou", "artefato_entregue"]:
        n = t.count("LAB " + k) if k != "artefato_entregue" else t.count("artefato_entregue")
        if n:
            print("  %s: %d" % (k, n))
