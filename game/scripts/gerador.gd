class_name Gerador
extends RefCounted
## Gera o contrato e espalha as provas do kit do sinistro sobre as superfícies da forja (GDD §3–§4).
## Determinístico pelo seed do contrato: o mesmo seed dá o mesmo local (R reinicia igual).
## Só dados aqui; o local (scripts/local/local.gd) monta os nós.

const SINISTROS := ["slime", "gigante", "dragao", "roubo"]
const SORTEIO := ["slime", "dragao", "roubo"]   # r3 (D019): o gigante volta depois do próximo portão
# Guardar: forma e tamanho de cada classe (primitivas de cor e forma distintas)
const FORMA_GUARDAR := {
	"livro": ["caixa", Vector3(0.06, 0.28, 0.2)], "ferramenta": ["caixa", Vector3(0.45, 0.05, 0.09)],
	"panela": ["cilindro", Vector3(0.3, 0.16, 0.3)], "pote": ["cilindro", Vector3(0.18, 0.22, 0.18)],
}
# r10 (lote 1 da Noct): nome da prova no gerador -> GLB(s) em res://assets/modelos/provas/ e tamanho medido
# (X x Y x Z, pivô no centro da base; decais: X x Z no chão). Trocar a arte = mudar o nome aqui.
const ARTE_PROVA := {
	"p_mancha_roubo": [["lama_pegada_bota", Vector3(0.34, 0.0, 0.6)]],
	"p_mancha_gigante": [["lama_pegada_casco", Vector3(0.65, 0.0, 1.15)]],
	"p_mancha_dragao": [["fuligem_a", Vector3(1.0, 0.0, 1.0)], ["fuligem_b", Vector3(1.0, 0.0, 1.0)]],
	"p_mancha_vinho": [["vinho", Vector3(1.0, 0.0, 0.9)]],
	"p_mancha_oleo": [["oleo", Vector3(0.9, 0.0, 0.9)]],
	"p_resto_dragao": [["escama_pequena_a", Vector3(0.28, 0.05, 0.224)], ["escama_pequena_b", Vector3(0.25, 0.05, 0.22)], ["escama_pequena_c", Vector3(0.268, 0.05, 0.24)]],
	"p_resto_gigante": [["telha_quebrada", Vector3(0.365, 0.06, 0.26)]],
	"p_resto_gigante_b": [["tabua_quebrada", Vector3(0.9, 0.07, 0.181)]],
	"p_resto_cacos": [["cacos_ceramica", Vector3(0.481, 0.037, 0.388)]],
	"p_dano_prateleira": [["prateleira_derretida", Vector3(0.9, 0.216, 0.32)]],
	"p_dano_porta": [["porta_chamuscada", Vector3(0.9, 1.8, 0.106)]],
	"p_dano_gaveta": [["gaveta_arrombada", Vector3(0.7, 0.51, 0.575)]],
	"p_dano_cofre": [["cofre_arrombado", Vector3(0.562, 0.61, 0.588)]],
	"p_dano_mesa": [["mesa_achatada", Vector3(1.0, 0.439, 0.6)]],
	"p_dano_cadeira": [["cadeira_quebrada", Vector3(0.477, 0.901, 0.526)]],
	"p_goteira": [["goteira", Vector3(0.4, 0.05, 0.4)]],
	"p_queimar_cabra": [["pe_de_cabra", Vector3(0.655, 0.049, 0.106)]],
	"p_queimar_escama": [["escama_grande", Vector3(0.5, 0.081, 0.428)]],
	"p_queimar_carta": [["carta_lacrada", Vector3(0.22, 0.018, 0.15)]],
	"art_slime": [["ovo_slime", Vector3(0.338, 0.438, 0.316)]],
	"art_dragao": [["dente_ouro_derretido", Vector3(0.268, 0.22, 0.22)]],
	"art_roubo": [["saco_tesouro", Vector3(0.4, 0.26, 0.346)]],
	"art_gigante": [["cartola_ggg", Vector3(0.5, 0.45, 0.5)]],
	"cartola_barao": [["cartola_ggg", Vector3(0.5, 0.45, 0.5)]],
	"chinelo_casco": [["chinelo_casco", Vector3(0.18, 0.156, 0.32)]],
	"copinho_cafe": [["copinho_cafe_pb", Vector3(0.134, 0.11, 0.093)]],
	"carimbo_rh": [["../figuras/carimbo_rh", Vector3(0.113, 0.159, 0.075)]],   # r14 (lote 4)
	# r17 (moinho r01): provas do cenário do moinho
	"p_mancha_pegada_farinha": [["../moinho/props/pegada_farinha_bota", Vector3(0.34, 0.0, 0.6)], ["../moinho/props/pegada_farinha_casco", Vector3(0.65, 0.0, 1.15)]],
	"p_resto_graos": [["../moinho/props/graos", Vector3(0.33, 0.05, 0.222)]],
	"p_resto_saco": [["../moinho/props/saco_rasgado", Vector3(0.637, 0.081, 0.463)]],
	"p_dano_engrenagem": [["../moinho/props/engrenagem_quebrada", Vector3(0.7, 0.131, 0.7)]],
	"p_dano_pa": [["../moinho/props/pa_quebrada", Vector3(1.331, 0.063, 0.362)]],
	# r22 (Torre r1): provas do cenário da torre
	"p_resto_frasco": [["../torre/frasco_quebrado", Vector3(0.33, 0.06, 0.33)]],
	"p_queimar_pergaminho": [["../torre/pergaminho_chamuscado", Vector3(0.57, 0.09, 0.3)]],
	"p_queimar_erva": [["../torre/meshy/erva_daninha", Vector3(0.5, 0.59, 0.49)]],
	"p_mancha_pocao": [["../torre/pocao_derramada", Vector3(1.0, 0.0, 0.8)]],
}
const DIR_PROVAS := "res://assets/modelos/provas/"


## O GLB da prova (variação sorteada) ou [] se a arte estiver desligada/ausente.
static func arte_de(nome: String, rng: RandomNumberGenerator) -> Array:
	if not bool(Feel.FEEL.get("arte_noct", false)) or not ARTE_PROVA.has(nome):
		return []
	var ops: Array = ARTE_PROVA[nome]
	var o: Array = ops[rng.randi_range(0, ops.size() - 1)] if ops.size() > 1 else ops[0]
	var cam: String = DIR_PROVAS + str(o[0]) + ".glb"
	return [cam, o[1]] if ResourceLoader.exists(cam) else []


# r9 (lote 2 da Noct): modelos por classe, com o tamanho real (X x Y x Z, pivô no centro da base).
const MODELOS_GUARDAR := {
	"livro": [["livro_azul", Vector3(0.067, 0.26, 0.194)], ["livro_vermelho", Vector3(0.067, 0.26, 0.194)], ["livro_verde", Vector3(0.067, 0.26, 0.194)]],
	"ferramenta": [["tenaz", Vector3(0.347, 0.026, 0.102)], ["serrote", Vector3(0.344, 0.024, 0.088)], ["lima", Vector3(0.3, 0.037, 0.037)]],
	"panela": [["panela", Vector3(0.236, 0.134, 0.341)], ["caldeirao", Vector3(0.316, 0.17, 0.276)]],
	"pote": [["pote_barro", Vector3(0.171, 0.216, 0.18)], ["pote_vidrado", Vector3(0.163, 0.226, 0.163)]],
}
const COR_GUARDAR := {"livro": Color(0.25, 0.45, 0.95), "ferramenta": Color(0.75, 0.78, 0.85), "panela": Color(0.85, 0.45, 0.2), "pote": Color(0.55, 0.85, 0.75)}
const COR_QUEIMAR := Color(0.8, 0.1, 0.55)
const TAMANHOS := ["P", "M", "G"]

# Cores semânticas por tipo (greybox). O cenário é escuro e dessaturado; prova é saturada.
const COR_MANCHA := {"slime": Color(0.62, 0.98, 0.10), "gigante": Color(0.70, 0.48, 0.18), "dragao": Color(0.12, 0.13, 0.30), "roubo": Color(0.40, 0.25, 0.13)}
const COR_RESTO := {"slime": Color(0.55, 0.92, 0.12), "gigante": Color(0.78, 0.55, 0.24), "dragao": Color(0.28, 0.36, 0.62), "roubo": Color(0.6, 0.6, 0.6)}
const COR_DANO := Color(0.98, 0.36, 0.12)
const COR_ARTEFATO := Color(1.0, 0.80, 0.12)
const COR_BRASA := Color(1.0, 0.45, 0.05)
const COR_GOTEIRA := Color(0.35, 0.75, 0.10)

# r8 (D033): salas, obstáculos e paredes vêm do cenário (res://dados/cenarios/forja.json, Cenario.de).
# As constantes abaixo são o P antigo, mantidas só como referência.
static var _cen: Dictionary = {}
const OBST := [[Vector2(0.0, -2.2), 0.95], [Vector2(0.0, -1.2), 0.75], [Vector2(-0.7, -0.1), 0.6], [Vector2(-1.5, -1.9), 0.55], [Vector2(0.0, 2.45), 0.75],
	[Vector2(2.6, -1.4), 0.9], [Vector2(2.6, -0.4), 0.5], [Vector2(2.6, -2.4), 0.5]]   # estante (r3)
const LIM := 2.55
# Paredes: id, normal, coordenada do plano, eixo livre, faixas excluídas no eixo livre
const PAREDES := {
	"n": {"normal": Vector3(0, 0, 1), "plano": -3.0, "excl": [[-1.0, 1.0], [1.0, 2.7]]},   # fornalha e painel de ferramentas
	"s": {"normal": Vector3(0, 0, -1), "plano": 3.0, "excl": [[-0.8, 0.8]]},
	"o": {"normal": Vector3(1, 0, 0), "plano": -3.0, "excl": [[-1.15, 1.15]]},
	"l": {"normal": Vector3(-1, 0, 0), "plano": 3.0, "excl": [[-2.5, -0.3]]},   # estante
}
const LANDMARKS := {
	"perto_fornalha": Vector2(0.0, -2.0), "perto_bigorna": Vector2(-0.7, -0.1), "perto_barril": Vector2(-1.5, -1.9),
	"perto_porta": Vector2(0.0, 2.8), "perto_janela": Vector2(-2.9, 0.0),
}


static func gerar(semana: int, dia: int, run_seed: int, clausulas: Array) -> Dictionary:
	var seed_c: int = hash([run_seed, semana, dia])
	return gerar_seed(seed_c, dia, clausulas, Cenario.da_semana(semana, seed_c))


static func gerar_seed(seed_c: int, dia: int, clausulas: Array, cen_id := "forja") -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_c
	# r3 (D019): acontecimentos do protótipo; o gigante sai do sorteio (o código fica)
	var sin: String = SORTEIO[rng.randi_range(0, SORTEIO.size() - 1)]
	var tam: String = TAMANHOS[clampi(dia, 0, 2)]
	var ti := clampi(dia, 0, 2)
	if not Cenario.existe(cen_id):
		cen_id = "forja"
	_cen = Cenario.de(cen_id, tam)
	_ti = ti
	_so_sala = ""
	var mult := 1.0 if tam == "P" else (Feel.f("mult_M") if tam == "M" else Feel.f("mult_G"))
	var mult_mancha := Feel.f("letra_miuda_mult") if clausulas.has("letra_miuda") else 1.0
	var mult_valor := 1.0 + (Feel.f("relampago_valor") if clausulas.has("contrato_relampago") else 0.0)
	var c := {
		"seed": seed_c, "sinistro": sin, "tamanho": tam, "dia": dia,
		"segurado": rng.randi_range(0, 2), "motivo": rng.randi_range(0, 1),
		"mult_mancha": mult_mancha, "mult_valor": mult_valor, "provas": [], "cenario": cen_id,
	}
	var ocupados: Array = []  # [Vector2 xz, raio] no chão
	var paredes_ocup: Dictionary = {}
	for pid: String in Cenario.todas_paredes(_cen).keys():
		paredes_ocup[pid] = []
	var provas: Array = c["provas"]
	var n_pregos: int = [Feel.i("pregos_P"), Feel.i("pregos_M"), Feel.i("pregos_G")][ti]
	# --- danos (consertar com anel) ---
	match sin:
		"slime":
			provas.append(_dano_parede(rng, "p_dano_prateleira", Vector3(0.9, 0.07, 0.32), 1.3, paredes_ocup))
		"gigante":
			var zv := rng.randf_range(-0.6, 1.4)
			provas.append({"tipo": "dano", "nome": "p_dano_viga", "pos": Vector3(rng.randf_range(0.4, 1.2), 2.45, zv), "tam": Vector3(1.6, 0.2, 0.22), "normal": Vector3.UP, "sup": "teto", "face": "baixo"})
			var pm: Vector2 = _ponto_dano(rng, 0.6, ocupados)
			ocupados.append([pm, 0.6])
			provas.append({"tipo": "dano", "nome": "p_dano_mesa", "pos": Vector3(pm.x, 0.22, pm.y), "tam": Vector3(1.0, 0.45, 0.6), "normal": Vector3.UP, "sup": "chao", "face": "topo"})
		"dragao":
			var dp := _dano_parede(rng, "p_dano_porta", Vector3(0.9, 1.8, 0.08), 0.92, paredes_ocup, "s")
			dp["face"] = "frente"
			provas.append(dp)
		"roubo":
			for nome_d: String in ["p_dano_gaveta", "p_dano_cofre"]:
				var pd: Vector2 = _ponto_dano(rng, 0.5, ocupados, 0.3)
				ocupados.append([pd, 0.5])
				var td := Vector3(0.7, 0.5, 0.45) if nome_d == "p_dano_gaveta" else Vector3(0.55, 0.6, 0.5)
				provas.append({"tipo": "dano", "nome": nome_d, "pos": Vector3(pd.x, td.y * 0.5, pd.y), "tam": td, "normal": Vector3.UP, "sup": "chao", "face": "topo"})
	if sin != "roubo":
		for n in range(1, int(round(mult))):
			var pe: Vector2 = _ponto_dano(rng, 0.6, ocupados)
			ocupados.append([pe, 0.6])
			provas.append({"tipo": "dano", "nome": "p_dano_mesa", "pos": Vector3(pe.x, 0.22, pe.y), "tam": Vector3(1.0, 0.45, 0.6), "normal": Vector3.UP, "sup": "chao", "face": "topo"})
	# r10: cadeira quebrada como dano extra (qualquer acontecimento, M e G)
	if tam != "P" and rng.randf() < 0.5:
		var pc: Vector2 = _ponto_dano(rng, 0.45, ocupados)
		ocupados.append([pc, 0.45])
		provas.append({"tipo": "dano", "nome": "p_dano_cadeira", "pos": Vector3(pc.x, 0.45, pc.y), "tam": Vector3(0.48, 0.9, 0.53), "normal": Vector3.UP, "sup": "chao", "face": "topo"})
	if sin == "slime" and not Cenario.salas_provas(_cen, true).is_empty():   # r18: o salão do moinho não tem teto baixo
		var pg: Vector2 = _ponto_chao(rng, 0.5, ocupados, 0.0, true)   # goteira: só sala com teto
		ocupados.append([pg, 0.5])
		provas.append({"tipo": "goteira", "nome": "p_goteira", "pos": Vector3(pg.x, 2.97, pg.y), "tam": Vector3(0.4, 0.04, 0.4), "normal": Vector3.DOWN, "sup": "teto", "face": "baixo", "pregos": 2})
	for p: Dictionary in provas:
		if not p.has("pregos"):
			p["pregos"] = n_pregos
		if not p.has("face"):
			p["face"] = "topo"
	# --- manchas ---
	if sin == "roubo":
		# pegadas de bota: a trilha do cenário (de fora, atravessando as salas, até o barril onde está o "tesouro")
		var trilha: Array = _cen["trilha_roubo"]
		var n_peg := _dens("mancha", int(round(rng.randi_range(5, 6) * mult)))
		# r11: pula os pontos da trilha cobertos por um móvel-prova (gaveta, cofre, mesa): a pegada ficaria escondida
		var livres: Array = trilha.filter(func(q: Vector2) -> bool:
			for o: Array in ocupados:
				if float(o[1]) >= 0.45 and q.distance_to(o[0]) < float(o[1]) + 0.35:
					return false
			return true)
		trilha = livres
		for k in mini(n_peg, trilha.size()):
			var tp: Vector2 = trilha[k] + Vector2(rng.randf_range(-0.12, 0.12), rng.randf_range(-0.12, 0.12))
			var prox: Vector2 = (trilha[k + 1] if k + 1 < trilha.size() else Vector2(-1.5, -1.9)) - tp
			provas.append({"tipo": "mancha", "nome": "p_mancha_roubo", "pos": Vector3(tp.x, 0.0, tp.y), "normal": Vector3.UP, "sup": "chao",
				"tam": Vector3(0.34, 0.6, 0), "rot": atan2(prox.x, prox.y) + PI, "trilha": true})
			ocupados.append([tp, 0.3])
	else:
		var n_manchas := _dens("mancha", int(round(rng.randi_range(4, 6) * mult)))
		var frac_parede := {"slime": 0.4, "gigante": 0.0, "dragao": 0.65}[sin] as float
		for k in n_manchas:
			var w := rng.randf_range(0.8, 1.1)
			var h := rng.randf_range(0.8, 1.1)
			if sin == "gigante":
				w = rng.randf_range(0.55, 0.7)
				h = rng.randf_range(1.0, 1.25)
			var d: Dictionary
			var k_g := rng.randf_range(0.75, 1.0)
			if rng.randf() < frac_parede:
				if sin == "slime":   # proporção da arte r05 (gosma_parede 0,8 x 1,2)
					w = 0.8 * k_g
					h = 1.2 * k_g
				d = _mancha_parede(rng, w, h, paredes_ocup)
			if d.is_empty():
				if sin == "slime":   # gosma_poca 1,2 x 0,9
					w = 1.2 * k_g
					h = 0.9 * k_g
				var p: Vector2 = _ponto_chao(rng, maxf(w, h) * 0.5, ocupados)
				ocupados.append([p, maxf(w, h) * 0.5])
				d = {"pos": Vector3(p.x, 0.0, p.y), "normal": Vector3.UP, "sup": "chao"}
			d["tipo"] = "mancha"
			d["nome"] = "p_mancha_" + sin
			d["tam"] = Vector3(w, h, 0)
			d["rot"] = rng.randf_range(0.0, TAU) if d["sup"] == "chao" else 0.0
			provas.append(d)
	# r10: poça de óleo como mancha extra (qualquer acontecimento)
	if rng.randf() < 0.5:
		var po: Vector2 = _ponto_chao(rng, 0.45, ocupados)
		ocupados.append([po, 0.45])
		var ko := rng.randf_range(0.8, 1.0)
		provas.append({"tipo": "mancha", "nome": "p_mancha_oleo", "pos": Vector3(po.x, 0.0, po.y), "normal": Vector3.UP, "sup": "chao", "tam": Vector3(0.9 * ko, 0.9 * ko, 0), "rot": rng.randf_range(0.0, TAU)})
	if sin == "dragao":
		for k in _dens("mancha", int(round(2 * mult))):
			var pb: Vector2 = _ponto_chao(rng, 0.3, ocupados)
			ocupados.append([pb, 0.3])
			provas.append({"tipo": "brasa", "nome": "p_brasa", "pos": Vector3(pb.x, 0.0, pb.y), "normal": Vector3.UP, "sup": "chao", "tam": Vector3(0.42, 0.42, 0), "rot": 0.0})
	# --- restos (jogar fora, o verbo barato) ---
	var n_restos := 0
	match sin:
		"slime": n_restos = int(round(rng.randi_range(2, 3) * mult))
		"dragao": n_restos = int(round(3 * mult))
		"gigante": n_restos = int(round(rng.randi_range(3, 5) * mult))
	# r10: cacos de cerâmica como resto extra (qualquer acontecimento)
	if rng.randf() < 0.5:
		var pk: Vector2 = _ponto_chao(rng, 0.3, ocupados, 0.4)
		ocupados.append([pk, 0.3])
		provas.append({"tipo": "resto", "nome": "p_resto_cacos", "forma": "caixa", "pos": Vector3(pk.x, 0.3, pk.y), "tam": Vector3(0.48, 0.04, 0.39), "sup": "chao", "rot": rng.randf_range(0.0, TAU)})
	n_restos = _dens("resto", n_restos)
	for k in n_restos:
		var pr: Vector2 = _ponto_chao(rng, 0.25, ocupados, 0.4)
		ocupados.append([pr, 0.25])
		var forma := "bolha"
		var nome := "p_resto_" + sin
		var tamr := Vector3(0.24, 0.24, 0.24)
		match sin:
			"slime":
				forma = "gosma"   # arte r05: gosma_pedaco.glb, achatada
				tamr = Vector3(0.247, 0.0375, 0.197)
			"gigante":
				forma = "caixa"
				if rng.randf() < 0.5:
					tamr = Vector3(0.36, 0.06, 0.26)
				else:
					nome = "p_resto_gigante_b"
					tamr = Vector3(0.9, 0.07, 0.18)
			"dragao":
				forma = "caixa"
				tamr = Vector3(0.28, 0.05, 0.22)
		provas.append({"tipo": "resto", "nome": nome, "forma": forma, "pos": Vector3(pr.x, 0.3, pr.y), "tam": tamr, "sup": "chao", "rot": rng.randf_range(0.0, TAU)})
	# --- guardar (objetos fora do lugar; só encaixam no contorno certo) ---
	var n_guardar: int = Feel.i("guardar_roubo") if sin == "roubo" else [Feel.i("guardar_P"), Feel.i("guardar_M"), Feel.i("guardar_G")][ti]
	var classes: Array = {"slime": ["pote"], "dragao": ["ferramenta"], "gigante": ["livro"], "roubo": ["livro", "ferramenta", "panela"]}[sin]
	var usados := {}
	var arte := Sala.arte_guardar()
	n_guardar = _dens("guardar", n_guardar)
	for k in n_guardar:
		var cl: String = classes[k % classes.size()]
		if int(usados.get(cl, 0)) >= Sala.n_lugares(cl):
			cl = "livro"
		usados[cl] = int(usados.get(cl, 0)) + 1
		var pgd: Vector2 = _ponto_chao(rng, 0.25, ocupados, 0.4)
		ocupados.append([pgd, 0.25])
		var dg := {"tipo": "guardar", "nome": "p_guardar_" + cl, "classe": cl, "forma": FORMA_GUARDAR[cl][0], "tam": FORMA_GUARDAR[cl][1],
			"pos": Vector3(pgd.x, 0.3, pgd.y), "sup": "chao", "rot": rng.randf_range(0.0, TAU), "forma_lugar": cl}
		if arte:
			# r9: o modelo da Noct; a ferramenta vai ao lugar pintado com a mesma forma (2 lugares de cada no painel)
			var ops: Array = MODELOS_GUARDAR[cl]
			var mo: Array = ops[(int(usados[cl]) - 1) % ops.size()] if cl == "ferramenta" else ops[rng.randi_range(0, ops.size() - 1)]
			dg["modelo"] = mo[0]
			dg["tam"] = mo[1]
			dg["forma"] = "modelo"
			if cl == "ferramenta":
				dg["forma_lugar"] = mo[0]
		provas.append(dg)
	# --- queimar (provas incriminadoras: fole na fornalha) ---
	var n_queimar := 0
	if sin == "roubo" or sin == "dragao":
		n_queimar = 1 if tam != "G" else 2
	n_queimar = _dens("queimar", n_queimar) if n_queimar > 0 else 0   # r21b: a Torre G alivia o fogo (cada objeto é uma viagem ao atanor)
	for k in n_queimar:
		var pq: Vector2 = _ponto_chao(rng, 0.35, ocupados, 0.4)
		ocupados.append([pq, 0.35])
		var nq := "p_queimar_cabra" if sin == "roubo" else "p_queimar_escama"
		var tq := Vector3(0.65, 0.06, 0.08) if sin == "roubo" else Vector3(0.5, 0.05, 0.42)
		if sin == "roubo" and k == 1:
			nq = "p_queimar_carta"   # r10: no G do roubo, a 2ª prova a queimar é a carta lacrada
			tq = Vector3(0.22, 0.02, 0.15)
		provas.append({"tipo": "queimar", "nome": nq, "forma": "caixa", "tam": tq, "pos": Vector3(pq.x, 0.3, pq.y), "sup": "chao", "rot": rng.randf_range(0.0, TAU)})
	# r16 (D037): provas do cenário ("ambiente"), independentes do acontecimento: somam ao kit
	for a: Dictionary in _cen.get("ambiente", []):
		var na: int = int((a["n"] as Array)[ti])
		for k in na:
			var t2: Array = a.get("tam", [0.3, 0.3, 0.3])
			var pa: Dictionary = {}
			_so_sala = str(a.get("sala", ""))
			match str(a["tipo"]):
				"queimar":
					var pq2: Vector2 = _ponto_chao(rng, 0.35, ocupados, 0.4)
					ocupados.append([pq2, 0.35])
					pa = {"tipo": "queimar", "forma": "caixa", "pos": Vector3(pq2.x, 0.3, pq2.y), "tam": Vector3(float(t2[0]), float(t2[1]), float(t2[2])),
						"sup": "chao", "rot": rng.randf_range(0.0, TAU)}
				"guardar_selo":
					# r20: o livro-selo (violeta): guardado na estante da galeria, gira a estante-atalho
					var ps: Vector2 = _ponto_chao(rng, 0.25, ocupados, 0.4)
					ocupados.append([ps, 0.25])
					pa = {"tipo": "guardar", "classe": "livro", "forma": FORMA_GUARDAR["livro"][0], "tam": FORMA_GUARDAR["livro"][1],
						"pos": Vector3(ps.x, 0.3, ps.y), "sup": "chao", "rot": rng.randf_range(0.0, TAU), "forma_lugar": "livro", "selo": true,
						"cor": [0.55, 0.2, 0.85]}
				"mancha":
					var pm: Vector2 = _ponto_chao(rng, 0.45, ocupados)
					ocupados.append([pm, 0.4])
					var km := rng.randf_range(0.85, 1.05)
					pa = {"tipo": "mancha", "pos": Vector3(pm.x, 0.0, pm.y), "normal": Vector3.UP, "sup": "chao",
						"tam": Vector3(float(t2[0]) * km, float(t2[1]) * km, 0), "rot": rng.randf_range(0.0, TAU)}
				"resto":
					var pr2: Vector2 = _ponto_chao(rng, 0.3, ocupados, 0.4)
					ocupados.append([pr2, 0.3])
					pa = {"tipo": "resto", "forma": str(a.get("forma", "caixa")), "pos": Vector3(pr2.x, 0.3, pr2.y),
						"tam": Vector3(float(t2[0]), float(t2[1]), float(t2[2])), "sup": "chao", "rot": rng.randf_range(0.0, TAU)}
				"dano":
					var td2 := Vector3(float(t2[0]), float(t2[1]), float(t2[2]))
					if bool(a.get("parede", false)):
						pa = _dano_parede(rng, str(a["nome"]), td2, 1.3, paredes_ocup)
						pa["face"] = "frente"
					else:
						var pd2: Vector2 = _ponto_dano(rng, 0.6, ocupados)
						ocupados.append([pd2, 0.6])
						pa = {"tipo": "dano", "pos": Vector3(pd2.x, td2.y * 0.5, pd2.y), "tam": td2, "normal": Vector3.UP, "sup": "chao", "face": "topo"}
					pa["pregos"] = n_pregos
			_so_sala = ""
			if pa.is_empty():
				continue
			pa["nome"] = str(a["nome"])
			if a.has("cor"):
				pa["cor"] = a["cor"]
			pa["id"] = provas.size()
			var ig := -1
			for q in provas.size():
				if str((provas[q] as Dictionary)["tipo"]) == "goteira":
					ig = q
					break
			if str(pa["tipo"]) == "dano" and ig >= 0:
				provas.insert(ig, pa)   # danos antes da goteira (ordem dos pregos que o robô lê)
			else:
				provas.append(pa)
	# r10: arte do lote 1 por nome (decal nas manchas, modelo nos restos, danos e queimar)
	var rng_a := RandomNumberGenerator.new()
	rng_a.seed = seed_c + 1010
	for p: Dictionary in provas:
		var ar := arte_de(str(p["nome"]), rng_a)
		if ar.is_empty():
			continue
		var t3: Vector3 = ar[1]
		match str(p["tipo"]):
			"mancha":
				p["decal"] = ar[0]
				if str(p["nome"]) == "p_mancha_dragao":
					var k2 := rng_a.randf_range(0.8, 1.05)
					p["tam"] = Vector3(k2, k2, 0)
			"resto", "queimar":
				p["modelo"] = ar[0]
				p["forma"] = "modelo"
				p["tam"] = t3
			"dano", "goteira":
				p["modelo"] = ar[0]
				var cy: float = (p["pos"] as Vector3).y
				if str(p.get("sup", "")) == "chao":
					cy = t3.y * 0.5
				elif str(p["tipo"]) == "goteira":
					cy = 3.0 - t3.y * 0.5
				p["pos"] = Vector3((p["pos"] as Vector3).x, cy, (p["pos"] as Vector3).z)
				p["tam"] = t3
	# --- valores ---
	var pedido := 0
	for p: Dictionary in provas:
		var v := 0
		match p["tipo"]:
			"mancha":
				v = int(round(rng.randi_range(Feel.i("mancha_min"), Feel.i("mancha_max")) * mult_mancha))
				if sin == "roubo":
					v = int(round(v * Feel.f("pegada_frac")))
			"brasa":
				v = int(round(Feel.i("brasa_valor") * mult_mancha))
			"resto":
				v = rng.randi_range(Feel.i("resto_min"), Feel.i("resto_max"))
			"guardar":
				v = rng.randi_range(Feel.i("guardar_min"), Feel.i("guardar_max"))
			"queimar":
				v = rng.randi_range(Feel.i("queimar_min"), Feel.i("queimar_max"))
			"dano", "goteira":
				v = rng.randi_range(Feel.i("dano_min"), Feel.i("dano_max"))
		v = int(round(v * mult_valor))
		p["valor"] = v
		pedido += v
	# r12 (nó Letra Miúda): uma prova dourada vale o triplo
	if Jogo.tem("letra_dourada") and not provas.is_empty():
		var kd := rng.randi_range(0, provas.size() - 1)
		var pd: Dictionary = provas[kd]
		var extra := int(round(int(pd["valor"]) * (Feel.f("letra_dourada_mult") - 1.0)))
		pd["valor"] = int(pd["valor"]) + extra
		pd["dourada"] = true
		pedido += extra
	c["pedido"] = pedido
	# --- artefato (1 por contrato; segurar até a carroça) ---
	# r8: o artefato fica escondido longe da carroça (o melhor de alguns sorteios)
	var carro := Vector2(_cen["carroca"].x, _cen["carroca"].z)
	var pa: Vector2 = _ponto_chao(rng, 0.35, ocupados, 0.5)
	for tent in 6:
		var pb2: Vector2 = _ponto_chao(rng, 0.35, ocupados, 0.5)
		if pb2.distance_to(carro) > pa.distance_to(carro):
			pa = pb2
	if str(_cen.get("id", "")) == "torre" and (_cen["salas"] as Dictionary).has("terraco"):
		# r21c (D043): no G da Torre o artefato nasce no laboratório, no lado oeste (θ 224°, r 2,45),
		# fora do caminho do atanor (θ 335°) e da escadinha (θ 214°, r 2,0); o terraço fica com o jardim e o telescópio
		var lab: Dictionary = (_cen["salas"] as Dictionary).get("laboratorio", {})
		var dx := float(lab.get("virtual_dx", 100.0))
		pa = Vector2(dx + 2.45 * cos(deg_to_rad(224.0)), 2.45 * sin(deg_to_rad(224.0)))   # r21d: r 2,45 (a 2,85 ficava colado na borda)
	ocupados.append([pa, 0.35])
	_so_sala = ""
	var art := {"tipo": "artefato", "nome": "art_" + sin, "pos": Vector3(pa.x, 0.4, pa.y), "sup": "chao", "rot": rng.randf_range(0.0, TAU),
		"valor": int(round(pedido * Feel.f("artefato_frac")))}
	match sin:
		"slime":
			art["forma"] = "bolha"
			art["tam"] = Vector3(0.34, 0.44, 0.34)
		"gigante":
			art["forma"] = "capsula"
			art["tam"] = Vector3(0.5, 1.1, 0.5)
		"dragao":
			art["forma"] = "caixa"
			art["tam"] = Vector3(0.28, 0.22, 0.22)
		"roubo":
			# o "tesouro roubado" escondido em cima do barril
			art["forma"] = "caixa"
			art["tam"] = Vector3(0.4, 0.26, 0.28)
			art["pos"] = Sala.MODELOS["barril"][0] + Vector3(0, 1.05, 0)
			art["no_barril"] = true
	var aa := arte_de(str(art["nome"]), rng)
	if not aa.is_empty():
		art["modelo"] = aa[0]
		art["forma"] = "modelo"
		art["tam"] = aa[1]
		if not art.get("no_barril", false):
			art["pos"] = Vector3((art["pos"] as Vector3).x, (aa[1] as Vector3).y * 0.5 + 0.02, (art["pos"] as Vector3).z)
		else:
			art["pos"] = Sala.MODELOS["barril"][0] + Vector3(0, 0.92 + (aa[1] as Vector3).y * 0.5, 0)
	c["artefato"] = art
	_desvirtualizar(provas, art)
	var t_base: float = Feel.f("tempo_" + tam)
	if clausulas.has("contrato_relampago"):
		t_base -= Feel.f("relampago_tempo")
	c["tempo"] = t_base
	for k in provas.size():
		(provas[k] as Dictionary)["id"] = k
	# r5: a fala do segurado (narrativa.json) escolhe o segurado e a pista secreta do contrato
	var fala := Narrativa.escolher_fala(sin, rng, cen_id)
	if not fala.is_empty():
		c["fala"] = fala
		c["segurado_id"] = str(fala["segurado"])
		c["segurado"] = maxi(0, Narrativa.SEGURADOS.find(str(fala["segurado"])))
		c["pista"] = str(fala.get("pista", ""))
	return c


## r12 (nó Contrato Duplo): soma os kits de dois acontecimentos diferentes no mesmo local.
static func gerar_duplo(seed_c: int, dia: int, clausulas: Array, cen_id := "forja") -> Dictionary:
	var a := gerar_seed(seed_c, dia, clausulas, cen_id)
	var s2 := seed_c
	var b := {}
	for k in 12:
		s2 = hash([s2, "b"])
		b = gerar_seed(s2, dia, clausulas, cen_id)
		if b["sinistro"] != a["sinistro"]:
			break
	var n0 := (a["provas"] as Array).size()
	for p: Dictionary in b["provas"]:
		var q := p.duplicate()
		q["id"] = n0 + int(p["id"])
		q["sin"] = b["sinistro"]
		(a["provas"] as Array).append(q)
	a["pedido"] = int(a["pedido"]) + int(b["pedido"])
	a["duplo"] = true
	a["sinistro2"] = b["sinistro"]
	return a


## r4: versão arriscada de um contrato: valores +Feel.arriscado_valor (o tempo não muda: pin do dono).
static func tornar_arriscado(c: Dictionary) -> void:
	var m := 1.0 + Feel.f("arriscado_valor")
	var pedido := 0
	for p: Dictionary in c["provas"]:
		p["valor"] = int(round(int(p["valor"]) * m))
		pedido += int(p["valor"])
	c["pedido"] = pedido
	(c["artefato"] as Dictionary)["valor"] = int(round(pedido * Feel.f("artefato_frac")))


## Ações que o contrato pede, na ordem do ícone do escritório (r3: 1 linha com ícones).
static func acoes(c: Dictionary) -> Array:
	var tem := {}
	for p: Dictionary in c["provas"]:
		match p["tipo"]:
			"mancha", "brasa": tem["esfregar"] = true
			"resto": tem["jogar"] = true
			"dano", "goteira": tem["consertar"] = true
			"guardar": tem["guardar"] = true
			"queimar": tem["queimar"] = true
	tem["levar"] = true
	return ["esfregar", "jogar", "consertar", "guardar", "queimar", "levar"].filter(func(a: String) -> bool: return tem.has(a))


static func _livre_chao(p: Vector2, r: float, ocupados: Array) -> bool:
	for s: Dictionary in Cenario.salas_provas(_cen):
		for q: Rect2 in s.get("sem_provas", []):
			# r18: dano de chão (vira obstáculo) deixa uma passagem até o canal, a escada e o mezanino
			var g := r + 0.65 if (_so_dano and _folga and str(_cen.get("id", "")) == "moinho") else r * 0.5
			if q.grow(g).has_point(p):
				return false
		for o: Array in s["obst"]:
			# r17: dano de chão vira obstáculo; deixa ao menos 0,65 m de passagem até o vizinho (a cápsula tem 0,6)
			if p.distance_to(o[0]) < float(o[1]) + (r + 0.65 if _so_dano and _folga and str(_cen.get("id", "")) == "moinho" else r * 0.7):
				return false
	var folga := _so_dano and _folga and str(_cen.get("id", "")) == "moinho"
	for o: Array in ocupados:
		if p.distance_to(o[0]) < ((float(o[1]) + r + 0.65) if folga else (float(o[1]) + r) * 0.85):
			return false
	return true


## r16: dano de chão vira obstáculo (a peça consertada fica): não vai para sala com "danos_chao": false
## (o celeiro do moinho, onde as pilhas de sacos deixam corredores estreitos).
static var _so_dano := false
static var _ti := 0
static var _so_sala := ""   # r20: prova do cenário presa a uma sala (a erva nasce no terraço)


## r19 (regra 5 do estudo): o cenário pode ter menos provas do acontecimento ("densidade" por tipo, P/M/G).
## A Forja não tem a chave: fica igual.
static func _dens(tipo: String, n: int) -> int:
	var f: Array = (_cen.get("densidade", {}) as Dictionary).get(tipo, [])
	if f.is_empty() or n <= 0:
		return n
	return maxi(1, int(round(n * float(f[_ti]))))
static var _folga := true   # r19: a folga de passagem cai no fallback; o filtro de sala ("danos_chao") não


static func _ponto_dano(rng: RandomNumberGenerator, r: float, ocupados: Array, margem := 0.0) -> Vector2:
	_so_dano = true
	var p := _ponto_chao(rng, r, ocupados, margem)
	if str(_cen.get("id", "")) == "moinho" and absf(p.x) < 3.0 and p.y > -9.0 and p.y < 3.0:
		# r19: no salão do moinho as margens têm 2 m; o dano de chão encosta na parede e deixa a faixa da água livre
		_folga = false
		var lado := signf(p.x if absf(p.x) > 0.01 else 1.0)
		for tent in 12:   # a mesma altura na parede do lado, depois a outra margem, depois outro z
			var zq := p.y if tent < 2 else rng.randf_range(-8.3, 2.3)
			var q := Vector2((3.0 - r - 0.05) * (lado if tent % 2 == 0 else -lado), zq)
			if _livre_chao(q, r, ocupados):
				p = q
				break
		_folga = true
	_so_dano = false
	return p


## r20: salas de andar de cima ficam a x + virtual_dx no sorteio; aqui voltam para o lugar e a altura delas.
## No G da Torre, as provas do terraço se dividem entre os 4 canteiros (diferença de no máximo 1).
static func _desvirtualizar(provas: Array, art: Dictionary) -> void:
	var virt: Array = []
	for sid: String in _cen["ordem"]:
		var sl: Dictionary = _cen["salas"][sid]
		if sl.has("virtual_dx"):
			virt.append([float(sl["virtual_dx"]), float(sl.get("andar_y", 0.0)), sid])
	if virt.is_empty():
		return
	var todos: Array = provas.duplicate()
	todos.append(art)
	var no_terraco: Array = []
	for p: Dictionary in todos:
		var pos: Vector3 = p["pos"]
		for v: Array in virt:
			if absf(pos.x - float(v[0])) < 20.0:
				p["pos"] = Vector3(pos.x - float(v[0]), pos.y + float(v[1]), pos.z)
				p["andar"] = str(v[2])
				if str(v[2]) == "terraco" and str(p.get("sup", "")) == "chao" and str(p["tipo"]) != "artefato":
					no_terraco.append(p)
	# canteiros: rodízio (θ de cada faixa, raio 2,7..4,1), longe das divisórias
	var faixas := [[208.0, 228.0], [244.0, 318.0], [334.0, 408.0], [64.0, 124.0]]   # r21: o jardim espelhado (a espiral chega em θ 146)
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(["canteiros", provas.size()])
	for i in no_terraco.size():
		var p: Dictionary = no_terraco[i]
		var k := i % 4
		var fx: Array = faixas[k]
		var t := deg_to_rad(rng.randf_range(float(fx[0]), float(fx[1])))
		var r := rng.randf_range(3.05, 4.05) if k != 0 else rng.randf_range(2.95, 3.15)   # o canteiro 0 perde a faixa de fora para a espiral
		var y0: float = (p["pos"] as Vector3).y
		p["pos"] = Vector3(r * cos(t), y0, r * sin(t))
		p["canteiro"] = k
	if not no_terraco.is_empty():
		var por_k := [0, 0, 0, 0]
		for p: Dictionary in no_terraco:
			por_k[int(p["canteiro"])] += 1
		print("LAB canteiros provas=%s" % [por_k])


## Ponto livre no chão de uma das salas do cenário (sorteio pela área; so_teto: só salas cobertas).
static func _ponto_chao(rng: RandomNumberGenerator, r: float, ocupados: Array, margem := 0.0, so_teto := false) -> Vector2:
	var salas := Cenario.salas_provas(_cen, so_teto)
	if _so_sala != "":
		var ss := salas.filter(func(x: Dictionary) -> bool: return str(x.get("id", "")) == _so_sala)
		if not ss.is_empty():
			salas = ss
	if _so_dano:
		var sd := salas.filter(func(x: Dictionary) -> bool: return bool(x.get("danos_chao", true)))
		if not sd.is_empty():
			salas = sd
	var area := 0.0
	for s: Dictionary in salas:
		area += (s["rect"] as Rect2).get_area()
	var melhor := Vector2(1.5, 1.0)
	for tent in 80:
		var x := rng.randf() * area
		var sala: Dictionary = salas[0]
		for s: Dictionary in salas:
			x -= (s["rect"] as Rect2).get_area()
			if x <= 0.0:
				sala = s
				break
		var m := maxf(r * 0.6, margem) + 0.45
		if _so_dano and _folga and str(_cen.get("id", "")) == "moinho":
			m = r + 0.65   # r17: idem, longe da parede
		var rc: Rect2 = (sala["rect"] as Rect2).grow(-m)
		var p := Vector2(rng.randf_range(rc.position.x, rc.end.x), rng.randf_range(rc.position.y, rc.end.y))
		if _livre_chao(p, r, ocupados):
			return p
		melhor = p
	if _so_dano and _folga:
		# r17: sem lugar com folga de passagem, aceita a regra normal (antes do "melhor" que pode cair na mó)
		_folga = false
		var p2 := _ponto_chao(rng, r, ocupados, margem, so_teto)
		_folga = true
		return p2
	return melhor


static func _faixa_ok(u: float, meia: float, excl: Array) -> bool:
	for e: Array in excl:
		if u + meia > float(e[0]) and u - meia < float(e[1]):
			return false
	return true


static func _mancha_parede(rng: RandomNumberGenerator, w: float, h: float, ocup: Dictionary, so := "") -> Dictionary:
	for tent in 40:
		var pars := Cenario.todas_paredes(_cen)
		var ids: Array = pars.keys()
		var id: String = so if so != "" else ids[rng.randi_range(0, ids.size() - 1)]
		var pd: Dictionary = pars[id]
		var u := rng.randf_range(float(pd["u"][0]) + w * 0.5, float(pd["u"][1]) - w * 0.5)
		if not _faixa_ok(u, w * 0.5, pd["excl"]):
			continue
		var y := rng.randf_range(0.5 + h * 0.5, 1.95 - h * 0.5)
		var ok := true
		for o: Vector2 in ocup[id]:
			if absf(o.x - u) < w and absf(o.y - y) < h:
				ok = false
				break
		if not ok:
			continue
		(ocup[id] as Array).append(Vector2(u, y))
		var n: Vector3 = pd["normal"]
		var pos := Vector3(u, y, float(pd["plano"])) if absf(n.z) > 0.5 else Vector3(float(pd["plano"]), y, u)
		return {"pos": pos, "normal": n, "sup": id}
	return {}


static func _dano_parede(rng: RandomNumberGenerator, nome: String, tam: Vector3, y: float, ocup: Dictionary, so := "") -> Dictionary:
	for tent in 100:
		var id: String = so if so != "" else ["s", "l"][rng.randi_range(0, 1)]
		if tent >= 25:   # r17: a parede pedida não tem vão livre (o moinho ocupa a parede sul): tenta as outras
			var ids: Array = ["n", "o", "l", "s"].filter(func(x: String) -> bool: return Cenario.todas_paredes(_cen).has(x))
			id = ids[rng.randi_range(0, ids.size() - 1)]
		var pd: Dictionary = Cenario.todas_paredes(_cen)[id]
		var uu: Array = pd.get("u", [-2.4, 2.4])
		var u := rng.randf_range(float(uu[0]) + 0.4, float(uu[1]) - 0.4)   # r18: a parede do salão do moinho é comprida
		if not _faixa_ok(u, tam.x * 0.5 + 0.1, pd["excl"]):
			continue
		var livre := true
		for o: Vector2 in ocup[id]:   # r16: dois danos (ou dano e gosma) não se sobrepõem na mesma parede
			if absf(o.x - u) < tam.x * 0.5 + 0.45 and absf(o.y - y) < tam.y * 0.5 + 0.45:
				livre = false
				break
		if not livre and tent < 99:
			continue
		(ocup[id] as Array).append(Vector2(u, y))
		var n: Vector3 = pd["normal"]
		var pos := Vector3(u, y, float(pd["plano"])) if absf(n.z) > 0.5 else Vector3(float(pd["plano"]), y, u)
		pos += n * (tam.z * 0.5 + 0.02)
		return {"tipo": "dano", "nome": nome, "pos": pos, "tam": tam, "normal": n, "sup": id}
	return {"tipo": "dano", "nome": nome, "pos": Vector3(2.8, y, 1.5), "tam": tam, "normal": Vector3(-1, 0, 0), "sup": "l"}


## Texto do lugar da prova para o laudo: "no chão, perto da bigorna".
static func lugar(p: Dictionary) -> String:
	var pos: Vector3 = p.get("pos_atual", p["pos"])
	var sup: String = p.get("sup", "chao")
	var xz := Vector2(pos.x, pos.z)
	var cen: Dictionary = Cenario.atual if not Cenario.atual.is_empty() else Cenario.de("forja", "P")
	var sid := Cenario.sala_de(cen, xz)
	var sala: Dictionary = cen["salas"].get(sid, {})
	if sala.is_empty() or not (sala["rect"] as Rect2).grow(0.05).has_point(xz) or not bool(sala.get("provas", true)):
		return Txt.t("l_fora")
	var s1 := Txt.t({"chao": "l_chao", "teto": "l_teto", "n": "l_n", "s": "l_s", "o": "l_o", "l": "l_l"}.get(sup, "l_parede" if sup.length() == 2 else "l_chao"))
	var melhor := "perto_meio"
	var md := 1.3
	var marcos: Dictionary = sala["marcos"]
	for k: String in marcos.keys():
		var d: float = xz.distance_to(marcos[k])
		if d < md:
			md = d
			melhor = k
	if sid != "oficina":
		return "%s, %s" % [s1, Txt.t(str(sala["nome"])) if melhor == "perto_meio" else Txt.t(melhor)]
	return "%s, %s" % [s1, Txt.t(melhor)]
