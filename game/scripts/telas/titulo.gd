extends Control
## Menu de título. O primeiro Jogar entra no prólogo; o restante da sessão volta à agência.
const CONFIG := preload("res://scripts/telas/configuracoes.gd")
var acoes: VBoxContainer
var pagina: Control
var configs: Button
var creditos: Button

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self)
	pagina = UI.palco(self)
	# A pintura inteira é o lado esquerdo. Na direita, a folha azul da instituição.
	var fundo := ColorRect.new()
	fundo.color = UI.cor("azul")
	fundo.size = Vector2(640,360)
	fundo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pagina.add_child(fundo)
	_arte("res://assets/identidade/barao.webp",Rect2(0,0,288,360))
	_cunhagem()
	_regua(Rect2(288,0,3,360),"contorno")
	_regua(Rect2(291,0,2,360),"cera_2")
	_regua(Rect2(294,0,1,360),"papel_3")
	# O brasão identifica a companhia mesmo sem legenda ou subtítulo.
	UI.selo_empresa(pagina,Vector2(468,42),27)
	_regua(Rect2(351,41,67,1),"frio_2")
	_regua(Rect2(518,41,67,1),"frio_2")
	_arte("res://assets/identidade/titulo.png",Rect2(350,76,236,114))
	acoes = VBoxContainer.new()
	acoes.position = Vector2(373,211)
	acoes.size = Vector2(190,121)
	acoes.add_theme_constant_override("separation",7)
	pagina.add_child(acoes)
	var jogar := _acao("m_jogar",_jogar,true)
	configs = _acao("configuracoes",_configuracoes)
	creditos = _acao("m_creditos",_creditos)
	jogar.grab_focus()

func _regua(rect: Rect2, cor: String) -> void:
	var linha := ColorRect.new()
	linha.position = rect.position
	linha.size = rect.size
	linha.color = UI.cor(cor)
	linha.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pagina.add_child(linha)

func _arte(caminho: String, rect: Rect2) -> void:
	var img := TextureRect.new()
	img.texture = load(caminho)
	img.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	img.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	img.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	img.position = rect.position
	img.size = rect.size
	img.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pagina.add_child(img)

## A estampa da instituição ocupa só a face visível da moeda pintada. O casco
## passa à frente dela; borda, espessura e riscos exteriores continuam na gravura.
func _cunhagem() -> void:
	var selo := Polygon2D.new()
	var recorte := PackedVector2Array([
		Vector2(418,1254),Vector2(433,1233),Vector2(449,1231),Vector2(503,1235),
		Vector2(553,1240),Vector2(577,1245),Vector2(600,1247),Vector2(653,1244),
		Vector2(692,1240),Vector2(738,1234),Vector2(744,1244),Vector2(738,1261),
		Vector2(717,1280),Vector2(679,1299),Vector2(622,1316),Vector2(561,1324),
		Vector2(504,1324),Vector2(461,1311),Vector2(433,1294),Vector2(420,1273)])
	var matriz := load("res://assets/identidade/moeda.png") as Texture2D
	selo.texture = matriz
	selo.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	selo.polygon = recorte
	var uvs := PackedVector2Array()
	for pos in recorte:
		var u := (pos.x - 410.0) / 344.0
		var v := (pos.y - 1180.0 + (pos.x - 571.0) * 0.07) / 149.0
		uvs.append(Vector2(0.12 + u * 0.76,0.08 + v * 0.82) * matriz.get_size())
	selo.uv = uvs
	selo.scale = Vector2(288.0/1122.0,360.0/1402.0)
	pagina.add_child(selo)

func _acao(chave: String, cb: Callable, principal := false) -> Button:
	var b := UI.botao(Txt.t(chave), cb, 10)
	b.name = chave
	b.theme_type_variation = "Navegacao"
	var seta := Polygon2D.new()
	seta.polygon = PackedVector2Array([Vector2(-13,9),Vector2(-5,14),Vector2(-13,19)])
	seta.color = UI.OURO
	seta.visible = false
	b.add_child(seta)
	b.focus_entered.connect(func() -> void: seta.show())
	b.focus_exited.connect(func() -> void: seta.hide())
	b.custom_minimum_size.y = 35 if principal else 27
	if principal:
		b.add_theme_font_size_override("font_size",16)
	acoes.add_child(b)
	return b

func _jogar() -> void:
	Jogo.ir("escritorio" if Jogo.abertura_vista else "abertura")

func _configuracoes() -> void:
	pagina.hide()
	var painel := CONFIG.new()
	add_child(painel)
	painel.fechada.connect(func() -> void:
		configs.text = Txt.t("configuracoes")
		creditos.text = Txt.t("m_creditos")
		(acoes.get_node("m_jogar") as Button).text = Txt.t("m_jogar")
		pagina.show()
		configs.grab_focus())

func _creditos() -> void:
	pagina.hide()
	var painel := UI.palco(self)
	var folha := UI.painel(UI.PAPEL, UI.TINTA)
	folha.position = Vector2(110,69)
	folha.size = Vector2(420,222)
	painel.add_child(folha)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation",16)
	folha.add_child(col)
	col.add_child(UI.label(Txt.t("m_creditos"),24,UI.TINTA))
	var texto := UI.label(Txt.t("creditos_txt"),8,UI.TINTA)
	texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	texto.size_flags_vertical = Control.SIZE_EXPAND_FILL
	col.add_child(texto)
	var voltar := UI.botao(Txt.t("m_voltar"),func() -> void: _voltar_creditos(painel),10)
	col.add_child(voltar)
	painel.name = "Creditos"
	voltar.grab_focus()

func _voltar_creditos(painel: Control) -> void:
	painel.queue_free()
	pagina.show()
	creditos.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and has_node("Creditos"):
		get_viewport().set_input_as_handled()
		_voltar_creditos(get_node("Creditos"))
