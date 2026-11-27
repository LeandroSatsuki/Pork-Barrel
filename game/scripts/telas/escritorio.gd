extends Control
## Mesa de sinistros e departamentos da agência.
const Mesa := preload("res://scripts/telas/mesa_ui.gd")
const ACOES := ["esfregar", "consertar", "guardar", "queimar", "levar"]
static var ultimo_departamento := ""
var c: Dictionary
var palco: Control
var _botoes: Array[Button] = []
var _indice := 0
var _pc: Control            # pergaminho aberto (r4)
var _mesa: Control          # os 2 contratos sobre a mesa (r4)
var _selo: Control
var _selo_e: TextureRect
var _selo_d: TextureRect
var _brilho: Control
var _indo := false
var _t := 0.0


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	UI.tela_base(self, UI.cor("fundo"))
	palco = UI.palco(self)
	_montar_mesa()
	var dh := DicaHover.new()
	add_child(dh)
	_gato()
	var instalacoes: Array[String] = []
	for id: String in ["cafe", "lareira"]:
		if Jogo.tem(id):
			instalacoes.append(Txt.t("n_" + id))
	if not instalacoes.is_empty():
		Mesa.texto(_mesa, " / ".join(instalacoes), Rect2(240, 307, 175, 42), 8, UI.cor("papel"), true)
	# r7: na volta, os interrogatórios dos artefatos com dono entregues; r6: o episódio do capítulo novo
	var ep: Array = []
	var ints: Dictionary = Narrativa.d().get("interrogatorios", {})
	for id: String in Jogo.interrog_pendente:
		ep.append_array(Narrativa.para_dialogo(ints.get(id, [])))
		Jogo.log_lab("LAB interrogatorio %s falas=%d" % [id, (ints.get(id, []) as Array).size()])
	Jogo.interrog_pendente.clear()
	if Jogo.episodio_pendente != "":
		ep.append_array(Narrativa.para_dialogo(Narrativa.episodio(Jogo.episodio_pendente), Jogo.pistas.size()))
		Jogo.log_lab("LAB episodio %s" % Jogo.episodio_pendente)
		Jogo.episodio_pendente = ""
	if not ep.is_empty():
		var dl := Dialogo.cena(ep)
		_mesa.hide()
		dl.terminou.connect(func() -> void:
			_mesa.show()
			_botoes[0].grab_focus())
		add_child(dl)



func _montar_mesa() -> void:
	_mesa = Control.new()
	_mesa.size = Vector2(640, 360)
	_mesa.mouse_filter = Control.MOUSE_FILTER_IGNORE
	palco.add_child(_mesa)
	var dia := str(Txt.lista("dias")[clampi(Jogo.dia, 0, 2)])
	Mesa.cabecalho(_mesa, Txt.t("escritorio"), "%s  /  %s" % [Txt.t("semana", Jogo.semana), dia])
	var livro := Mesa.folha(_mesa, Rect2(14, 45, 419, 246))
	Mesa.texto(livro, Txt.t("mesa_escolha"), Rect2(12, 8, 395, 23), 16, UI.cor("tinta"))
	var ofertas := Jogo.contratos_da_mesa()
	for i in ofertas.size():
		var cc: Dictionary = ofertas[i]
		var sin := Txt.t("sin_" + str(cc["sinistro"]))
		if cc.get("duplo", false):
			sin += " / " + Txt.t("sin_" + str(cc["sinistro2"]))
		var local_nome := Txt.t("local_" + str(cc["cenario"]))
		var y := 35 + i * 51
		var b := Mesa.botao(livro, "%s   /   %s" % [local_nome, sin], Rect2(10, y, 399, 29), _abrir.bind(i), i == 0)
		b.add_theme_stylebox_override("normal", _estilo_chamado(bool(cc.get("arriscado", false))))
		b.add_theme_constant_override("h_separation", 8)
		b.expand_icon = true
		b.add_theme_constant_override("icon_max_width", 46)
		b.clip_text = true
		b.icon = _foto_local(cc)
		b.name = "Contrato%d" % (i + 1)
		_botoes.append(b)
		var tam := str(Txt.lista("tam_letra")[clampi(int(cc["dia"]), 0, 2)])
		var risco := "   "+Txt.t("arriscado") if cc.get("arriscado", false) else ""
		Mesa.texto(livro, "%s  %d   /   %s   /   %s%s" % [Txt.t("d_valor_t"), int(cc["pedido"])*Jogo.EMPRESA_X, UI.mmss(cc["tempo"]), tam, risco], Rect2(18, y + 29, 395, 17), 8, UI.cor("tinta"))
	if ofertas.size() < 4:
		Mesa.texto(livro, Jogo.capitulo_txt(), Rect2(12, 204, 395, 35), 8, UI.cor("tinta_fraca"), true)
	var barra := Mesa.bloco(_mesa, Rect2(445, 45, 181, 246), UI.cor("azul"))
	Mesa.texto(barra, Txt.t("nav_departamentos"), Rect2(8, 6, 168, 20), 8, UI.cor("papel"))
	Mesa.botao(barra, Txt.t("nav_equipamentos"), Rect2(7, 32, 167, 30), _visitar.bind("armario", "Armario")).name = "Armario"
	Mesa.botao(barra, Txt.t("nav_metas") + (" *" if not Jogo.coach_relato.is_empty() else ""), Rect2(7, 66, 167, 30), _visitar.bind("coach", "Coach")).name = "Coach"
	Mesa.botao(barra, Txt.t("nav_carreira"), Rect2(7, 100, 167, 30), _visitar.bind("arvore", "Carreira")).name = "Carreira"
	Mesa.botao(barra, Txt.t("nav_anotacoes"), Rect2(7, 134, 167, 28), _visitar.bind("arquivo", "Arquivo")).name = "Arquivo"
	Mesa.bloco(barra, Rect2(8, 170, 165, 1), UI.cor("papel_3"))
	Mesa.texto(barra, Txt.t("meta") + "   %d/%d" % [Jogo.total_semana(), Jogo.cota], Rect2(8, 174, 165, 16), 8, UI.cor("creme"))
	UI.img("moeda16", Vector2(9, 196), barra)
	Mesa.texto(barra, Txt.t("economias", Jogo.economias), Rect2(28, 192, 145, 24), 8, UI.cor("papel"))
	Mesa.texto(barra, Txt.t("banco_t") + "   "+Txt.t("banco_v", Jogo.horas), Rect2(8, 213, 165, 31), 8, UI.cor("papel"), true)
	Mesa.botao(_mesa, Txt.t("nav_titulo"), Rect2(507, 311, 119, 30), _titulo)
	if ultimo_departamento.is_empty():
		_botoes[0].grab_focus()
	else:
		(barra.get_node(ultimo_departamento) as Button).grab_focus()
		ultimo_departamento = ""


func _visitar(tela: String, origem: String) -> void:
	ultimo_departamento = origem
	Jogo.ir(tela)


func _foto_local(contrato: Dictionary) -> Texture2D:
	return load("res://assets/identidade/locais/%s.webp" % contrato["cenario"])


func _estilo_chamado(arriscado: bool) -> StyleBoxFlat:
	var estilo := UI.caixa(UI.cor("fundo"), UI.cor("contorno"), 0)
	if arriscado:
		estilo.border_color = UI.cor("cera_2")
		estilo.border_width_left = 5
	estilo.content_margin_top = 2
	estilo.content_margin_bottom = 2
	return estilo


func _titulo() -> void:
	Jogo.salvar()
	Jogo.ir("titulo")


func _abrir(i: int) -> void:
	if _indo or _pc != null:
		return
	_indice = i
	c = Jogo.contratos_da_mesa()[i]
	_mesa.hide()
	_pc = Control.new()
	_pc.size = Vector2(640, 360)
	_pc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	palco.add_child(_pc)
	Mesa.cabecalho(_pc, Txt.t("nav_apolice"), "%s / %02d" % [Txt.t("semana", Jogo.semana), i + 1])
	var folha := Mesa.folha(_pc, Rect2(14, 45, 383, 296))
	UI.img("brasao", Vector2(9, 9), folha)
	Mesa.texto(folha, Txt.t("empresa"), Rect2(56, 9, 315, 27), 16, UI.cor("tinta"))
	Mesa.bloco(folha, Rect2(12, 48, 359, 1), UI.cor("tinta"))
	var sin := Txt.t("sin_"+str(c["sinistro"]))
	if c.get("duplo", false):
		sin += " / " + Txt.t("sin_"+str(c["sinistro2"]))
	Mesa.texto(folha, sin, Rect2(12, 55, 359, 24), 16, UI.cor("tinta"))
	Mesa.texto(folha, Txt.t("local_"+str(c["cenario"])), Rect2(12, 83, 181, 18), 8, UI.cor("tinta"))
	Mesa.texto(folha, Txt.t("tempo", UI.mmss(c["tempo"])) + " / "+Txt.t("tamanho", str(Txt.lista("tam_letra")[int(c["dia"])])), Rect2(190, 83, 180, 18), 8, UI.cor("tinta"))
	Mesa.texto(folha, Txt.t("d_valor_t"), Rect2(12, 115, 147, 16), 8, UI.cor("tinta_fraca"))
	UI.img("moeda16", Vector2(12, 136), folha)
	Mesa.texto(folha, str(int(c["pedido"])*Jogo.EMPRESA_X), Rect2(36, 131, 145, 26), 16, UI.cor("tinta"))
	Mesa.texto(folha, Txt.t("segurado"), Rect2(194, 115, 177, 16), 8, UI.cor("tinta_fraca"))
	Mesa.texto(folha, Narrativa.seg_nome(c), Rect2(194, 131, 177, 26), 8, UI.cor("tinta"))
	var atividades := Gerador.acoes(c)
	for k in ACOES.size():
		var a: String = ACOES[k]
		var ic := UI.img(a if atividades.has(a) else a+"_silhueta", Vector2(12 + k * 39, 172), folha)
		UI.dica(ic, Txt.t("v_"+str({"consertar":"martelar", "levar":"carregar"}.get(a, a))))
	Mesa.fotografia(folha, _foto_local(c), Rect2(232, 166, 140, 72))
	Mesa.texto(folha, Txt.t("exige_"+str(c["sinistro"])), Rect2(12, 202, 213, 40), 8, UI.cor("tinta"), true)
	Mesa.bloco(folha, Rect2(12, 247, 359, 1), UI.cor("tinta"))
	_ass = Control.new()
	_ass.position = Vector2(26, 252)
	_ass.size = Vector2(88, 22)
	_ass.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ass.draw.connect(_desenhar_assinatura)
	folha.add_child(_ass)
	_ass_prog = 0
	_ass_pos = Vector2(237, 308)
	Mesa.texto(folha, Txt.t("assinatura"), Rect2(12, 272, 150, 15), 8, UI.cor("tinta_fraca"))
	_criar_selo(Vector2(341, 288))
	var lat := Mesa.bloco(_pc, Rect2(409, 45, 217, 296), UI.cor("azul"))
	Mesa.texto(lat, Txt.t("nav_depoimento"), Rect2(10, 8, 196, 21), 8, UI.cor("papel"))
	var fala := Narrativa.t((c.get("fala", {}) as Dictionary).get("fala", ""))
	if fala.is_empty():
		fala = Txt.t("mot_%s_%d" % [c["sinistro"], c["motivo"]])
	Mesa.texto(lat, fala.replace("{", "").replace("}", ""), Rect2(10, 32, 197, 84), 8, UI.cor("creme"), true)
	_dica_texto = Mesa.texto(lat, "", Rect2(10, 122, 197, 68), 8, UI.cor("papel"), true)
	_bonus_texto = Mesa.texto(lat, "", Rect2(10, 192, 197, 30), 8, UI.cor("ouro_1"), true)
	_postit_bonus()
	_talvez_dica()
	var assinar := Mesa.botao(lat, Txt.t("assinar"), Rect2(8, 225, 201, 29), _quebrar, true)
	assinar.name = "Assinar"
	Mesa.botao(lat, Txt.t("nav_chamados"), Rect2(8, 258, 201, 28), _fechar)
	assinar.grab_focus()


func _fechar() -> void:
	if _indo or _pc == null:
		return
	_pc.hide()
	_pc.queue_free()
	_pc = null
	_selo = null
	_mesa.show()
	_botoes[_indice].grab_focus()

var _ass: Control
var _dica_texto: Label
var _bonus_texto: Label
func _talvez_dica() -> void:
	if c.has("bonus"):
		return   # já ouvida (o post-it já está no contrato)
	if not c.has("dica"):
		var rng := RandomNumberGenerator.new()
		rng.seed = hash([int(c["seed"]), "dica"])
		var chance := Feel.f("dica_chance")
		if Jogo.lab.has("dica"):
			chance = float(Jogo.lab["dica"])
		c["dica"] = -1
		if rng.randf() < chance:
			var lista: Array = (Narrativa.d().get("escritorio", {}) as Dictionary).get("dicas", [])
			var ok: Array = []
			for k in lista.size():
				var a := str((lista[k] as Dictionary).get("acontecimento", "*"))
				if a == "*" or a == str(c["sinistro"]):
					ok.append(k)
			if not ok.is_empty():
				c["dica"] = ok[rng.randi_range(0, ok.size() - 1)]
	if int(c["dica"]) < 0:
		return
	var pc := _pc
	get_tree().create_timer(Feel.f("dica_entra_t")).timeout.connect(func() -> void:
		if _pc == pc and is_instance_valid(pc) and not _indo:
			_dica_entra())


func _dica_entra() -> void:
	var dd: Dictionary = (Narrativa.d().get("escritorio", {}) as Dictionary).get("dicas", [])[int(c["dica"])]
	_dica_texto.text = Narrativa.t(dd.get("fala", ""))
	c["bonus"] = str(dd.get("bonus", ""))
	Jogo.log_lab("LAB dica quem=%s bonus=%s" % [dd["quem"], c["bonus"]])
	_postit_bonus()
	Som.tocar("papel", 1.2, -8.0)


func _postit_bonus() -> void:
	var b := str(c.get("bonus", ""))
	if not b.is_empty():
		var textos: Dictionary = (Narrativa.d().get("escritorio", {}) as Dictionary).get("bonus_texto", {})
		_bonus_texto.text = Narrativa.t(textos.get(b, b))

func _gato() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([Jogo.run_seed, Jogo.semana, Jogo.dia, Jogo.run_contratos, "gato"])
	var sorte := rng.randf()
	var lugar := "juninho" if sorte < 0.25 else ("almofada" if sorte < 0.60 else "anda")
	if Jogo.lab.has("gato"):
		lugar = str(Jogo.lab["gato"])
	var x := 25 if lugar == "juninho" else (426 if lugar == "almofada" else 180)
	var moldura := Mesa.bloco(_mesa, Rect2(x, 298, 62, 58), UI.cor("papel_3"))
	var foto := Mesa.fotografia(moldura, Dialogo.retrato("gato"), Rect2(3, 3, 56, 51))
	foto.mouse_filter = Control.MOUSE_FILTER_PASS
	UI.dica(foto, Txt.t("n_gato"), Txt.t("gato_local_" + lugar))
	Jogo.log_lab("LAB gato %s" % lugar)


var _ass_prog := 0.0
var _ass_pts := PackedVector2Array()
var _ass_pos := Vector2.ZERO


func _criar_selo(pos: Vector2) -> void:
	_selo = Control.new()
	_selo.position = pos
	_selo.size = Vector2(36, 36)
	_selo.mouse_filter = Control.MOUSE_FILTER_STOP
	_selo.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_pc.add_child(_selo)
	_brilho = Control.new()
	_brilho.position = Vector2(-3, -3)
	_brilho.size = Vector2(42, 42)
	_brilho.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_brilho.visible = false
	_brilho.draw.connect(func() -> void: _brilho.draw_rect(Rect2(Vector2(0.5, 0.5), _brilho.size - Vector2.ONE), UI.cor("ouro_1"), false, 1.0))
	_selo.add_child(_brilho)
	var tex := UI.spr("selo")
	for lado in 2:
		var a := AtlasTexture.new()
		a.atlas = tex
		a.region = Rect2(18 * lado, 0, 18, 36)
		var t := TextureRect.new()
		t.texture = a
		t.position = Vector2(18 * lado, 0)
		t.size = Vector2(18, 36)
		t.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_selo.add_child(t)
		if lado == 0:
			_selo_e = t
		else:
			_selo_d = t
	UI.dica(_selo, Txt.t("assinar"), Txt.t("d_selo"))
	_selo.mouse_entered.connect(func() -> void: _brilho.visible = true)
	_selo.mouse_exited.connect(func() -> void: _brilho.visible = false)
	_selo.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and (ev as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
			_quebrar())


func _process(delta: float) -> void:
	_t += delta
	if _selo != null and is_instance_valid(_selo) and not _indo:
		# respira: sobe 1 px por um instante a cada 1,6 s
		var f := fmod(_t, 1.6) / 1.6
		_selo_e.position.y = -1.0 if f > 0.7 and f < 0.8 else 0.0
		_selo_d.position.y = _selo_e.position.y
		if _brilho.visible:
			_brilho.modulate.a = 1.0 if fmod(_t, 0.5) < 0.25 else 0.0


## r6 (D027): "Assinar" = o Bart rabisca a assinatura (~0,5 s), o carimbo da empresa bate, e só então o selo quebra.
func _quebrar() -> void:
	if _indo:
		return
	_indo = true
	Jogo.escolher_contrato(_indice)
	_brilho.visible = false
	Som.tocar("papel", 1.6, -6.0)
	var tw := create_tween()
	tw.tween_method(func(v: float) -> void:
		_ass_prog = v
		_ass.queue_redraw(), 0.0, 1.0, float(Feel.FEEL.get("assinatura_t", 0.5)))
	tw.tween_interval(0.12)
	tw.tween_callback(_bater_carimbo)
	tw.tween_interval(0.55)
	tw.tween_callback(_quebrar_selo)


func _bater_carimbo() -> void:
	var cb := UI.carimbo([Txt.t("assinar_concluido")], "Texto10", UI.cor("cera_2"), 11)
	_pc.add_child(cb)
	UI.ajustar_carimbo(cb)
	cb.position = _ass_pos - (cb.size / 2).round()
	cb.scale = Vector2(3, 3)
	cb.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(cb, "modulate:a", 1.0, 0.05)
	tw.parallel().tween_property(cb, "scale", Vector2(0.94, 0.94), 0.1).set_ease(Tween.EASE_IN)
	tw.tween_callback(func() -> void:
		Som.tocar("carimbo")
		var tt := create_tween()
		for k in 2:
			tt.tween_property(palco, "position", palco.position + Vector2(-2, 1), 0.04)
			tt.tween_property(palco, "position", palco.position, 0.04))
	tw.tween_property(cb, "scale", Vector2.ONE, 0.08)


func _desenhar_assinatura() -> void:
	if _ass_prog <= 0.0:
		return
	if _ass_pts.is_empty():
		# rabisco "Bart": laçadas que andam para a direita, com um traço final
		for i in 60:
			var t := i / 59.0
			var x := 2.0 + t * 74.0 + sin(t * TAU * 5.0) * 4.0
			var y := 13.0 - sin(t * TAU * 5.0 + 1.2) * 6.0 * (1.0 - t * 0.5) - t * 3.0
			_ass_pts.append(Vector2(x, y).round())
		_ass_pts.append(Vector2(16, 19))
		_ass_pts.append(Vector2(84, 15))
	var n := clampi(int(ceil(_ass_prog * _ass_pts.size())), 2, _ass_pts.size())
	_ass.draw_polyline(_ass_pts.slice(0, n), UI.cor("tinta"), 1.0)


func _quebrar_selo() -> void:
	Som.tocar("selo")
	# tremor do palco: 1 px, 2 vezes
	var tw := create_tween()
	for k in 2:
		tw.tween_property(palco, "position", palco.position + Vector2(1, -1), 0.06).set_trans(Tween.TRANS_LINEAR)
		tw.tween_property(palco, "position", palco.position, 0.06)
	# as metades do selo: abrem e caem (em passos, como o protótipo)
	for lado in 2:
		var t: TextureRect = _selo_e if lado == 0 else _selo_d
		var sx := -1.0 if lado == 0 else 1.0
		var tt := create_tween()
		tt.tween_property(t, "position", t.position + Vector2(4 * sx, -3), 0.14)
		tt.tween_property(t, "position", t.position + Vector2(15 * sx, 42), 0.56).set_ease(Tween.EASE_IN)
		tt.parallel().tween_property(t, "modulate:a", 0.0, 0.56)
	# lascas de cera
	for k in 8:
		var l := ColorRect.new()
		l.color = UI.cor("cera_2")
		l.size = Vector2(2, 2)
		l.position = _selo.position + Vector2(14 + (k % 4) * 3, 12 + (k / 4) * 6)
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		palco.add_child(l)
		var dx := (1.0 if k % 2 else -1.0) * (6 + k * 3)
		var dy := -10.0 - (k % 3) * 6
		var tl := create_tween()
		tl.tween_property(l, "position", l.position + Vector2(dx, dy), 0.25)
		tl.tween_property(l, "position", l.position + Vector2(dx * 1.6, dy + 50), 0.45).set_ease(Tween.EASE_IN)
		tl.parallel().tween_property(l, "modulate:a", 0.0, 0.45)
	# "A Forja..." e vai
	var ida := ColorRect.new()
	ida.color = UI.cor("contorno")
	ida.color.a = 0.0
	ida.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ida.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(ida)
	# r26: com os chamados em lugares diferentes, a ida diz o lugar do contrato (antes era sempre "A Forja...")
	var lt := UI.txt(Txt.t("local_" + str(c.get("cenario", "forja"))) + "...", "Claro30", Vector2.ZERO, ida)
	lt.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	lt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lt.grow_horizontal = Control.GROW_DIRECTION_BOTH
	lt.grow_vertical = Control.GROW_DIRECTION_BOTH
	lt.modulate.a = 0.0
	var ti := create_tween()
	ti.tween_interval(0.38)
	ti.tween_property(ida, "color:a", 1.0, 0.3)
	ti.parallel().tween_property(lt, "modulate:a", 1.0, 0.3)
	ti.tween_interval(0.35)
	ti.tween_callback(func() -> void: Jogo.ir("local"))


func _unhandled_input(event: InputEvent) -> void:
	if _pc != null and event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_fechar()
	elif event.is_action_pressed("confirmar") and get_viewport().gui_get_focus_owner() == null:
		if _pc != null:
			_quebrar()
		elif _mesa.visible:
			_abrir(0)
