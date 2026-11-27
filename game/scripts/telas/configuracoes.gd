extends Control
## Uma ficha para as preferências, acessível tanto do título quanto da pausa.
signal fechada
var folha: PanelContainer
var col: VBoxContainer
var idioma: Button

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	UI.tela_base(self)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var palco := UI.palco(self)
	folha = UI.painel(UI.PAPEL, UI.TINTA)
	folha.position = Vector2(76,22)
	folha.size = Vector2(488,316)
	palco.add_child(folha)
	_montar()
	idioma.grab_focus()

func _montar() -> void:
	if is_instance_valid(col):
		folha.remove_child(col)
		col.queue_free()
	col = VBoxContainer.new()
	col.add_theme_constant_override("separation",6)
	folha.add_child(col)
	var cab := PanelContainer.new()
	cab.add_theme_stylebox_override("panel",UI.caixa(UI.cor("azul")))
	col.add_child(cab)
	cab.add_child(UI.label(Txt.t("configuracoes"),24,UI.PAPEL))
	idioma = _chave("m_idioma",Txt.t("m_lingua_atual"),_trocar_idioma)
	_regua("volume",0.0,1.0,0.05,Jogo.volume)
	_regua("fov",70.0,100.0,1.0,Jogo.fov)
	_regua("sens",0.03,0.4,0.01,Jogo.sens)
	_chave("balanco",_estado(Jogo.balanco),func(b: Button) -> void:
		Jogo.balanco = not Jogo.balanco
		b.text = _estado(Jogo.balanco)
		Jogo.salvar())
	_chave("modo_ajuda",_estado(Jogo.modo_ajuda),func(b: Button) -> void:
		Jogo.modo_ajuda = not Jogo.modo_ajuda
		b.text = _estado(Jogo.modo_ajuda)
		Jogo.salvar())
	var espaco := Control.new()
	espaco.size_flags_vertical = Control.SIZE_EXPAND_FILL
	espaco.mouse_filter = Control.MOUSE_FILTER_IGNORE
	col.add_child(espaco)
	var voltar := UI.botao(Txt.t("m_voltar"),_fechar,10)
	voltar.theme_type_variation = "Navegacao"
	voltar.custom_minimum_size = Vector2(120,25)
	voltar.size_flags_horizontal = Control.SIZE_SHRINK_END
	col.add_child(voltar)

func _linha(chave: String) -> HBoxContainer:
	var h := HBoxContainer.new()
	h.custom_minimum_size.y = 25
	h.add_theme_constant_override("separation",8)
	col.add_child(h)
	var l := UI.label(Txt.t(chave),8,UI.TINTA)
	l.custom_minimum_size.x = 209
	h.add_child(l)
	return h

func _regua(chave: String, minimo: float, maximo: float, passo: float, inicial: float) -> void:
	var h := _linha(chave)
	var s := HSlider.new()
	s.name = chave
	s.accessibility_name = Txt.t(chave)
	s.min_value = minimo
	s.max_value = maximo
	s.step = passo
	s.value = inicial
	s.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	s.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	h.add_child(s)
	var n := UI.label(_valor(chave,inicial),8,UI.TINTA,HORIZONTAL_ALIGNMENT_RIGHT)
	n.custom_minimum_size.x = 42
	h.add_child(n)
	s.value_changed.connect(func(v: float) -> void:
		match chave:
			"volume": Jogo.set_volume(v)
			"fov":
				Jogo.fov = v
				Feel.FEEL["fov"] = v
			"sens":
				Jogo.sens = v
				Feel.FEEL["sens"] = v
		n.text = _valor(chave,v)
		Jogo.salvar())
	s.focus_entered.connect(func() -> void: n.add_theme_color_override("font_color",UI.VERMELHO))
	s.focus_exited.connect(func() -> void: n.add_theme_color_override("font_color",UI.TINTA))

func _valor(chave: String, valor: float) -> String:
	if chave == "volume":
		return "%d%%" % roundi(valor * 100.0)
	return "%.2f" % valor if chave == "sens" else "%d" % roundi(valor)

func _chave(chave: String, texto: String, acao: Callable) -> Button:
	var h := _linha(chave)
	var b := Button.new()
	b.text = texto
	b.accessibility_name = Txt.t(chave) + " " + texto
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.theme_type_variation = "Navegacao"
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.pressed.connect(func() -> void:
		Som.tocar("clique")
		acao.call(b)
		if is_instance_valid(b):
			b.accessibility_name = Txt.t(chave) + " " + b.text)
	h.add_child(b)
	return b

func _estado(valor: bool) -> String:
	return Txt.t("ligado" if valor else "desligado")

func _trocar_idioma(_botao: Button) -> void:
	Txt.alternar()
	Jogo.salvar()
	_montar()
	idioma.grab_focus()

func _input(event: InputEvent) -> void:
	if is_visible_in_tree() and event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_fechar()

func _fechar() -> void:
	hide()
	fechada.emit()
	queue_free()
