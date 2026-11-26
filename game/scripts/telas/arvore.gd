extends Control
## Tela 6 — Quadro da árvore do escritório (UI r1, D020): porte do arvore.html.
## Placa escura de madeira ameixa, 3 ramos (Maleta, Lábia, Contatos) presos por barbante à plaquinha
## "Escritório". Os 6 nós do protótipo (GDD §7) compram de verdade (Jogo.comprar); os outros 12
## (conceito-r2 §7) aparecem apagados, com cadeado ("depois do protótipo").
## Compra: 5 moedas voam das economias, o percevejo vermelho cai e bate, o barbante estica com balanço.

const ROWS := [266, 220, 174, 128, 82, 38]
const RAIZ := Vector2(320, 338)
# [id do protótipo, sprite, id em Jogo.NOS (vazio = depois do protótipo), chave do nome, degrau]
# r12 (D034, árvore r2): 3 ramos x 6 nós; cada nó destrava o seguinte no ramo. Ícones provisórios
# (ui-proto/icones_arvore_r2.py para os novos). [id visual, sprite, id em Jogo.NOS, chave do nome, degrau]
const RAMOS := [
	# r25 (D057/D058): o ramo Maleta (Almoxarifado) saiu daqui e virou a loja de ferramentas (telas/armario.gd)
	["labia", 320, [["lupa", "lupa", "lupa", "n_lupa", false], ["gato", "gato", "culpar_gato", "n_culpar_gato", false],
		["relogio", "relogio", "relogio_bolso", "n_relogio_bolso", false], ["letra", "letra_miuda", "letra_dourada", "n_letra_dourada", false],
		["carimbo", "carimbo", "carimbo_ouro", "n_carimbo_ouro", false], ["dois", "dois_contratos", "contrato_duplo", "n_contrato_duplo", false]]],
	["contatos", 528, [["cafe", "cafe", "cafe", "n_cafe", false], ["rato", "rato", "rato", "n_rato", false],
		["juninho", "juninho", "juninho", "n_juninho_aj", false], ["corvo", "corvo", "corvo", "n_corvo", false],
		["primo", "serrote", "primo", "n_primo", false], ["lareira", "lareira", "lareira", "n_lareira", false]]],
	# r31 (D067): a comissão sobe no Plano de Carreira (menu provisório, D056); ícone provisório (cofrinho com +)
	["rh", 424, [["comissao_11", "comissao_up", "comissao_11", "n_comissao_11", false], ["comissao_12", "comissao_up", "comissao_12", "n_comissao_12", false]]],
]

var palco: Control
var _fios: Control
var _notas: Control
# r4 (D021): teia de investigação — post-its rabiscados e recortes vazios presos com alfinete,
# ligados por barbante aos nós; fios cruzando entre ramos vizinhos.
const NOTAS := [[Vector2(200, 84), 0], [Vector2(244, 150), 1], [Vector2(212, 232), 2], [Vector2(424, 70), 1], [Vector2(452, 146), 0],
	[Vector2(414, 252), 3], [Vector2(36, 118), 2], [Vector2(598, 96), 3], [Vector2(30, 236), 0], [Vector2(604, 214), 1],
	[Vector2(252, 296), 3], [Vector2(384, 300), 2]]
# r5: a foto do Barão no canto e as pistas guardadas, pregadas em volta e ligadas a ela por barbante
const BARAO := Vector2(600, 158)
const PISTA_POS := [Vector2(470, 302), Vector2(566, 296), Vector2(470, 214), Vector2(566, 246), Vector2(486, 104), Vector2(440, 40)]
const TEIA := [["labia", 1, "contatos", 2], ["labia", 3, "contatos", 4], ["labia", 0, "contatos", 1]]
var _nos: Array = []          # {ramo, i, spr, id, nome, degrau, c (centro), tam, no (Control)}
var _econ: Label
var _econ_v := 0
var _tensao := {}
var _ocupado := false
var _t := 0.0


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var fundo := ColorRect.new()
	fundo.color = UI.cor("fundo")
	fundo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fundo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(fundo)
	palco = UI.palco(self)
	UI.img("placa_arvore", Vector2.ZERO, palco)
	_notas = Control.new()
	_notas.size = Vector2(640, 360)
	_notas.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_notas.draw.connect(_desenhar_notas)
	palco.add_child(_notas)
	_fios = Control.new()
	_fios.size = Vector2(640, 360)
	_fios.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fios.draw.connect(_desenhar_fios)
	palco.add_child(_fios)
	_econ_v = Jogo.horas   # r27: o Plano de Carreira custa horas do banco
	for r: Array in RAMOS:
		var nos: Array = r[2]
		for i in nos.size():
			var n: Array = nos[i]
			var tam := 28 if n[4] else 40
			var cx := float(r[1]) + (20.0 if i % 2 else -20.0)
			_nos.append({"ramo": r[0], "i": i, "spr": n[1], "id": n[2], "nome": n[3], "degrau": n[4],
				"c": Vector2(cx, ROWS[i] + 20), "tam": tam, "no": null})
		var lw := 80.0 if r[0] == "rh" else 112.0   # r31: o ramo do meio (Folha) cabe entre os dois
		var ly := 12.0 if r[0] != "rh" else float(ROWS[nos.size() - 1]) - 26.0   # r31: a Folha tem 2 nós; a plaquinha fica logo acima deles
		_etiqueta(Rect2(float(r[1]) - lw / 2.0, ly, lw, 18), Txt.t("r_%s_up" % r[0]), "papel9", "pino")
	# r27 (Amarração A): a árvore é o Plano de Carreira, com a Rhonda do RH; menu provisório (D056)
	_etiqueta(Rect2(RAIZ.x - 90, RAIZ.y - 9, 180, 18), Txt.t("plano_t"), "papel9_latao", "pino_lata")
	var rh := UI.label(Txt.t("rhonda_" + str(1 + Jogo.semana % 3)), 8, UI.cor("papel"))
	rh.name = "FalaRhonda"
	rh.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rh.custom_minimum_size = Vector2(200, 0)
	var cx := VBoxContainer.new()   # a caixa de largura fixa faz a fala quebrar a linha
	cx.position = Vector2(14, 40)
	cx.size = Vector2(200, 60)
	cx.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cx.add_child(rh)
	palco.add_child(cx)
	# economias
	var ec := UI.papel9(Rect2(554, 330, 72, 20), "papel9", palco)
	UI.img("relogio16", Vector2(6, 2), ec)
	_econ = UI.txt(str(_econ_v), "Display20", Vector2(24, -4), ec)
	UI.dica(ec, Txt.t("d_horas_t"), Txt.t("d_horas"))
	# voltar
	var vt := UI.papel9(Rect2(14, 330, 110, 20), "papel9", palco)
	var lv := UI.txt("◂ " + Txt.t("voltar_curto"), "Display20", Vector2(0, -4), vt)
	lv.size = Vector2(110, 20)
	lv.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vt.mouse_filter = Control.MOUSE_FILTER_STOP
	vt.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	vt.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and not _ocupado:
			Som.tocar("clique")
			Jogo.ir("escritorio"))
	vt.mouse_entered.connect(func() -> void: vt.position.y = 329)
	vt.mouse_exited.connect(func() -> void: vt.position.y = 330)
	_montar_nos()
	_montar_investigacao()
	add_child(DicaHover.new())
	if Jogo.lab.has("comprar"):
		# lab: compra um nó sozinho (para a captura da animação), como o ?comprar do protótipo
		await get_tree().create_timer(0.4).timeout
		for n: Dictionary in _nos:
			if n["spr"] == str(Jogo.lab["comprar"]):
				_comprar(n)


func _etiqueta(r: Rect2, texto: String, papel: String, pino: String) -> void:
	var e := UI.papel9(r, papel, palco)
	var l := UI.txt(texto, "Display20", Vector2(0, -4), e)
	l.size = Vector2(r.size.x, r.size.y)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	UI.img(pino, Vector2(r.size.x / 2 - 4, -3), e)


func _anterior(n: Dictionary) -> Dictionary:
	for m: Dictionary in _nos:
		if m["ramo"] == n["ramo"] and m["i"] == int(n["i"]) - 1:
			return m
	return {}


func _custo(n: Dictionary) -> int:
	return Feel.i(Jogo.NOS[n["id"]][1]) if n["id"] != "" else 0


func _estado(n: Dictionary) -> String:
	if n["id"] == "":
		return "portao"
	if Jogo.tem(n["id"]):
		return "comprado"
	var a := _anterior(n)
	if not a.is_empty() and not (a["id"] != "" and Jogo.tem(a["id"])):
		return "travado"
	return "disponivel" if _econ_v >= _custo(n) else "caro"


func _montar_nos() -> void:
	for n: Dictionary in _nos:
		_montar_no(n)
	_fios.queue_redraw()


func _montar_no(n: Dictionary) -> void:
	if n["no"] != null:
		(n["no"] as Control).queue_free()
	var st := _estado(n)
	var tam: int = n["tam"]
	var d := Control.new()
	d.position = (n["c"] as Vector2) - Vector2(tam, tam) / 2
	d.size = Vector2(tam, tam)
	d.mouse_filter = Control.MOUSE_FILTER_STOP
	palco.add_child(d)
	n["no"] = d
	var cartao := "cartao%d" % tam + ("_apagado" if st in ["portao", "travado"] else ("_comprado" if st == "comprado" else ""))
	UI.img(cartao, Vector2.ZERO, d)
	var apag := st in ["portao", "travado"]
	var ic := UI.img(str(n["spr"]) + ("_apagado" if apag else ""), Vector2.ZERO, d)
	ic.position = ((Vector2(tam, tam) - ic.size) / 2).floor()
	ic.name = "icone"
	UI.img("pino" if st == "comprado" else "pino_lata", Vector2(tam / 2 - 4, -3), d)
	if apag:
		UI.img("cadeado16", Vector2(tam - 12, tam - 12), d)
	if n["id"] != "" and st != "comprado" and st != "travado":
		var p := PanelContainer.new()
		p.theme_type_variation = "Preco"
		p.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 2)
		h.add_child(UI.img("relogio16"))   # r27: preço em horas
		var l := UI.txt(str(_custo(n)), "Display16", Vector2.ZERO, h)
		if st == "caro":
			l.add_theme_color_override("font_color", UI.cor("cera_2"))
		p.add_child(h)
		d.add_child(p)
		p.reset_size()
		p.position = Vector2(int((tam - p.size.x) / 2), tam + 1)
	if st == "disponivel":
		d.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		var borda := Control.new()
		borda.name = "borda"
		borda.position = Vector2(-3, -3)
		borda.size = Vector2(tam + 6, tam + 6)
		borda.mouse_filter = Control.MOUSE_FILTER_IGNORE
		borda.draw.connect(func() -> void: borda.draw_rect(Rect2(Vector2(0.5, 0.5), borda.size - Vector2.ONE), UI.cor("ouro_1"), false, 1.0))
		d.add_child(borda)
		d.gui_input.connect(func(ev: InputEvent) -> void:
			if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and (ev as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
				_comprar(n))
	var desc := Txt.t(str(n["nome"]) + "_d")
	if n["id"] != "" and st != "comprado":
		desc += "\n" + Txt.t("horas_n", _custo(n))
	if st == "portao":
		desc += "\n" + Txt.t("portao")
	elif st == "travado":
		desc += "\n" + Txt.t("precisa")
	UI.dica(d, Txt.t(str(n["nome"])), desc)


func _process(delta: float) -> void:
	_t += delta
	for n: Dictionary in _nos:
		var d: Control = n["no"]
		if d != null and d.has_node("borda"):
			(d.get_node("borda") as Control).visible = fmod(_t, 0.6) < 0.3


# ---------- r4: post-its e recortes ----------
func _desenhar_notas() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 23
	for nt: Array in NOTAS:
		var p: Vector2 = nt[0]
		var tipo: int = nt[1]
		var k := UI.cor("contorno")
		if tipo == 3:
			# recorte/foto vazia: moldura clara com o miolo apagado
			_notas.draw_rect(Rect2(p - Vector2(11, 8), Vector2(22, 17)), k)
			_notas.draw_rect(Rect2(p - Vector2(10, 7), Vector2(20, 15)), UI.cor("creme"))
			_notas.draw_rect(Rect2(p - Vector2(8, 5), Vector2(16, 10)), UI.cor("ferro_2"))
			_notas.draw_rect(Rect2(p + Vector2(-8, 1), Vector2(16, 4)), UI.cor("ferro_3"))
		else:
			var cor: Color = [UI.cor("ouro_1"), UI.cor("cera_1").lightened(0.35), UI.cor("frio_1")][tipo]
			_notas.draw_rect(Rect2(p - Vector2(8, 7), Vector2(16, 15)), k)
			_notas.draw_rect(Rect2(p - Vector2(7, 6), Vector2(14, 13)), cor)
			_notas.draw_rect(Rect2(p + Vector2(4, -6), Vector2(3, 13)), cor.darkened(0.12))
			# rabiscos ilegíveis: 3 linhas de pixels em zigue-zague
			for l in 3:
				var y := p.y - 3 + l * 3
				var x := p.x - 5
				while x < p.x + 4 - rng.randi_range(0, 3):
					_notas.draw_rect(Rect2(Vector2(x, y + rng.randi_range(0, 1)), Vector2(rng.randi_range(1, 2), 1)), UI.cor("tinta_fraca"))
					x += rng.randi_range(2, 3)
		_notas.draw_texture(UI.spr("pino" if tipo != 2 else "pino_lata"), p - Vector2(4, 11))


func _no_por(ramo: String, i: int) -> Dictionary:
	for m: Dictionary in _nos:
		if m["ramo"] == ramo and int(m["i"]) == i:
			return m
	return {}


# ---------- barbante: curva com barriga plotada pixel a pixel, sombra de 1 px ----------
func _barbante(a: Vector2, b: Vector2, barriga: float, cor: Color, sombra := true) -> void:
	var passos := int(maxf(absf(b.x - a.x), absf(b.y - a.y)) * 2)
	var ult := Vector2(-999, -999)
	for k in passos + 1:
		var t := float(k) / maxf(passos, 1)
		var x := roundf(a.x + (b.x - a.x) * t + barriga * 4 * t * (1 - t) * 0.35)
		var y := roundf(a.y + (b.y - a.y) * t + barriga * 4 * t * (1 - t))
		var p := Vector2(x, y)
		if p == ult:
			continue
		ult = p
		if sombra:
			_fios.draw_rect(Rect2(p + Vector2(0, 2), Vector2.ONE), UI.cor("contorno"))
		_fios.draw_rect(Rect2(p, Vector2(1, 2)), cor)


## r6 (D026): sem pista na fase, o quadro não mostra post-its de pista (a foto do Barão fica).
func _n_pistas_quadro() -> int:
	return Jogo.pistas.size() if bool(Feel.FEEL.get("pistas_na_fase", false)) else 0


func _montar_investigacao() -> void:
	# foto do Barão: moldura e o retrato provisório reduzido
	var f := Control.new()
	f.position = BARAO - Vector2(18, 20)
	f.size = Vector2(36, 40)
	f.draw.connect(func() -> void:
		f.draw_rect(Rect2(Vector2.ZERO, f.size), UI.cor("contorno"))
		f.draw_rect(Rect2(Vector2(1, 1), f.size - Vector2(2, 2)), UI.cor("creme")))
	palco.add_child(f)
	var r := TextureRect.new()
	r.texture = load("res://ui/retratos/hogsworth_desconfia.png")
	r.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	r.stretch_mode = TextureRect.STRETCH_SCALE
	r.position = Vector2(2, 2)
	r.size = Vector2(32, 32)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	f.add_child(r)
	UI.img("pino", Vector2(14, -3), f)
	UI.dica(f, Txt.t("foto_barao"), Txt.t("foto_barao_d"))
	_montar_fotos()
	# pistas guardadas: post-it novo (com borda de cera) e o texto "quadro" no hover
	for k in mini(_n_pistas_quadro(), PISTA_POS.size()):
		var id: String = Jogo.pistas[k]
		var pd := Narrativa.pista(id)
		var p: Vector2 = PISTA_POS[k]
		var c := Control.new()
		c.position = p - Vector2(12, 10)
		c.size = Vector2(24, 21)
		c.draw.connect(func() -> void:
			c.draw_rect(Rect2(Vector2.ZERO, c.size), UI.cor("cera_3"))
			c.draw_rect(Rect2(Vector2(1, 1), c.size - Vector2(2, 2)), UI.cor("creme"))
			for l in 3:
				c.draw_rect(Rect2(Vector2(4, 6 + l * 4), Vector2(14 - l * 3, 1)), UI.cor("tinta")))
		palco.add_child(c)
		UI.img("pino", Vector2(8, -3), c)
		UI.dica(c, Narrativa.t(pd.get("nome", id)), Narrativa.t(pd.get("quadro", "")))


## r7 (D030): artefatos com dono levados à carroça viram fotos, ligadas por barbante ao retrato do dono.
const FOTO_POS := {"cartola_barao": Vector2(470, 302), "chinelo_casco": Vector2(566, 296), "copinho_cafe": Vector2(470, 214), "carimbo_rh": Vector2(566, 246)}
const DONO_POS := {"juninho": Vector2(455, 54), "rosana": Vector2(400, 54)}
const DONO_EXPR := {"juninho": "sorriso", "rosana": "desconfiada", "hogsworth": "desconfia"}


func _dono_de(id: String) -> String:
	return str(((Narrativa.d().get("artefatos_dono", {}) as Dictionary).get(id, {}) as Dictionary).get("dono", ""))


func _pos_dono(dono: String) -> Vector2:
	return BARAO if dono == "hogsworth" else DONO_POS.get(dono, BARAO)


func _montar_fotos() -> void:
	var donos := {}
	for id: String in Jogo.fotos:
		if not FOTO_POS.has(id):
			continue
		var dono := _dono_de(id)
		if dono != "" and dono != "hogsworth":
			donos[dono] = true
		var p: Vector2 = FOTO_POS[id]
		var ft := UI.img("foto_" + id, p - Vector2(14, 13), palco)
		ft.rotation_degrees = -4.0 if int(p.x) % 2 == 0 else 3.0
		ft.mouse_filter = Control.MOUSE_FILTER_STOP
		UI.img("pino", Vector2(10, -4), ft)
		var ad: Dictionary = (Narrativa.d().get("artefatos_dono", {}) as Dictionary).get(id, {})
		UI.dica(ft, Narrativa.t(ad.get("nome", id)), Txt.t("foto_achado"))
	# retratos pequenos dos donos (o Barão já tem a foto dele)
	for dono: String in donos.keys():
		var f := Control.new()
		f.position = _pos_dono(dono) - Vector2(14, 16)
		f.size = Vector2(28, 32)
		f.draw.connect(func() -> void:
			f.draw_rect(Rect2(Vector2.ZERO, f.size), UI.cor("contorno"))
			f.draw_rect(Rect2(Vector2(1, 1), f.size - Vector2(2, 2)), UI.cor("creme")))
		palco.add_child(f)
		var a := AtlasTexture.new()
		a.atlas = load("res://ui/retratos/%s_%s.png" % [dono, DONO_EXPR.get(dono, "sorriso")])
		a.region = Rect2(8, 4, 48, 48)
		var r := TextureRect.new()
		r.texture = a
		r.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r.stretch_mode = TextureRect.STRETCH_SCALE
		r.position = Vector2(2, 2)
		r.size = Vector2(24, 24)
		r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		f.add_child(r)
		UI.img("pino", Vector2(10, -3), f)
		UI.dica(f, Txt.t("n_" + dono), "")


func _desenhar_fios() -> void:
	for id: String in Jogo.fotos:
		if FOTO_POS.has(id) and _dono_de(id) != "":
			_barbante(FOTO_POS[id] + Vector2(0, -11), _pos_dono(_dono_de(id)) + Vector2(0, -16), 10.0, UI.cor("cera_2"))
	for k in mini(_n_pistas_quadro(), PISTA_POS.size()):
		_barbante(PISTA_POS[k] + Vector2(0, -8), BARAO + Vector2(0, -16), 10.0, UI.cor("cera_2"))
	# teia: fios cruzando entre ramos e dos post-its até o nó mais perto (mais frouxos, sem sombra)
	for t: Array in TEIA:
		var a1 := _no_por(t[0], t[1])
		var b1 := _no_por(t[2], t[3])
		if not a1.is_empty() and not b1.is_empty():
			_barbante(a1["c"], b1["c"], 16.0, UI.cor("barbante_portao"), false)
	for nt: Array in NOTAS:
		var p: Vector2 = nt[0]
		var perto: Dictionary = {}
		var md := 1e9
		for m: Dictionary in _nos:
			var dd := p.distance_to(m["c"])
			if dd < md:
				md = dd
				perto = m
		if not perto.is_empty() and md < 150.0:
			_barbante(p + Vector2(0, -8), perto["c"], 10.0, UI.cor("barbante_morto"), false)
	for n: Dictionary in _nos:
		var chave := ""
		if int(n["i"]) == 0:
			chave = "raiz-" + str(n["spr"])
			_barbante(RAIZ, n["c"], _tensao.get(chave, 7.0), UI.cor("cera_2"))
			continue
		var a := _anterior(n)
		var sa := _estado(a)
		var sn := _estado(n)
		var viva: bool = sa == "comprado" and n["id"] != ""
		var cor := UI.cor("cera_2") if viva and sn == "comprado" else (UI.cor("cera_1") if viva else (UI.cor("barbante_morto") if n["id"] != "" else UI.cor("barbante_portao")))
		chave = str(a["spr"]) + "-" + str(n["spr"])
		_barbante(a["c"], n["c"], _tensao.get(chave, 7.0 if viva else 12.0), cor, viva)


# ---------- compra ----------
func _comprar(n: Dictionary) -> void:
	if _ocupado or _estado(n) != "disponivel":
		return
	_ocupado = true
	var custo := _custo(n)
	var de := Vector2(560, 334)
	var alvo := (n["c"] as Vector2) - Vector2(8, 8)
	for k in 5:
		var m := UI.img("moeda16", de, palco)
		m.z_index = 30
		var tw := create_tween()
		tw.tween_interval(k * 0.06)
		tw.tween_method(func(t: float) -> void:
			var q := floorf(t * 9.0) / 9.0   # em passos, como o protótipo
			var meio := de + (alvo - de) * 0.5 + Vector2(0, -30)
			m.position = de.lerp(meio, q).lerp(meio.lerp(alvo, q), q).round(), 0.0, 1.0, 0.36)
		tw.tween_callback(m.queue_free)
		Som.tocar("moeda", 1.0 + 0.06 * k, -6.0)
	var ini := _econ_v
	var te := create_tween()
	te.tween_method(func(t: float) -> void: _econ.text = str(int(round(ini - custo * t))), 0.0, 1.0, 0.6)
	await te.finished
	if not Jogo.comprar(n["id"]):
		Som.tocar("erro")
		_ocupado = false
		return
	_econ_v = Jogo.horas
	_econ.text = str(_econ_v)
	# o percevejo vermelho cai do alto e bate
	var pino := UI.img("pino", (n["c"] as Vector2) - Vector2(4, int(n["tam"]) / 2 + 3) + Vector2(0, -26), palco)
	pino.z_index = 32
	for dy in [-10, 0]:
		await get_tree().create_timer(0.047).timeout
		pino.position.y = (n["c"] as Vector2).y - int(n["tam"]) / 2 - 3 + dy
	pino.queue_free()
	Som.tocar("martelo", 1.6, -4.0)
	_montar_no(n)
	var d: Control = n["no"]
	d.pivot_offset = d.size / 2
	d.scale = Vector2(1, 0.95)
	d.position.y += 1
	get_tree().create_timer(0.09).timeout.connect(func() -> void:
		d.scale = Vector2.ONE
		d.position.y -= 1)
	for k in 6:
		var p := ColorRect.new()
		p.color = UI.cor("papel_3")
		p.size = Vector2(2, 2)
		p.position = (n["c"] as Vector2) + Vector2(-2, -int(n["tam"]) / 2)
		p.mouse_filter = Control.MOUSE_FILTER_IGNORE
		palco.add_child(p)
		var dx := (k - 2.5) * 5
		var dy := -4.0 - (k % 3) * 3
		var tp := create_tween()
		tp.tween_property(p, "position", p.position + Vector2(dx, dy), 0.16)
		tp.tween_property(p, "position", p.position + Vector2(dx * 1.4, dy + 8), 0.16)
		tp.parallel().tween_property(p, "modulate:a", 0.0, 0.16)
		tp.tween_callback(p.queue_free)
	# barbante: estica de frouxo para esticado, com balanço
	var a := _anterior(n)
	var chave := (str(a["spr"]) + "-" + str(n["spr"])) if not a.is_empty() else "raiz-" + str(n["spr"])
	for b: float in [12.0, 0.0, -3.0, 4.0, 1.0, 3.0]:
		_tensao[chave] = b
		_fios.queue_redraw()
		await get_tree().create_timer(0.055).timeout
	_tensao.erase(chave)
	_montar_nos()
	# o próximo nó acende (revela)
	for m: Dictionary in _nos:
		if m["ramo"] == n["ramo"] and m["i"] == int(n["i"]) + 1 and m["no"] != null:
			var ic := (m["no"] as Control).get_node_or_null("icone") as CanvasItem
			if ic != null:
				ic.modulate = Color(3, 3, 3)
				get_tree().create_timer(0.2).timeout.connect(func() -> void: ic.modulate = Color.WHITE)
	_ocupado = false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("confirmar") and not _ocupado:
		Jogo.ir("escritorio")
