extends Control
## Tela 1 — Título (r4, D021): menu temático. Fundo = a mesa do escritório (textura pixel, do protótipo);
## as opções ficam dentro de um contrato. Ao escolher uma opção que muda de página, o contrato se fecha
## (os rolos se encontram no meio) e reabre com as novas opções.
## Páginas: principal (Jogar, Opções, Idioma, Modo ajuda, Créditos), jogar, opções, créditos.

const X := 196
const Y := 40
const W := 248
const H := 278

var palco: Control
var _doc: Control            # papel + conteúdo (fecha/abre)
var _conteudo: Control
var _rolo_c: TextureRect
var _rolo_b: TextureRect
var _pagina := "principal"
var _ocupado := false


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var f := TextureRect.new()
	f.texture = UI.spr("mesa")
	f.stretch_mode = TextureRect.STRETCH_TILE
	f.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	f.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(f)
	palco = UI.palco(self)
	_doc = Control.new()
	_doc.position = Vector2(X, Y)
	_doc.size = Vector2(W, H)
	_doc.clip_contents = true
	_doc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	palco.add_child(_doc)
	UI.img("papel_contrato", Vector2.ZERO, _doc)
	_rolo_c = UI.img("rolo", Vector2(X - 8, Y - 5), palco)
	_rolo_b = UI.img("rolo", Vector2(X - 8, Y + H - 5), palco)
	_montar_pagina()
	add_child(DicaHover.new())


func _montar_pagina() -> void:
	if _conteudo != null:
		_conteudo.queue_free()
	_conteudo = Control.new()
	_conteudo.size = Vector2(W, H)
	_conteudo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_doc.add_child(_conteudo)
	# cabeçalho de todo contrato: a empresa do protagonista
	UI.selo_empresa(_conteudo, Vector2(W - 22, 18), 9)
	var emp := UI.txt(Txt.t("empresa").to_upper(), "Texto10Fraco", Vector2(14, 8), _conteudo)
	emp.size = Vector2(W - 50, 12)
	var t := UI.txt("PORK BARREL", "Display40", Vector2(0, 22), _conteudo)
	t.size = Vector2(W, 40)
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	# Sem subtítulo: o dono quer só "Pork Barrel" (23/11).
	UI.img("divisor", Vector2(14, 80), _conteudo)
	var y := 94
	match _pagina:
		"principal":
			_opcao(Txt.t("m_jogar"), y, func() -> void: _ir_pagina("jogar"))
			_opcao(Txt.t("m_opcoes"), y + 30, func() -> void: _ir_pagina("opcoes"))
			_opcao("%s: %s" % [Txt.t("m_idioma"), Txt.t("m_lingua_atual")], y + 60, _trocar_idioma)
			var aj := _opcao("%s: %s" % [Txt.t("modo_ajuda"), Txt.t("ligado" if Jogo.modo_ajuda else "desligado")], y + 90, _trocar_ajuda)
			UI.dica(aj, Txt.t("modo_ajuda"), Txt.t("modo_ajuda_d"))
			_opcao(Txt.t("m_creditos"), y + 120, func() -> void: _ir_pagina("creditos"))
		"jogar":
			_linha_info(Txt.t("economias", Jogo.economias), y)
			_linha_info(Jogo.capitulo_txt(), y + 18)
			_opcao(Txt.t("m_semana"), y + 48, func() -> void: _fechar_e(func() -> void: Jogo.ir("escritorio" if Jogo.abertura_vista else "abertura")))
			_opcao(Txt.t("m_voltar"), y + 140, func() -> void: _ir_pagina("principal"))
		"opcoes":
			_linha_info(Txt.t("volume"), y)
			var s := HSlider.new()
			s.min_value = 0.0
			s.max_value = 1.0
			s.step = 0.05
			s.value = Jogo.volume
			s.position = Vector2(24, y + 18)
			s.size = Vector2(W - 48, 16)
			s.value_changed.connect(func(x: float) -> void:
				Jogo.set_volume(x)
				Som.tocar("bip"))
			s.drag_ended.connect(func(_c: bool) -> void: Jogo.salvar())
			_conteudo.add_child(s)
			_opcao("%s: %s" % [Txt.t("balanco"), Txt.t("ligado" if Jogo.balanco else "desligado")], y + 48, func() -> void:
				Jogo.balanco = not Jogo.balanco
				Jogo.salvar()
				_montar_pagina())
			_opcao(Txt.t("m_voltar"), y + 140, func() -> void: _ir_pagina("principal"))
		"creditos":
			var c := UI.txt(Txt.t("creditos_txt"), "Texto10", Vector2(18, y), _conteudo)
			c.size = Vector2(W - 36, 120)
			c.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			_opcao(Txt.t("m_voltar"), y + 140, func() -> void: _ir_pagina("principal"))


func _linha_info(texto: String, y: int) -> void:
	var l := UI.txt(texto, "Texto12Fraco", Vector2(0, y), _conteudo)
	l.size = Vector2(W, 14)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER


## Uma opção do contrato: texto display; no hover, sobe 1 px e ganha a seta ▸ (como os botões de papel).
func _opcao(texto: String, y: int, acao: Callable) -> Control:
	var l := UI.txt(texto, "Display20", Vector2(0, y), _conteudo)
	l.size = Vector2(W, 22)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.mouse_filter = Control.MOUSE_FILTER_STOP
	l.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	l.mouse_entered.connect(func() -> void:
		l.text = "▸ " + texto + " ◂"
		l.add_theme_color_override("font_color", UI.cor("cera_2"))
		l.position.y = y - 1)
	l.mouse_exited.connect(func() -> void:
		l.text = texto
		l.remove_theme_color_override("font_color")
		l.position.y = y)
	l.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and (ev as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT and not _ocupado:
			Som.tocar("clique")
			acao.call())
	return l


func _trocar_idioma() -> void:
	Txt.alternar()
	Jogo.salvar()
	_montar_pagina()


func _trocar_ajuda() -> void:
	Jogo.modo_ajuda = not Jogo.modo_ajuda
	Jogo.salvar()
	_montar_pagina()


# ---------- o contrato fecha (os rolos se encontram) e reabre ----------
func _ir_pagina(p: String) -> void:
	_fechar_e(func() -> void:
		_pagina = p
		_montar_pagina()
		_abrir())


func _fechar_e(depois: Callable) -> void:
	if _ocupado:
		return
	_ocupado = true
	Som.tocar("selo", 1.2, -8.0)
	var meio := Y + H / 2.0 - 5
	var tw := create_tween()
	for k in range(1, 7):   # em passos, como pixel art
		var f := k / 6.0
		tw.tween_callback(func() -> void:
			_rolo_c.position.y = roundf(lerpf(Y - 5, meio, f))
			_rolo_b.position.y = roundf(lerpf(Y + H - 5, meio, f))
			_doc.position.y = roundf(lerpf(Y, meio + 5, f))
			_doc.size.y = roundf(lerpf(H, 0, f)))
		tw.tween_interval(0.03)
	tw.tween_callback(func() -> void:
		_ocupado = false
		depois.call())


func _abrir() -> void:
	_ocupado = true
	var meio := Y + H / 2.0 - 5
	var tw := create_tween()
	for k in range(1, 7):
		var f := k / 6.0
		tw.tween_callback(func() -> void:
			_rolo_c.position.y = roundf(lerpf(meio, Y - 5, f))
			_rolo_b.position.y = roundf(lerpf(meio, Y + H - 5, f))
			_doc.position.y = roundf(lerpf(meio + 5, Y, f))
			_doc.size.y = roundf(lerpf(0, H, f)))
		tw.tween_interval(0.03)
	tw.tween_callback(func() -> void: _ocupado = false)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("confirmar") and not _ocupado:
		if _pagina == "principal":
			_ir_pagina("jogar")
		elif _pagina == "jogar":
			_fechar_e(func() -> void: Jogo.ir("escritorio" if Jogo.abertura_vista else "abertura"))
