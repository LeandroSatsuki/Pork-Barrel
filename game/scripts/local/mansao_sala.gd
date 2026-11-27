class_name MansaoSala
extends RefCounted
## r29 (CR-08, conceito/mansao-r2.md): o greybox da Mansão do Barão, P e M. Uma casa: o salão de gala com a lareira
## (o único fogo, ralo de ponto) e a escadaria; a cozinha com a pia corrida (ralo de linha na bancada do meio) e o
## fogão fechado; no M, o andar de cima (galeria + escritório, y 3,0) com a boca do monta-pratos (ralo de coluna,
## só restos, cai na pia). A porta de onda fica no alto da escadaria (de correr, sem verbo).
## A arte do lote 1 (assets/modelos/mansao/) entra onde já há peça; o resto é caixa na medida.

const DIR := "res://assets/modelos/mansao/"
const COR_PAREDE := Color("#2f4a3a")     # verde-garrafa
const COR_COZINHA := Color("#c8bea8")    # azulejo e cal da cozinha
const COR_MADEIRA := Color("#5a3220")    # madeira nobre
const COR_PISO := Color("#6e4a32")       # parquet
const COR_ARDOSIA := Color("#4a4e52")
const COR_PEDRA := Color("#8a8478")      # pátio
const COR_OURO := Color("#c8a040")
const COR_AGUA := Color("#3a7e9a")

var s: Node3D
var tem_cima := false
var porta_onda: StaticBody3D = null
var porta_onda_vis: Node3D = null
var lampada_mat: StandardMaterial3D
var faixa_luz: MeshInstance3D
var placa_faltam: Label3D


func montar(sala: Node3D) -> void:
	s = sala
	var cen: Dictionary = s.cen
	tem_cima = (cen["salas"] as Dictionary).has("galeria")
	var b := Cenario._bruto("mansao")
	s.boca = Cenario.v3(b.get("lareira", [2.0, 0.45, -2.55]))
	s.boca_frente = Vector3(0, 0, 1)
	# --- chão ---
	_chao(Vector3(8.0, 0.2, 6.5), Vector3(0, -0.1, 0.25), COR_PISO, "piso_parquet_2x2", Rect2(-4.0, -3.0, 8.0, 6.5))
	_chao(Vector3(7.0, 0.2, 5.5), Vector3(-8.0, -0.1, -0.25), COR_ARDOSIA, "piso_ardosia_2x2", Rect2(-11.5, -3.0, 7.0, 5.5))
	_caixa_recuada(Vector3(0.5, 0.2, 5.5), Vector3(-4.25, -0.1, -0.25), COR_PISO)       # soleira da porta salão–cozinha
	_caixa_recuada(Vector3(2.0, 0.2, 1.0), Vector3(-9.0, -0.1, 3.0), COR_PEDRA)         # vestíbulo de serviço
	_caixa_recuada(Vector3(16.0, 0.2, 5.5), Vector3(-3.5, -0.1, 6.25), COR_PEDRA)       # pátio da chegada
	# --- paredes do salão (5,5 m) ---
	var hs := 5.5
	_parede(Vector3(8.6, hs, 0.3), Vector3(0, hs / 2, -3.15), COR_PAREDE)                 # norte
	_parede(Vector3(3.3, hs, 0.3), Vector3(-2.45, hs / 2, 3.65), COR_PAREDE)              # sul, oeste da porta
	_parede(Vector3(3.3, hs, 0.3), Vector3(2.45, hs / 2, 3.65), COR_PAREDE)               # sul, leste da porta
	_parede(Vector3(1.6, hs - 2.6, 0.3), Vector3(0, 2.6 + (hs - 2.6) / 2, 3.65), COR_PAREDE)   # verga da porta da frente
	_parede(Vector3(0.3, hs, 6.8), Vector3(4.15, hs / 2, 0.25), COR_PAREDE)               # leste
	_caixa(Vector3(8.6, 0.2, 6.8), Vector3(0, hs + 0.1, 0.25), COR_MADEIRA.darkened(0.3), false)   # forro do salão
	# oeste (x −4,5..−4,0): porta da cozinha (z −1,6..−0,6, 2,2 m) e, no alto da escadaria, o vão da galeria
	_parede(Vector3(0.5, hs, 4.1), Vector3(-4.25, hs / 2, 1.45), COR_PAREDE)
	_parede(Vector3(0.5, hs - 2.2, 1.0), Vector3(-4.25, 2.2 + (hs - 2.2) / 2, -1.1), COR_PAREDE)
	_parede(Vector3(0.5, 3.0, 1.4), Vector3(-4.25, 1.5, -2.3), COR_PAREDE)
	_parede(Vector3(0.5, hs - 5.2, 1.4), Vector3(-4.25, 5.2 + (hs - 5.2) / 2, -2.3), COR_PAREDE)
	if not tem_cima:
		_parede(Vector3(0.5, 2.2, 1.4), Vector3(-4.25, 3.0 + 1.1, -2.3), COR_PAREDE)   # P: o andar de cima não existe
	# --- cozinha (2,8 m; laje em 2,8..3,0) ---
	var hc := 2.8
	var htopo := 5.5 if tem_cima else 3.0
	if not _parede_norte_com_bilhar(htopo):
		_parede(Vector3(7.3, htopo, 0.3), Vector3(-8.0, htopo / 2, -3.15), COR_COZINHA)          # norte (+ andar de cima)
	if _arte_m("fachada_ala_oeste"):
		s.caixa_colisao(Vector3(0.3, htopo, 5.8), Vector3(-11.65, htopo / 2, -0.25))   # r36: a peça da arte veste (e vira chaminé em cima)
	else:
		_parede(Vector3(0.3, htopo, 5.8), Vector3(-11.65, htopo / 2, -0.25), COR_COZINHA)        # oeste
	_parede(Vector3(2.0, hc, 0.3), Vector3(-10.5, hc / 2, 2.65), COR_COZINHA)                # sul, oeste da porta de serviço
	_parede(Vector3(4.0, hc, 0.3), Vector3(-6.5, hc / 2, 2.65), COR_COZINHA)                 # sul, leste
	_parede(Vector3(1.0, 0.6, 0.3), Vector3(-9.0, 2.5, 2.65), COR_COZINHA)                   # verga
	if tem_cima and bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR + "laje_cima.glb"):
		s.caixa_colisao(Vector3(7.0, 0.2, 5.5), Vector3(-8.0, 2.906, -0.25))   # r30: a laje_cima da arte cobre; r38b: topo em 3,006, 1 mm acima do parquet novo (a papelada, de 4 cm, afundava nele)
	else:
		_caixa(Vector3(7.0, 0.2, 5.5), Vector3(-8.0, 2.9, -0.25), COR_MADEIRA)                   # laje: teto da cozinha e piso de cima
	_caixa(Vector3(0.5, 0.2, 1.3), Vector3(-4.25, 2.9, -2.35), COR_MADEIRA)                   # piso do vão no alto da escadaria
	# --- andar de cima (M): galeria + escritório ---
	if tem_cima:
		# r34 (arte placeholder): com as paredes de cima da arte, as 3 caixas verdes ficam só de colisão
		var cima_arte := bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR + "parede_cima_2x25.glb")
		for cx: Array in [[Vector3(7.0, 2.5, 0.3), Vector3(-8.0, 4.25, 0.65)], [Vector3(0.3, 2.5, 1.4), Vector3(-7.5, 4.25, -2.3)],
				[Vector3(0.3, 0.5, 2.0), Vector3(-7.5, 5.25, -0.6)]]:
			if cima_arte:
				s.caixa_colisao(cx[0], cx[1])
			else:
				_parede(cx[0], cx[1], COR_PAREDE)
		# a escrivaninha do Barão contra a parede norte, longe da balaustrada
		if _g("escrivaninha_barao", Vector3(-9.5, 3.0, -2.55)) == null:
			_caixa(Vector3(2.0, 0.8, 0.9), Vector3(-9.5, 3.4, -2.55), COR_MADEIRA)
		else:
			s.caixa_colisao(Vector3(2.0, 0.8, 0.9), Vector3(-9.5, 3.4, -2.55))
		var lc := OmniLight3D.new()
		lc.light_color = Color(1.0, 0.82, 0.55)
		lc.light_energy = 1.1
		lc.omni_range = 5.0
		lc.position = Vector3(-8.0, 5.0, -1.2)
		s.add_child(lc)
	# --- escadaria (34,3°, 4,4 m no plano, ao longo da parede norte do salão) ---
	var ang := atan2(3.0, 4.4)
	var comp := 4.4 / cos(ang)
	var rampa: StaticBody3D = s.caixa_colisao(Vector3(comp, 0.2, 1.3), Vector3(-1.8, 1.5 - 0.1 / cos(ang), -2.35))
	rampa.rotation.z = -ang
	rampa.collision_layer = 32   # caminho só pela ligação (na grade do térreo é parede); o jogador anda nela (máscara 32)
	if _g("escadaria_gala", Vector3(0.4, 0, -3.0)) == null:
		var rm := _malha(Vector3(comp, 0.2, 1.3), COR_MADEIRA)
		rampa.add_child(rm)
	# balaustrada do lado aberto da escada (só o jogador): não se cai nem se entra embaixo dela
	var gb: StaticBody3D = s.caixa_colisao(Vector3(4.2, 6.0, 0.12), Vector3(-1.9, 3.0, -1.64))
	gb.collision_layer = 16
	var bal := _malha(Vector3(4.6, 0.08, 0.08), COR_OURO)
	bal.visible = not ResourceLoader.exists(DIR + "balaustrada_1m.glb") or not bool(Feel.FEEL.get("arte_noct", false))   # r30: a arte da balaustrada no lugar do corrimão
	s.add_child(bal)
	bal.position = Vector3(-1.8, 2.5, -1.64)
	bal.rotation.z = -ang
	# --- porta de onda (de correr, no alto da escadaria; sem verbo) ---
	if tem_cima:
		porta_onda = s.caixa_colisao(Vector3(0.2, 2.2, 1.3), Vector3(-4.25, 4.1, -2.35))
		porta_onda.name = "porta_onda"
		porta_onda_vis = _g("porta_onda_100", Vector3(-4.05, 3.0, -2.35))
		if porta_onda_vis:
			porta_onda_vis.rotation_degrees.y = 90.0
		else:
			porta_onda_vis = _malha(Vector3(0.12, 2.2, 1.3), COR_MADEIRA.lightened(0.15))
			s.add_child(porta_onda_vis)
			porta_onda_vis.position = Vector3(-4.1, 4.1, -2.35)
		# a lâmpada da sineta em cima da porta e a faixa de luz por baixo
		var lp := _malha(Vector3(0.12, 0.12, 0.12), COR_OURO)
		lampada_mat = lp.material_override
		lampada_mat.emission_enabled = true
		lampada_mat.emission = Color(1.0, 0.8, 0.3)
		lampada_mat.emission_energy_multiplier = 0.2
		s.add_child(lp)
		lp.position = Vector3(-3.95, 5.35, -2.35)
		faixa_luz = _malha(Vector3(0.05, 0.03, 1.1), Color(1.0, 0.85, 0.5))
		var fm: StandardMaterial3D = faixa_luz.material_override
		fm.emission_enabled = true
		fm.emission = Color(1.0, 0.8, 0.4)
		fm.emission_energy_multiplier = 2.0
		s.add_child(faixa_luz)
		faixa_luz.position = Vector3(-3.95, 3.02, -2.35)
	# --- lareira: o único fogo da casa (resto e fogo no mesmo lugar, como a fornalha) ---
	var lr := _g("lareira_gala", Vector3(2.0, 0, -3.0))
	if lr:
		var nb := lr.find_child("boca", true, false) as Node3D
		if nb:
			s.boca = nb.global_position
		s.caixa_colisao(Vector3(2.6, 0.3, 0.4), Vector3(2.0, 0.15, -2.8))   # r38 (arte do passeio): 2,6 m de largura (a soleira de 0,65 m fica sem colisão: com ela o que se joga na boca parava em cima)
	else:
		_caixa(Vector3(2.4, 0.3, 0.5), Vector3(2.0, 0.15, -2.75), COR_PEDRA.lightened(0.2))
		_caixa(Vector3(0.4, 1.4, 0.5), Vector3(0.95, 0.7, -2.75), COR_PEDRA.lightened(0.2))
		_caixa(Vector3(0.4, 1.4, 0.5), Vector3(3.05, 0.7, -2.75), COR_PEDRA.lightened(0.2))
		_caixa(Vector3(2.4, 0.3, 0.5), Vector3(2.0, 1.55, -2.75), COR_PEDRA.lightened(0.2), false)
	var brasa := _malha(Vector3(1.0, 0.25, 0.3), Color(1.0, 0.5, 0.15))
	var bm: StandardMaterial3D = brasa.material_override
	bm.emission_enabled = true
	bm.emission = Color(1.0, 0.45, 0.12)
	bm.emission_energy_multiplier = 2.5
	s.add_child(brasa)
	brasa.position = s.boca + Vector3(0, -0.25, -0.1)
	var fogo := OmniLight3D.new()
	fogo.light_color = Color(1.0, 0.55, 0.22)
	fogo.light_energy = 2.5
	fogo.omni_range = 6.0
	fogo.position = s.boca + Vector3(0, 0.4, 0.6)
	s.add_child(fogo)
	s.fogo = fogo
	# --- mesa do banquete; r38 (D084, mansao-r3 §2): a mesa de sinuca no lugar dela, com o triângulo de 7 lugares ---
	var sinuca := _g("mesa_sinuca", Vector3(0, 0, 0.8))
	if sinuca:
		s.caixa_colisao(Vector3(2.6, 0.85, 1.4), Vector3(0, 0.425, 0.8))
		var lug_b: Array = []
		for kb in 7:
			var nbola := sinuca.find_child("lugar_bola_%d" % kb, true, false) as Node3D
			if nbola:
				# a "frente" do lugar é o lado sul da mesa (o salão aberto): é de lá que se alcança o triângulo
				lug_b.append({"xf": nbola.global_transform, "forma": "*", "base": true, "normal": Vector3(0, 0, 1)})
		s.slots["bola"] = lug_b
	elif _g("mesa_banquete", Vector3(0, 0.375, 0.8)):
		s.caixa_colisao(Vector3(4.0, 0.75, 1.2), Vector3(0, 0.375, 0.8))
	else:
		_caixa(Vector3(4.0, 0.75, 1.2), Vector3(0, 0.375, 0.8), COR_MADEIRA)
	# --- cozinha: a pia corrida (2 bancadas na ilha do meio), o fogão fechado, o duto do monta-pratos ---
	for bc: Array in [["bancada_pia_a", Vector3(-9.65, 0, 0.25), Vector3(2.1, 0.85, 0.9)], ["bancada_pia_b", Vector3(-6.8, 0, 0.25), Vector3(1.6, 0.85, 0.9)]]:
		var p: Vector3 = bc[1]
		var t: Vector3 = bc[2]
		if _g(str(bc[0]), p) != null:
			s.caixa_colisao(t, p + Vector3(0, t.y / 2, 0))
		else:
			_caixa(t, p + Vector3(0, t.y / 2, 0), Color("#d8d4ca"))
			var ag := _malha(Vector3(t.x - 0.2, 0.02, 0.45), COR_AGUA)
			s.add_child(ag)
			ag.position = p + Vector3(0, t.y + 0.01, 0)
	if _g("fogao_fechado", Vector3(-9.7, 0, -2.55)) != null:
		s.caixa_colisao(Vector3(1.65, 1.0, 0.85), Vector3(-9.7, 0.5, -2.55))
		# r38 (D082, "cozinha legível"): o fogão é o ponto focal: prateleira de cobre e réstias na parede norte,
		# louça na parede oeste, a mesa de trabalho com comida no meio
		var pc := _g("prateleira_cobre", Vector3(-8.0, 0.9, -2.98))   # (em −7,6 entrava no quadro de ferramentas)
		var pl2 := _g("prateleira_louca", Vector3(-11.48, 1.0, -1.0))
		if pl2:
			pl2.rotation_degrees.y = 90.0
		# r38z: a mesa ia em x −6,6, na frente do quadro de ferramentas (x −7,15..−5,85): o quadro ficava atrás dela.
		# Desceu para a frente do fogão, que é o ponto focal; o corredor da pia (z −1,15..−0,2) continua livre.
		# r38b: em (−8,3; −1,55) o corredor até a pia ficava com 0,95 m e o robô com o artefato no colo entalava;
		# encostada no fogão (z −2,15..−1,35) ele volta a ter 1,15 m
		if _g("mesa_trabalho", Vector3(-8.1, 0, -1.75)):
			s.caixa_colisao(Vector3(1.6, 0.85, 0.8), Vector3(-8.1, 0.425, -1.75))
		for rx: float in [-10.9, -5.4]:
			_g("restia", Vector3(rx, 2.1, -2.97))
		if pc == null:
			pass
	else:
		_caixa(Vector3(1.65, 1.0, 0.85), Vector3(-9.7, 0.5, -2.55), Color("#2a2a2e"))
	var mp := _g("monta_pratos", Vector3(-11.1, 0, 0.25))
	if mp:
		mp.rotation_degrees.y = 90.0
		s.caixa_colisao(Vector3(0.8, htopo, 0.9), Vector3(-11.1, htopo / 2, 0.25)).collision_layer = 1
	else:
		_caixa(Vector3(0.8, htopo, 0.9), Vector3(-11.1, htopo / 2, 0.25), COR_OURO.darkened(0.3))
	# o quadro de campainhas na parede leste da cozinha, com a plaquinha "faltam N"
	var qc := _g("quadro_campainhas", Vector3(-4.57, 1.5, 1.5))   # r30: na frente do módulo de parede
	if qc:
		qc.rotation_degrees.y = -90.0
	else:
		_caixa(Vector3(0.05, 0.7, 0.95), Vector3(-4.52, 1.6, 1.5), COR_MADEIRA, false)
	placa_faltam = Label3D.new()
	placa_faltam.text = ""
	placa_faltam.pixel_size = 0.006
	placa_faltam.font_size = 32
	placa_faltam.modulate = Color(1.0, 0.85, 0.5)
	placa_faltam.position = Vector3(-4.6, 2.05, 1.5)
	placa_faltam.rotation_degrees.y = -90.0
	s.add_child(placa_faltam)
	# --- consertos e cenografia ---
	_g("guincho_lustre", Vector3(-3.98, 1.2, 2.4))
	# --- luz: noite de gala (o fogo da lareira é a âncora; uma omni no salão, uma na cozinha) ---
	var ls := OmniLight3D.new()
	ls.light_color = Color(1.0, 0.85, 0.6)
	ls.light_energy = 1.0
	ls.omni_range = 7.5
	ls.position = Vector3(0, 4.6, 0.5)
	s.add_child(ls)
	var lk := OmniLight3D.new()
	lk.light_color = Color(1.0, 0.9, 0.72)
	lk.light_energy = 1.1
	lk.omni_range = 6.0
	lk.position = Vector3(-8.0, 2.5, 0.0)
	if _arte_m("prateleira_cobre"):
		# r38 (D082): a luz da cozinha desce para cima do fogão e esquenta (a mesma omni, mudada de lugar)
		lk.light_color = Color(1.0, 0.74, 0.45)
		lk.light_energy = 1.3
		lk.position = Vector3(-9.0, 2.2, -1.6)
	s.add_child(lk)
	_kit_paredes()
	var lua := DirectionalLight3D.new()
	lua.light_color = Color(0.6, 0.66, 0.9)
	lua.light_energy = 0.35
	lua.rotation_degrees = Vector3(-50, 30, 0)
	s.add_child(lua)


## r30: o kit de paredes, forro e fachada da arte (assets/modelos/mansao/) na frente das caixas do greybox.
## A colisão continua a das caixas; cada módulo fica 2 cm na frente da face (sem z-fighting) e estica no comprimento
## do trecho (as portas do kit, esticadas, batem com os vãos do greybox).
func _kit_paredes() -> void:
	if not bool(Feel.FEEL.get("arte_noct", false)) or not ResourceLoader.exists(DIR + "parede_2x3.glb"):
		return
	var hc := 2.8
	# salão (5,5 m): 3 m de módulo + 2,5 m de parede de cima
	var sal: Array = [
		# [peça, a, b, normal]  (a → b ao longo da face)
		["parede_2x3", Vector2(-4, -3), Vector2(-2, -3), Vector2(0, 1)], ["parede_2x3", Vector2(-2, -3), Vector2(0, -3), Vector2(0, 1)],
		["parede_2x3", Vector2(0, -3), Vector2(2, -3), Vector2(0, 1)], ["parede_2x3", Vector2(2, -3), Vector2(4, -3), Vector2(0, 1)],
		["parede_2x3", Vector2(4, -3), Vector2(4, -1), Vector2(-1, 0)], ["parede_2x3", Vector2(4, -1), Vector2(4, 1), Vector2(-1, 0)],
		["parede_porta_2x3", Vector2(1.6, 3.5), Vector2(-1.6, 3.5), Vector2(0, -1)],
		["parede_2x3", Vector2(-4, 3.5), Vector2(-4, 1.7), Vector2(1, 0)], ["parede_2x3", Vector2(-4, 1.7), Vector2(-4, -0.1), Vector2(1, 0)],
		["parede_porta_2x3", Vector2(-4, -0.1), Vector2(-4, -2.1), Vector2(1, 0)], ["parede_2x3", Vector2(-4, -2.1), Vector2(-4, -3), Vector2(1, 0)],
	]
	for m: Array in sal:
		_modulo(str(m[0]), m[1], m[2], m[3], 0.0, 1.0)
	# r31b (lote 2): 3 janelas altas (5,5 m, vão de luar) no lugar dos módulos de 3 m + faixa de cima, com cortina
	var janelas: Array = [[Vector2(4, 1), Vector2(4, 3.5), Vector2(-1, 0)], [Vector2(4, 3.5), Vector2(1.6, 3.5), Vector2(0, -1)],
		[Vector2(-1.6, 3.5), Vector2(-4, 3.5), Vector2(0, -1)]]
	var tem_janela := ResourceLoader.exists(DIR + "parede_janela_alta_2x55.glb")
	for jn: Array in janelas:
		if tem_janela:
			_modulo("parede_janela_alta_2x55", jn[0], jn[1], jn[2], 0.0, 1.0)
			var meio: Vector2 = (Vector2(jn[0]) + Vector2(jn[1])) * 0.5
			var nn: Vector2 = jn[2]
			var ct := _g("cortina_veludo", Vector3(meio.x + nn.x * 0.06, 0, meio.y + nn.y * 0.06))
			if ct:
				ct.rotation.y = atan2(nn.x, nn.y)   # frente (+Z) para dentro do salão
				ct.scale = Vector3(minf(1.0, Vector2(jn[1] - jn[0]).length() / 2.7), 1.0, 1.0)
		else:
			_modulo("parede_2x3", jn[0], jn[1], jn[2], 0.0, 1.0)
			_modulo("parede_sup_2x25", jn[0], jn[1], jn[2], 3.0, 1.0)
	for m2: Array in [[Vector2(-4, -3), Vector2(0, -3), Vector2(0, 1)], [Vector2(0, -3), Vector2(4, -3), Vector2(0, 1)],
			[Vector2(4, -3), Vector2(4, 1), Vector2(-1, 0)],
			[Vector2(1.6, 3.5), Vector2(-1.6, 3.5), Vector2(0, -1)],
			[Vector2(-4, 3.5), Vector2(-4, 0.95), Vector2(1, 0)], [Vector2(-4, 0.95), Vector2(-4, -1.6), Vector2(1, 0)]]:
		_modulo("parede_sup_2x25", m2[0], m2[1], m2[2], 3.0, 1.0)
	if not tem_cima:
		_modulo("parede_sup_2x25", Vector2(-4, -1.6), Vector2(-4, -3), Vector2(1, 0), 3.0, 1.0)   # P: sem o vão da galeria
	# cozinha (2,8 m)
	var ky := hc / 3.0
	for m3: Array in [
			["parede_cozinha_2x3", Vector2(-11.5, -3), Vector2(-9.75, -3), Vector2(0, 1)], ["parede_cozinha_2x3", Vector2(-9.75, -3), Vector2(-8, -3), Vector2(0, 1)],
			["parede_cozinha_2x3", Vector2(-8, -3), Vector2(-6.25, -3), Vector2(0, 1)], ["parede_cozinha_2x3", Vector2(-6.25, -3), Vector2(-4.5, -3), Vector2(0, 1)],
			["parede_cozinha_2x3", Vector2(-11.5, 2.5), Vector2(-11.5, 0.65), Vector2(1, 0)], ["parede_cozinha_2x3", Vector2(-11.5, 0.65), Vector2(-11.5, -1.2), Vector2(1, 0)],
			["parede_cozinha_2x3", Vector2(-11.5, -1.2), Vector2(-11.5, -3), Vector2(1, 0)],
			["parede_cozinha_2x3", Vector2(-4.5, 2.5), Vector2(-6.25, 2.5), Vector2(0, -1)], ["parede_cozinha_2x3", Vector2(-6.25, 2.5), Vector2(-8, 2.5), Vector2(0, -1)],
			["parede_cozinha_porta_2x3", Vector2(-8, 2.5), Vector2(-10, 2.5), Vector2(0, -1)], ["parede_cozinha_2x3", Vector2(-10, 2.5), Vector2(-11.5, 2.5), Vector2(0, -1)],
			["parede_cozinha_2x3", Vector2(-4.5, -3), Vector2(-4.5, -2.1), Vector2(-1, 0)], ["parede_cozinha_porta_2x3", Vector2(-4.5, -2.1), Vector2(-4.5, -0.1), Vector2(-1, 0)],
			["parede_cozinha_2x3", Vector2(-4.5, -0.1), Vector2(-4.5, 2.5), Vector2(-1, 0)]]:
		_modulo(str(m3[0]), m3[1], m3[2], m3[3], 0.0, ky)
	# forro: tábuas com vigas (o tabuado na face de baixo da laje; as vigas pendem 0,3 m)
	var x := -11.5
	while x < -4.51:
		var z := -3.0
		while z < 2.49:
			if tem_cima and z < 0.49:
				z += 2.0
				continue   # no M, embaixo do andar de cima o forro é a laje_cima
			var t := _g("teto_2x2", Vector3(x, hc - 0.02, z))
			if t:
				t.scale = Vector3(minf(2.0, -4.5 - x) / 2.0, 1.0, minf(2.0, 2.5 - z) / 2.0)
			z += 2.0
		x += 2.0
	x = -4.0
	while x < 3.99:
		var z2 := -3.0
		while z2 < 3.49:
			var t2 := _g("teto_2x2", Vector3(x, 5.48, z2))
			if t2:
				t2.scale = Vector3(1.0, 1.0, minf(2.0, 3.5 - z2) / 2.0)
			z2 += 2.0
		x += 2.0
	# andar de cima (M): papel de parede de 2,5 m e parquet
	if tem_cima:
		for m4: Array in [[Vector2(-11.5, -3), Vector2(-9.75, -3), Vector2(0, 1)], [Vector2(-9.75, -3), Vector2(-8, -3), Vector2(0, 1)],
				] + ([[Vector2(-8, -3), Vector2(-7.2, -3), Vector2(0, 1)], [Vector2(-6.0, -3), Vector2(-4.5, -3), Vector2(0, 1)]] if _arte_m("parede_bilhar_2x3") else
				[[Vector2(-8, -3), Vector2(-6.25, -3), Vector2(0, 1)], [Vector2(-6.25, -3), Vector2(-4.5, -3), Vector2(0, 1)]]) + [
				[Vector2(-11.5, 0.5), Vector2(-11.5, -3), Vector2(1, 0)]] + ([] if _arte_m("parede_cima_2x25") else [
				[Vector2(-4.5, 0.5), Vector2(-6.25, 0.5), Vector2(0, -1)], [Vector2(-6.25, 0.5), Vector2(-8, 0.5), Vector2(0, -1)],
				[Vector2(-8, 0.5), Vector2(-9.75, 0.5), Vector2(0, -1)], [Vector2(-9.75, 0.5), Vector2(-11.5, 0.5), Vector2(0, -1)]]):
			_modulo("parede_sup_2x25", m4[0], m4[1], m4[2], 3.0, 1.0)
		# r34 (arte placeholder): parede sul de cima (de oeste a leste: janela, lisa, janela, 1 m; giro 180°, pivô no
		# canto direito em z 0,75), a divisória de 2 faces e a verga da porta da galeria
		if _arte_m("parede_cima_2x25"):
			for pc: Array in [["parede_cima_janela_2x25", -9.5], ["parede_cima_2x25", -7.5], ["parede_cima_janela_2x25", -5.5], ["parede_cima_1x25", -4.5]]:
				var nc := _g(str(pc[0]), Vector3(float(pc[1]), 3.0, 0.75))
				if nc:
					nc.rotation_degrees.y = 180.0
					_emissivo(nc, ["janela_"], 0.2)
			var dv := _g("parede_cima_dupla_14", Vector3(-7.5, 3.0, -2.3))
			if dv:
				dv.rotation_degrees.y = 90.0
			var vg := _g("verga_cima_2x05", Vector3(-7.5, 5.0, -0.6))
			if vg:
				vg.rotation_degrees.y = 90.0
		_g("laje_cima", Vector3(-11.5, 3.0, -3.0))   # parquet em cima e caixotão embaixo (galeria + escritório)
		if _arte_m("parede_bilhar_2x3"):
			_modulo("parede_sup_2x25", Vector2(-7.2, -3), Vector2(-6.0, -3), Vector2(0, 1), 5.2, 0.12)   # verga da porta do bilhar
			_bilhar()
		# r33 (Mansão): o parquet de cima da laje_cima é o vermelho antigo; o piso novo (escuro) por cima, 5 mm acima
		var xp := -11.5
		while xp < -4.51:
			var zp := -3.0
			while zp < 0.49:
				var tp := _g("piso_parquet_2x2", Vector3(xp, 3.005, zp))
				if tp:
					tp.scale = Vector3(minf(2.0, -4.5 - xp) / 2.0, 1.0, minf(2.0, 0.5 - zp) / 2.0)
				zp += 2.0
			xp += 2.0
		# r33 (M5): o andar de cima não tinha teto (olhando para cima, o céu): o forro de tábua a 5,48 m
		xp = -11.5
		while xp < -4.51:
			var zt := -3.0
			while zt < 0.49:
				var tt := _g("teto_2x2", Vector3(xp, 5.48, zt))
				if tt:
					tt.scale = Vector3(minf(2.0, -4.5 - xp) / 2.0, 1.0, minf(2.0, 0.5 - zt) / 2.0)
				zt += 2.0
			xp += 2.0
		# r33: a divisória galeria | escritório (x −7,5) era um bloco verde chapado: papel de parede nas 2 faces
		for lado: Array in ([] if _arte_m("parede_cima_dupla_14") else [[-7.35, Vector2(1, 0)], [-7.65, Vector2(-1, 0)]]):
			var fx: float = lado[0]
			_modulo("parede_sup_2x25", Vector2(fx, -3.0), Vector2(fx, -1.6), lado[1], 3.0, 1.0)
			_modulo("parede_sup_2x25", Vector2(fx, -1.6), Vector2(fx, 0.4), lado[1], 5.0, 0.2)   # verga da porta
	# a fachada do pátio (a porta dela bate com a porta da frente do salão) e o lustre do salão
	var fa := _g("fachada", Vector3(0, 0, 3.82))
	if fa:
		_emissivo(fa, ["janela_"], 0.2)   # r35 (A2): as janelas acesas estouravam na noite
		s.caixa_colisao(Vector3(3.2, 6.0, 0.45), Vector3(-2.4, 3.0, 4.05))
		s.caixa_colisao(Vector3(3.2, 6.0, 0.45), Vector3(2.4, 3.0, 4.05))
	# r34 (M2): a ala da cozinha por fora (cascas na face de fora; pivô canto de baixo-esquerdo de trás, frente +Z)
	if _arte_m("fachada_ala_2x3"):
		for fa2: Array in [["fachada_ala_2x3", Vector3(-11.5, 0, 2.8)], ["fachada_ala_porta_1x3", Vector3(-9.5, 0, 2.8)],
				["fachada_ala_2x3", Vector3(-8.5, 0, 2.8)], ["fachada_ala_2x3", Vector3(-6.5, 0, 2.8)]]:
			_g(str(fa2[0]), fa2[1])
		if tem_cima:
			for fs: Array in [["fachada_ala_sup_janela_2x25", -11.5], ["fachada_ala_sup_2x25", -9.5], ["fachada_ala_sup_janela_2x25", -7.5], ["fachada_ala_sup_1x25", -5.5]]:
				var nfs := _g(str(fs[0]), Vector3(float(fs[1]), 3.0, 0.8))
				if nfs:
					_emissivo(nfs, ["janela_"], 0.2)
			_g("telhado_ala_7x2", Vector3(-11.5, 3.0, 0.8))
		# r35 (A4): a face oeste da ala, por fora, mostrava o verso do papel de parede de dentro: pedra da ala
		# (giro −90°: a frente para −X, o módulo corre em +Z a partir do pivô encostado na parede)
		var fo_oeste := _g("fachada_ala_oeste", Vector3(-11.65, 0, -0.25))   # r36 (A4): face oeste de pedra, chaminé e cunhal
		if fo_oeste:
			var nf := fo_oeste.find_child("fumaca", true, false) as Node3D
			var ch := Chama.new()   # fumaça leve da chaminé da cozinha (sem chama nem brasa)
			ch.sem_brasa = true
			ch.chama_ligada = false
			ch.fumaca_ligada = true
			ch.fumaca_base = 0.0
			ch.cor_fumaca = Color(0.55, 0.55, 0.6, 0.45)
			s.add_child(ch)
			ch.global_position = nf.global_position if nf else Vector3(-11.7, 6.95, 1.85)
		for zw: float in ([] if fo_oeste else [-3.0, -1.0, 1.0]):
			var fw := _g("fachada_ala_2x3", Vector3(-11.8, 0, zw))
			if fw:
				fw.rotation_degrees.y = -90.0
				if zw > 0.5:
					fw.scale.x = 0.9
		if tem_cima and fo_oeste == null:
			for zw2: float in [-3.0, -1.0]:
				var fw2 := _g("fachada_ala_sup_2x25", Vector3(-11.8, 3.0, zw2))
				if fw2:
					fw2.rotation_degrees.y = -90.0
	# r30: peças soltas do lote 1 (RELATORIO-ARTE da Mansão r1)
	_pecas_soltas()


## Um módulo do kit (pivô no canto de trás, embaixo; 2 m ao longo de +x, frente em +z) de a até b na face,
## com a normal para dentro da sala. Estica no comprimento; "ey" escala a altura (a cozinha tem 2,8 m).
## r30: as peças soltas do lote 1 que ainda eram caixa ou não existiam.
func _pecas_soltas() -> void:
	# r31b (lote 2): candelabros em pares a 1,6 m (emissivo nas chamas, sem omni nova)
	for cd: Array in [[Vector3(0.5, 1.6, -2.965), 0.0], [Vector3(3.5, 1.6, -2.965), 0.0], [Vector3(1.85, 1.6, 3.465), 180.0],
			[Vector3(-1.85, 1.6, 3.465), 180.0], [Vector3(-3.965, 1.6, 0.6), 90.0], [Vector3(-3.965, 1.6, 3.2), 90.0]]:
		var cdl := _g("candelabro_parede", cd[0])
		if cdl:
			cdl.rotation_degrees.y = float(cd[1])
			_emissivo(cdl, ["chama_"], 2.5)
	# fileira de 4 plaquinhas de funcionário na parede sul da cozinha, a 1,7 m (pivô no prego)
	for kp in 4:
		var pl := _g("placa_funcionario", Vector3(-5.3 - kp * 0.5, 1.9, 2.465))
		if pl:
			pl.rotation_degrees.y = 180.0
	# pátio: calçamento de paralelepípedo (troca a caixa de pedra) e a carruagem parada junto do portão
	if ResourceLoader.exists(DIR + "piso_patio_2x2.glb"):
		var px := -11.5
		while px < 4.49:
			var pz := 3.5
			while pz < 8.99:
				var tp := _g("piso_patio_2x2", Vector3(px, 0.005, pz))
				if tp:
					tp.scale = Vector3(minf(2.0, 4.5 - px) / 2.0, 1.0, minf(2.0, 9.0 - pz) / 2.0)
				pz += 2.0
			px += 2.0
	_mundo_fora()
	_estrelas()
	var cr := _g("carruagem", Vector3(-10.3, 0, 7.6))
	if cr:
		s.caixa_colisao(Vector3(3.85, 1.9, 1.5), Vector3(-10.3 + 0.88, 0.95, 7.6))
	# lustre consertado (8 chamas) pendurado no centro do salão; o guincho já está na parede oeste
	var lu := _g("lustre_gala", Vector3(0, 5.3, 0.4))
	if lu:
		_estado(lu, true)
		_emissivo(lu, ["chama_"], 3.0)
	_porta_frente()
	# bengaleiro junto da porta da frente (por dentro)
	var bg := _g("bengaleiro", Vector3(-1.5, 0, 3.2))
	if bg:
		bg.rotation_degrees.y = 180.0   # a frente para dentro do salão
		s.caixa_colisao(Vector3(0.5, 1.0, 0.48), Vector3(-1.5, 0.5, 3.2))
		_lugares(bg, "bengala", "lugar_bengala_%d", 3)   # r31b: a bengala se guarda aqui
	# P: o aparador fica consertado, de cenário (no M ele é o conserto que destrava a prata)
	if not tem_cima:
		var ap := _g("aparador_cristaleira", Vector3(4.0, 0, -1.7))
		if ap:
			ap.rotation_degrees.y = -90.0
			_estado(ap, true)
			s.caixa_colisao(Vector3(0.54, 1.9, 1.85), Vector3(3.73, 0.95, -1.7))
	else:
		var ep := _g("estante_pastas", Vector3(-11.5, 3.0, -1.8))
		if ep:
			ep.rotation_degrees.y = 90.0
			_lugares(ep, "pasta", "lugar_pasta_%d", 4)   # r31b: a pasta de apólices se guarda aqui
			s.caixa_colisao(Vector3(0.41, 1.8, 1.65), Vector3(-11.29, 3.9, -1.8))
		var es := s.get_node_or_null("mansao_escrivaninha_barao")
		if es:
			_estado(es, true)
			_emissivo(es, ["cupula"], 1.4)
	# pátio: portão na entrada (borda sul) e 2 lampiões ladeando a porta da frente
	var pt := _g("portao", Vector3(-4.5, 0, 8.9))
	if pt:
		pt.rotation_degrees.y = 180.0
	# r38 (arte do passeio): a fachada nova tem degraus até z 4,72; os lampiões saem de cima deles
	for xl: float in [-1.9, 1.9]:
		var la := _g("lampiao", Vector3(xl, 0, 5.0))
		if la:
			_emissivo(la, ["vidro"], 2.0)
			s.caixa_colisao(Vector3(0.3, 2.7, 0.3), Vector3(xl, 1.35, 5.0))
	# r38 (arte do passeio): limusine parada no pátio leste e canteiros de buxo (ladeando a porta e ao pé do muro sul)
	if _g("limusine", Vector3(1.6, 0, 7.5)):
		s.caixa_colisao(Vector3(6.2, 1.62, 1.8), Vector3(1.6, 0.81, 7.5))   # r38b: medidas da limusine refeita (6,2 × 1,8 × 1,62 m)
	for cp2: Vector3 in [Vector3(2.9, 0, 4.6), Vector3(-6.9, 0, 8.4)]:   # (o de oeste da porta fechava o caminho até a carroça)
		if _g("canteiro_2m", cp2):
			s.caixa_colisao(Vector3(2.0, 0.64, 0.76), cp2 + Vector3(0, 0.32, 0))
	# o quadro de campainhas e a porta de onda: lâmpadas e fresta emissivas
	var qc := s.get_node_or_null("mansao_quadro_campainhas")
	if qc:
		_emissivo(qc, ["lampada_"], 0.8)
	if porta_onda_vis:
		_emissivo(porta_onda_vis, ["lampada", "fresta"], 1.2)
	# a água da pia: o material animado do canal do Moinho
	for nb: String in ["mansao_bancada_pia_a", "mansao_bancada_pia_b"]:
		var bc := s.get_node_or_null(nb)
		if bc:
			# r35 (M3): o espelho de azulejo é de bancada de parede; aqui a bancada é ilha e o verso bege ficava em pé
			var az := bc.find_child("azulejo", true, false)
			if az is Node3D:
				(az as Node3D).visible = false
			var ag := bc.find_child("agua", true, false)
			if ag is MeshInstance3D:
				var tex := "res://assets/modelos/mansao/agua_pia_quadros.png"   # r34 (M4): a água de louça da arte
				var propria := ResourceLoader.exists(tex)
				if not propria:
					tex = "res://assets/modelos/moinho/exterior/agua_quadros.png"
				if ResourceLoader.exists(tex):
					var ma := StandardMaterial3D.new()
					ma.albedo_texture = load(tex) if propria else s._agua_viva(load(tex))   # o _agua_viva deixava ciano
					ma.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
					ma.texture_repeat = true
					ma.uv1_scale = Vector3(1.0 / 3.0, 1.0, 1.0)
					ma.roughness = 0.35
					s._agua_mats.append(ma)
					(ag as MeshInstance3D).material_override = ma


## r31b: os lugares de guardar de uma peça da arte (nós lugar_<classe>_N) viram slots da classe, com a frente da peça.
func _lugares(peca: Node3D, classe: String, fmt: String, n: int) -> void:
	var lug: Array = []
	var nz := peca.global_basis.z
	for k in range(1, n + 1):
		var no := peca.find_child(fmt % k, true, false) as Node3D
		if no:
			lug.append({"xf": no.global_transform, "forma": "*", "base": true, "normal": Vector3(nz.x, 0, nz.z).normalized()})
	s.slots[classe] = lug


## Estados de conserto da arte (nós irmãos estado_estragado / estado_consertado).
func _estado(n: Node, consertado: bool) -> void:
	var e := n.find_child("estado_estragado", true, false)
	var c := n.find_child("estado_consertado", true, false)
	if e:
		(e as Node3D).visible = not consertado
	if c:
		(c as Node3D).visible = consertado


## Emissivo na própria textura das malhas cujo nome começa por um dos prefixos (sem luz nova: teto de 5 omni).
func _emissivo(n: Node, prefixos: Array, energia: float) -> void:
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
		var ok := false
		for pf: String in prefixos:
			if str(mi.name).begins_with(pf):
				ok = true
		if not ok:
			continue
		var m3 := mi as MeshInstance3D
		if m3.mesh == null:
			continue
		for i in m3.mesh.get_surface_count():
			var mat := m3.mesh.surface_get_material(i)
			if mat is StandardMaterial3D:
				var c := (mat as StandardMaterial3D).duplicate() as StandardMaterial3D
				c.emission_enabled = true
				c.emission = Color(1, 1, 1)
				c.emission_texture = c.albedo_texture
				c.emission_energy_multiplier = energia
				m3.set_surface_override_material(i, c)


## r34 (M1, D071, arte placeholder): o pátio fecha num muro de jardim com hera; além dele ciprestes, 3 árvores e os
## telhados vizinhos acesos; o chão de fora é um gramado escuro de noite e o céu é o panorama de gala (sala.gd).
## Substitui o calçamento até o horizonte e o casario em cartão do r33.
func _mundo_fora() -> void:
	var chao := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(120, 120)
	chao.mesh = pm
	var mc := StandardMaterial3D.new()
	mc.albedo_color = Color("#0c1410")
	mc.roughness = 1.0
	chao.material_override = mc
	chao.position = Vector3(-3.5, -0.02, 6.0)
	chao.name = "gramado_fora"
	s.add_child(chao)
	if not _arte_m("muro_jardim_4m"):
		return
	for mu: Array in [[Vector3(-8.9, 0, 9.0), 0.0, 1.3], [Vector3(-0.9, 0, 9.0), 0.0, 0.9], [Vector3(2.7, 0, 9.0), 0.0, 0.9],
			[Vector3(4.75, 0, 6.25), 90.0, 1.375]]:
		var m := _g("muro_jardim_4m", mu[0])
		if m:
			m.rotation_degrees.y = float(mu[1])
			m.scale.x = float(mu[2])
			s.caixa_colisao(Vector3(4.06 * float(mu[2]), 2.4, 0.66) if float(mu[1]) == 0.0 else Vector3(0.66, 2.4, 4.06 * float(mu[2])), (mu[0] as Vector3) + Vector3(0, 1.2, 0))
	# r38 (D082, "feche o muro e coloque colisão"): o lado oeste do pátio era aberto (dava no lago e no vazio), o vão do
	# portão e a fresta de 0,75 m entre a casa e o muro leste também. Muro oeste da arte; portão e fresta com colisão
	var mo := _g("muro_jardim_4m", Vector3(-11.75, 0, 6.25))
	if mo:
		mo.rotation_degrees.y = 90.0
		mo.scale.x = 1.38
	s.caixa_colisao(Vector3(0.66, 2.4, 5.8), Vector3(-11.75, 1.2, 6.25))
	s.caixa_colisao(Vector3(3.7, 2.4, 0.4), Vector3(-4.5, 1.2, 9.0))     # o portão (fechado; a carroça entra antes do contrato)
	s.caixa_colisao(Vector3(0.9, 2.4, 0.4), Vector3(4.4, 1.2, 3.4))      # fresta entre a casa e o muro leste
	s.caixa_colisao(Vector3(0.4, 2.4, 0.9), Vector3(-11.75, 1.2, 3.3))   # quina da ala da cozinha com o muro oeste
	var k := 0
	for cp: Vector3 in [Vector3(-13, 0, 11.2), Vector3(-10, 0, 12.0), Vector3(-7, 0, 11.5), Vector3(-1.5, 0, 12.2), Vector3(1.5, 0, 11.0),
			Vector3(4.5, 0, 11.8), Vector3(7.5, 0, 11.4), Vector3(8, 0, 7), Vector3(7.6, 0, 3.5)]:
		var c := _g("cipreste_6m", cp)
		if c:
			c.scale = Vector3.ONE * (0.9 + 0.25 * float((k * 37) % 100) / 100.0)
			c.rotation_degrees.y = float(k * 53)
		k += 1
	for ar: Vector3 in [Vector3(-4.5, 0, 15), Vector3(10.5, 0, 14), Vector3(-15, 0, 15.5)]:
		var av := _g("arvore_jardim", ar)
		if av:
			av.rotation_degrees.y = ar.x * 13.0
	for tv: Array in [[Vector3(-18, 0, 34), 180.0, 1.0], [Vector3(-1, 0, 38), 180.0, 1.15], [Vector3(17, 0, 33), 180.0, 0.9], [Vector3(32, 0, 8), -90.0, 1.0]]:
		var t := _g("telhados_vizinhos_16m", tv[0])
		if t:
			t.rotation_degrees.y = float(tv[1])
			t.scale = Vector3.ONE * float(tv[2])
			_emissivo(t, ["janela_"], 0.3)


## r38 (D083, conceito/mansao-r3.md §6, arte D090): a Sala de Bilhar, ala nova a norte da galeria, no 2º andar.
## A arte desenhou a sala em z −8..−3; como a parede norte da casa ocupa z −3,3..−3,0, a sala inteira desce 0,3 m
## (BILHAR_DZ): o interior fica em z −8,3..−3,3 e a parede sul dela encosta na da casa. A porta da galeria fica
## centrada em x −6,6 (decisão do r38: em −6,0 entraria na parede leste). No P e no M a sala fica travada (fita).
const BILHAR_DZ := -0.3


## r38 (D082, "deixe algumas estrelas brilhando às vezes"): 36 estrelas em quads no alto do céu, pequenas, que
## cintilam: a cada 0,15 s umas 3 trocam de brilho (sem luz, sem sombra; um material por estrela).
func _estrelas() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 4242
	var mats: Array = []
	var raiz := Node3D.new()
	raiz.name = "estrelas"
	raiz.set_meta("sem_deco", true)
	s.add_child(raiz)
	for k in 36:
		var az := rng.randf_range(0.0, TAU)
		var el := rng.randf_range(deg_to_rad(18.0), deg_to_rad(70.0))
		var r := 110.0
		var p := Vector3(cos(el) * cos(az), sin(el), cos(el) * sin(az)) * r + Vector3(-3.5, 0, 0)
		var mi := MeshInstance3D.new()
		var q := QuadMesh.new()
		var tam := rng.randf_range(0.35, 0.8)
		q.size = Vector2(tam, tam)
		mi.mesh = q
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.albedo_color = Color(0.95, 0.95, 1.0, rng.randf_range(0.25, 0.7))
		m.disable_fog = true
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		raiz.add_child(mi)
		mi.position = p
		mats.append(m)
	var tm := Timer.new()
	tm.wait_time = 0.15
	tm.autostart = true
	raiz.add_child(tm)
	tm.timeout.connect(func() -> void:
		for i in 3:
			var mt: StandardMaterial3D = mats[rng.randi_range(0, mats.size() - 1)]
			mt.albedo_color.a = 1.0 if rng.randf() < 0.25 else rng.randf_range(0.2, 0.6))


func _bilhar() -> void:
	if not _arte_m("parede_bilhar_2x3"):
		return
	var dz := BILHAR_DZ
	var y0 := 3.0
	# piso (parquet, pivô no canto) e teto
	for ix in 3:
		for iz in 3:
			var px := -11.5 + 2.0 * ix
			var pz := -8.0 + 2.0 * iz + dz
			var sz := 0.5 if iz == 2 else 1.0
			var pq := _g("piso_parquet_2x2", Vector3(px, y0, pz))
			if pq:
				pq.scale = Vector3(1, 1, sz)
			var tt := _g("teto_2x2", Vector3(px, 6.0, pz))
			if tt:
				tt.scale = Vector3(1, 1, sz)
	s.caixa_colisao(Vector3(6.0, 0.2, 5.0), Vector3(-8.5, y0 - 0.1, -5.5 + dz))
	s.caixa_colisao(Vector3(6.5, 0.2, 5.5), Vector3(-8.5, 6.1, -5.5 + dz))
	# paredes de dentro: [peça, pivô x, pivô z, giro, escala X]
	var dentro: Array = [
		["parede_bilhar_1x3", -11.5, -8.25, 0.0, 0.5], ["parede_bilhar_janela_2x3", -11.0, -8.25, 0.0, 1.0],
		["parede_bilhar_1x3", -9.0, -8.25, 0.0, 1.0], ["parede_bilhar_janela_2x3", -8.0, -8.25, 0.0, 1.0],
		["parede_bilhar_1x3", -6.0, -8.25, 0.0, 0.5],
		["parede_bilhar_15x3", -11.75, -3.0, 90.0, 1.0], ["parede_bilhar_janela_2x3", -11.75, -4.5, 90.0, 1.0],
		["parede_bilhar_15x3", -11.75, -6.5, 90.0, 1.0],
		["parede_bilhar_2x3", -5.25, -8.0, -90.0, 1.0], ["parede_bilhar_2x3", -5.25, -6.0, -90.0, 1.0],
		["parede_bilhar_1x3", -5.25, -4.0, -90.0, 1.0],
		["parede_bilhar_2x3", -9.5, -2.75, 180.0, 1.0], ["parede_bilhar_2x3", -7.5, -2.75, 180.0, 1.0],
		["parede_bilhar_porta_2x3", -5.5, -2.75, 180.0, 1.0],
	]
	for pd: Array in dentro:
		var n := _g(str(pd[0]), Vector3(float(pd[1]), y0, float(pd[2]) + dz))
		if n:
			n.rotation_degrees.y = float(pd[3])
			n.scale.x = float(pd[4])
	# colisão das paredes (a sul é a da casa, com o vão da porta)
	s.caixa_colisao(Vector3(6.5, 3.0, 0.25), Vector3(-8.5, y0 + 1.5, -8.125 + dz))
	s.caixa_colisao(Vector3(0.25, 3.0, 5.5), Vector3(-11.625, y0 + 1.5, -5.5 + dz))
	s.caixa_colisao(Vector3(0.25, 3.0, 5.5), Vector3(-5.375, y0 + 1.5, -5.5 + dz))
	# por fora: cascas do 2º andar e o alpendre fechado embaixo; a oeste começa em z −8,35 (fecha a fresta da quina)
	var fora: Array = [
		["fachada_bilhar_1x3", -11.0, -8.25, 180.0, 0.75, y0], ["fachada_bilhar_janela_2x3", -9.0, -8.25, 180.0, 1.0, y0],
		["fachada_bilhar_1x3", -8.0, -8.25, 180.0, 1.0, y0], ["fachada_bilhar_janela_2x3", -6.0, -8.25, 180.0, 1.0, y0],
		["fachada_bilhar_1x3", -5.25, -8.25, 180.0, 0.75, y0],
		["fachada_ala_2x3", -9.5, -8.25, 180.0, 1.125, 0.0], ["fachada_ala_2x3", -7.5, -8.25, 180.0, 1.0, 0.0],
		["fachada_ala_2x3", -5.25, -8.25, 180.0, 1.125, 0.0],
		["fachada_bilhar_15x3", -11.75, -8.35, -90.0, 1.85 / 1.5, y0], ["fachada_bilhar_janela_2x3", -11.75, -6.5, -90.0, 1.0, y0],
		["fachada_bilhar_15x3", -11.75, -4.5, -90.0, 1.0, y0],
		["fachada_ala_2x3", -11.75, -8.35, -90.0, 2.35 / 2.0, 0.0], ["fachada_ala_2x3", -11.75, -6.0, -90.0, 1.0, 0.0],
		["fachada_ala_1x3", -11.75, -4.0, -90.0, 1.0, 0.0],
		["fachada_bilhar_2x3", -5.25, -3.0, 90.0, 1.0, y0], ["fachada_bilhar_2x3", -5.25, -5.0, 90.0, 1.0, y0],
		["fachada_bilhar_1x3", -5.25, -7.0, 90.0, 1.0, y0],
		["fachada_ala_2x3", -5.25, -3.0, 90.0, 1.0, 0.0], ["fachada_ala_2x3", -5.25, -5.0, 90.0, 1.0, 0.0],
		["fachada_ala_1x3", -5.25, -7.0, 90.0, 1.0, 0.0],
	]
	for pf: Array in fora:
		var nf := _g(str(pf[0]), Vector3(float(pf[1]), float(pf[5]), float(pf[2]) + dz))
		if nf:
			nf.rotation_degrees.y = float(pf[3])
			nf.scale.x = float(pf[4])
			_emissivo(nf, ["janela_"], 0.2)
	s.caixa_colisao(Vector3(6.6, 3.0, 5.6), Vector3(-8.5, 1.5, -5.6 + dz))   # o alpendre fechado (maciço por fora)
	var tl := _g("telhado_bilhar", Vector3(-11.75, 6.0, -2.75 + dz))
	if tl:
		tl.rotation_degrees.y = 0.0
	# móveis (pivô no centro da base, frente +Z)
	var moveis: Array = [
		["mesa_bilhar", Vector3(-8.5, y0, -5.5), 0.0, Vector3(1.4, 0.85, 2.6)],
		["porta_tacos", Vector3(-5.6, y0 + 0.1, -5.5), -90.0, Vector3.ZERO],
		["poltrona_couro", Vector3(-10.7, y0, -3.8), 90.0, Vector3(0.8, 0.9, 0.8)],
		["poltrona_couro", Vector3(-10.7, y0, -7.2), 90.0, Vector3(0.8, 0.9, 0.8)],
		["aparador_bebidas", Vector3(-5.8, y0, -7.2), -90.0, Vector3(0.45, 0.9, 1.4)],
		["cinzeiro_pe", Vector3(-9.6, y0, -3.6), 0.0, Vector3(0.3, 0.7, 0.3)],
		["luminaria_bilhar", Vector3(-8.5, 5.05, -5.5), 90.0, Vector3.ZERO],
		["quadro_caca", Vector3(-8.5, 4.6, -7.98), 0.0, Vector3.ZERO],
		["quadro_caca", Vector3(-11.48, 4.6, -7.2), 90.0, Vector3.ZERO],
		["quadro_caca", Vector3(-9.5, 4.6, -3.02), 180.0, Vector3.ZERO],
	]
	for mv: Array in moveis:
		var pos: Vector3 = (mv[1] as Vector3) + Vector3(0, 0, dz)
		var nm := _g(str(mv[0]), pos)
		if nm:
			nm.rotation_degrees.y = float(mv[2])
			var tc: Vector3 = mv[3]
			if tc != Vector3.ZERO:
				s.caixa_colisao(tc, pos + Vector3(0, tc.y * 0.5, 0))   # tamanho já no mundo
			if str(mv[0]) == "luminaria_bilhar":
				_emissivo(nm, ["lampada_"], 1.4)


## r38 (D083): abre o vão da porta da Sala de Bilhar na parede norte da casa, no andar de cima (x −7,2..−6,0;
## y 3,0..5,2). Troca a caixa única da parede norte por 4 pedaços em volta do vão.
func _parede_norte_com_bilhar(htopo: float) -> bool:
	if not (tem_cima and _arte_m("parede_bilhar_2x3")):
		return false
	_parede(Vector3(7.3, 3.0, 0.3), Vector3(-8.0, 1.5, -3.15), COR_COZINHA)                       # térreo inteiro
	_parede(Vector3(4.45, htopo - 3.0, 0.3), Vector3(-9.425, 3.0 + (htopo - 3.0) / 2, -3.15), COR_COZINHA)   # x −11,65..−7,2
	_parede(Vector3(1.65, htopo - 3.0, 0.3), Vector3(-5.175, 3.0 + (htopo - 3.0) / 2, -3.15), COR_COZINHA)   # x −6,0..−4,35
	_parede(Vector3(1.2, htopo - 5.2, 0.3), Vector3(-6.6, 5.2 + (htopo - 5.2) / 2, -3.15), COR_COZINHA)      # verga
	return true


func _arte_m(nome: String) -> bool:
	return bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR + nome + ".glb")


func _modulo(nome: String, a: Vector2, b: Vector2, normal: Vector2, y0: float, ey: float) -> Node3D:
	var n3 := Vector3(normal.x, 0, normal.y)
	var t := Vector3.UP.cross(n3)
	if Vector2(b - a).dot(Vector2(t.x, t.z)) < 0.0:
		var tmp := a
		a = b
		b = tmp
	var comp := (b - a).length()
	var no := _g(nome, Vector3.ZERO)
	if no == null:
		return null
	no.transform = Transform3D(Basis(t * (comp / 2.0), Vector3.UP * ey, n3), Vector3(a.x, y0, a.y) - n3 * (0.23 if nome == "parede_sup_2x25" else 0.28))   # a frente fica 2 cm na frente da face (o papel tem 0,25 m)
	return no


## A porta de onda corre para dentro da parede (sobe; o greybox não tem bolso): sem colisão depois.
func abrir_porta() -> void:
	if porta_onda:
		porta_onda.collision_layer = 0
	if porta_onda_vis:
		var tw := porta_onda_vis.create_tween()
		tw.tween_property(porta_onda_vis, "position", porta_onda_vis.position + Vector3(0, 2.3, 0), 0.8)
	if faixa_luz:
		faixa_luz.visible = false


# ---------- peças ----------
func _g(nome: String, pos: Vector3) -> Node3D:
	var cam := DIR + nome + ".glb"
	if not bool(Feel.FEEL.get("arte_noct", false)) or not ResourceLoader.exists(cam):
		return null
	var n: Node3D = s._glb(cam)
	if n == null:
		return null
	n.name = "mansao_" + nome
	s.add_child(n)
	n.position = pos
	return n


func _malha(tam: Vector3, cor: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = tam
	mi.mesh = bm
	var m := StandardMaterial3D.new()
	m.albedo_color = cor
	m.roughness = 1.0
	mi.material_override = m
	return mi


func _caixa(tam: Vector3, pos: Vector3, cor: Color, colide := true) -> void:
	s._caixa_visivel(tam, pos, cor, colide)


func _parede(tam: Vector3, pos: Vector3, cor: Color) -> void:
	_caixa_recuada(tam, pos, cor)


## r38 (z-fighting, skill godot-z-fighting): a caixa de greybox atrás da arte tinha a face no mesmo plano da peça
## (paredes, pisos e soleiras). A colisão continua inteira; a malha encolhe 3 cm em cada face e só aparece onde a
## arte não cobre.
func _caixa_recuada(tam: Vector3, pos: Vector3, cor: Color) -> void:
	if not bool(Feel.FEEL.get("arte_noct", false)):
		_caixa(tam, pos, cor)
		return
	s.caixa_colisao(tam, pos)
	s._caixa_visivel((tam - Vector3.ONE * 0.06).max(Vector3.ONE * 0.01), pos, cor, false)


## Chão: a arte em ladrilhos de 2 m (se houver) sobre a colisão da caixa.
func _chao(tam: Vector3, pos: Vector3, cor: Color, peca: String, r: Rect2) -> void:
	var cam := DIR + peca + ".glb"
	if not bool(Feel.FEEL.get("arte_noct", false)) or not ResourceLoader.exists(cam):
		_caixa(tam, pos, cor)
		return
	s.caixa_colisao(tam, pos)
	var x := r.position.x
	while x < r.end.x - 0.01:
		var z := r.position.y
		while z < r.end.y - 0.01:
			# r30: o último ladrilho encolhe até a borda (antes passava da parede e aparecia no pátio)
			var sx := minf(2.0, r.end.x - x) / 2.0
			var sz := minf(2.0, r.end.y - z) / 2.0
			# r38 (z-fighting, skill godot-z-fighting): o módulo tem o pivô no canto (0..2 m). Com o "+ sx" ele começava
			# 1 m adiante e o último ladrilho (encolhido) se sobrepunha ao vizinho no mesmo plano: 10 m² de briga
			var t := _g(peca, Vector3(x, 0, z))
			if t:
				t.scale = Vector3(sx, 1.0, sz)
			z += 2.0
		x += 2.0


## r39 (D082 item 3, CR-10): a porta da frente, de duas folhas, começa aberta, abre e fecha no clique e o vento
## a fecha (M). r39c: as folhas da arte (porta_frente_folha_e/d, pivô na dobradiça, x ±0,75; z 3,965); as folhas
## fixas da fachada e o painel escuro atrás delas somem (a bandeira de cima fica).
func _porta_frente() -> void:
	var fa := s.get_node_or_null("mansao_fachada") as Node3D
	if fa == null:
		return
	var pv := PortaVao.new()
	pv.name = "porta_frente"
	pv.nome = "porta_frente"
	s.add_child(pv)
	pv.position = Vector3(0, 0, 3.965)
	var larg := 0.71
	var alt := 2.58
	var arte := ResourceLoader.exists(DIR + "porta_frente_folha_e.glb") and ResourceLoader.exists(DIR + "porta_frente_folha_d.glb")
	for nm: String in ["porta_vao", "porta_folha_0", "porta_folha_1", "porta_almofada_0_0", "porta_almofada_0_1",
			"porta_almofada_1_0", "porta_almofada_1_1", "porta_aldraba_0", "porta_aldraba_1"]:
		var no := fa.find_child(nm, true, false) as Node3D
		if no and arte:
			no.visible = false
	for k in 2:
		var lado := -1.0 if k == 0 else 1.0
		var piv := Node3D.new()
		piv.position = Vector3(lado * 0.75, 0, 0)
		var vis: Node3D = s._glb(DIR + ("porta_frente_folha_e.glb" if k == 0 else "porta_frente_folha_d.glb")) if arte else null
		pv.folha(piv, vis, Vector3(larg, alt, 0.06), Vector3(-lado * larg * 0.5, 0.29 + alt * 0.5, 0), -lado * 90.0)
		if not arte:
			# sem a arte nova: as folhas fixas da fachada vão para os pivôs (r39)
			piv.rotation_degrees.y = 0.0
			for nm: String in ["porta_folha_%d" % k, "porta_almofada_%d_0" % k, "porta_almofada_%d_1" % k, "porta_aldraba_%d" % k]:
				var no2 := fa.find_child(nm, true, false) as Node3D
				if no2:
					no2.reparent(piv, true)
			piv.rotation_degrees.y = -lado * 90.0
	s.portas_vao.append(pv)
