import json
S = "C:/Users/lpsan/AppData/Local/Temp/claude/bea7576588ec7fe8/210ef6cb-d896-47b7-a477-45b759f8329f/scratchpad"
c = []
Y = 3.0
# piso e teto
for i, x in enumerate((-11.5, -9.5, -7.5)):
    for j, z in enumerate((-8.0, -6.0, -4.0)):
        c.append({"glb": "piso_parquet_2x2.glb", "pos": [x, Y, z], "esc": [1, 1, 0.5 if j == 2 else 1]})
# norte (giro 0, pivo (x0, Y, -8.25))
for g, x0, ex in (("parede_bilhar_1x3", -11.5, 0.5), ("parede_bilhar_janela_2x3", -11.0, 1), ("parede_bilhar_1x3", -9.0, 1),
                  ("parede_bilhar_janela_2x3", -8.0, 1), ("parede_bilhar_1x3", -6.0, 0.5)):
    c.append({"glb": g + ".glb", "pos": [x0, Y, -8.25], "esc": [ex, 1, 1]})
# oeste (giro 90, pivo (-11.75, Y, z_inicio), desce para -Z)
for g, z0 in (("parede_bilhar_15x3", -3.0), ("parede_bilhar_janela_2x3", -4.5), ("parede_bilhar_15x3", -6.5)):
    c.append({"glb": g + ".glb", "pos": [-11.75, Y, z0], "rot": 90})
# leste (giro -90, pivo (-5.25, Y, z_inicio), sobe para +Z)
for g, z0 in (("parede_bilhar_2x3", -8.0), ("parede_bilhar_2x3", -6.0), ("parede_bilhar_1x3", -4.0)):
    c.append({"glb": g + ".glb", "pos": [-5.25, Y, z0], "rot": -90})
# sul (giro 180, pivo (x_fim, Y, -2.75))
for g, x1 in (("parede_bilhar_2x3", -9.5), ("parede_bilhar_2x3", -7.5), ("parede_bilhar_porta_2x3", -5.5)):
    c.append({"glb": g + ".glb", "pos": [x1, Y, -2.75], "rot": 180})
c += [{"glb": "mesa_bilhar.glb", "pos": [-8.5, Y, -5.5]},
      {"glb": "porta_tacos.glb", "pos": [-5.6, 3.1, -5.5], "rot": -90},
      {"glb": "poltrona_couro.glb", "pos": [-10.7, Y, -3.8], "rot": 90},
      {"glb": "poltrona_couro.glb", "pos": [-10.7, Y, -7.2], "rot": 90},
      {"glb": "aparador_bebidas.glb", "pos": [-5.8, Y, -7.2], "rot": -90},
      {"glb": "cinzeiro_pe.glb", "pos": [-9.6, Y, -3.6]},
      {"glb": "luminaria_bilhar.glb", "pos": [-8.5, 5.05, -5.5], "rot": 90},
      {"glb": "quadro_caca.glb", "pos": [-8.5, 4.6, -7.98]},
      {"glb": "quadro_caca.glb", "pos": [-11.48, 4.6, -7.2], "rot": 90},
      {"glb": "dano_porta_bilhar.glb", "pos": [-6.6, Y, -3.0], "rot": 180, "sem": "estado_consertado"}]
json.dump(c, open(S + "/cena_bilhar.json", "w"))
# por fora
f = []
for g, x1, ex in (("fachada_bilhar_1x3", -11.0, 0.5), ("fachada_bilhar_janela_2x3", -9.0, 1), ("fachada_bilhar_1x3", -8.0, 1),
                  ("fachada_bilhar_janela_2x3", -6.0, 1), ("fachada_bilhar_1x3", -5.5, 0.5)):
    f.append({"glb": g + ".glb", "pos": [x1, Y, -8.25], "rot": 180, "esc": [ex, 1, 1]})
for g, x1 in (("fachada_ala_2x3", -9.5), ("fachada_ala_2x3", -7.5), ("fachada_ala_2x3", -5.5)):
    f.append({"glb": g + ".glb", "pos": [x1, 0, -8.25], "rot": 180})
for g, z0 in (("fachada_bilhar_15x3", -8.0), ("fachada_bilhar_janela_2x3", -6.5), ("fachada_bilhar_15x3", -4.5)):
    f.append({"glb": g + ".glb", "pos": [-11.75, Y, z0], "rot": -90})
for g, z0 in (("fachada_ala_2x3", -8.0), ("fachada_ala_2x3", -6.0), ("fachada_ala_1x3", -4.0)):
    f.append({"glb": g + ".glb", "pos": [-11.75, 0, z0], "rot": -90})
f.append({"glb": "telhado_bilhar.glb", "pos": [-11.75, 6.0, -2.75]})
json.dump(f, open(S + "/cena_bilhar_fora.json", "w"))
print(len(c), len(f))
