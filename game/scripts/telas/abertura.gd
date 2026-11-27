extends Control
## A página se revela em quatro cortes, no tempo do leitor. A leitura em EN
## usa a mesma matriz de tinta, com nova composição dentro dos balões.
const PAGINA := preload("res://assets/identidade/parede.webp")
const QUADROS := [Rect2(0,0,617,333), Rect2(617,0,283,333), Rect2(0,333,359,267), Rect2(359,333,541,267)]
const ESCALA := 0.564
var _quadro := 0
var _saindo := false
var _folha: Control
var _avanco: Button
var _pular: Button
var _contador: Label
var _falas: Array

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	UI.tela_base(self, UI.FUNDO)
	var palco := UI.palco(self)
	_falas = Narrativa.episodio("abertura")
	_folha = Control.new()
	_folha.position = Vector2(7,11)
	_folha.size = Vector2(900,600) * ESCALA
	_folha.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_folha.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	palco.add_child(_folha)
	_folha.draw.connect(_desenhar)
	_folha.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
			_folha.accept_event()
			_avancar())
	var selo := TextureRect.new()
	selo.texture = preload("res://assets/identidade/brasao.png")
	selo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	selo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	selo.position = Vector2(552,18)
	selo.size = Vector2(56,56)
	selo.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	selo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	palco.add_child(selo)
	_contador = UI.label("",8,UI.PAPEL,HORIZONTAL_ALIGNMENT_CENTER)
	_contador.position = Vector2(519,231)
	_contador.size = Vector2(117,22)
	palco.add_child(_contador)
	_avanco = UI.botao("", _avancar, 8)
	_botao(palco, _avanco, 263)
	_pular = UI.botao(Txt.t("pular"), _fim, 8)
	_botao(palco, _pular, 306)
	_atualizar()
	_avanco.grab_focus()

func _botao(palco: Control, b: Button, y: int) -> void:
	b.position = Vector2(522,y)
	b.size = Vector2(112,30)
	palco.add_child(b)

func _desenhar() -> void:
	_folha.draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE*ESCALA)
	_folha.draw_texture_rect(PAGINA,Rect2(0,0,900,600),false)
	if Txt.lang == 0:
		_letrar_en()
	for i in range(_quadro+1,QUADROS.size()):
		var r: Rect2 = QUADROS[i]
		_folha.draw_rect(r, UI.FUNDO)
		_folha.draw_rect(r.grow(-3), UI.cor("frio_2").darkened(0.45), false, 1.6)

func _letrar_en() -> void:
	var papel := Color("#f4e6cd")
	var tinta := Color("#141b20")
	_folha.draw_set_transform(Vector2(133,85)*ESCALA,0,Vector2(81,62)*ESCALA)
	_folha.draw_circle(Vector2.ZERO,1.0,papel,true,-1,false)
	_folha.draw_set_transform(Vector2.ZERO,0,Vector2.ONE*ESCALA)
	_folha.draw_colored_polygon(PackedVector2Array([Vector2(690,25),Vector2(847,19),Vector2(859,39),Vector2(843,57),Vector2(691,63),Vector2(678,50)]),papel)
	_folha.draw_set_transform(Vector2(81,394)*ESCALA,0,Vector2(63,32)*ESCALA)
	_folha.draw_circle(Vector2.ZERO,1.0,papel,true,-1,false)
	_folha.draw_set_transform(Vector2(780,376)*ESCALA,0,Vector2(71,23)*ESCALA)
	_folha.draw_circle(Vector2.ZERO,1.0,papel,true,-1,false)
	_folha.draw_set_transform(Vector2.ZERO,0,Vector2.ONE*ESCALA)
	var fonte := ThemeDB.fallback_font
	var linha1 := Narrativa.t(_falas[0]["fala"]).replace(" admitted","\nadmitted")
	_folha.draw_multiline_string(fonte, Vector2(69,76),linha1,HORIZONTAL_ALIGNMENT_CENTER,129,19,-1,tinta)
	var caixas := [Rect2(691,49,155,22),Rect2(21,400,123,19),Rect2(710,381,141,18)]
	for i in caixas.size():
		var r: Rect2 = caixas[i]
		_folha.draw_string(fonte,r.position,Narrativa.t(_falas[i+1]["fala"]),HORIZONTAL_ALIGNMENT_CENTER,r.size.x,int(r.size.y),tinta)

func _atualizar() -> void:
	_contador.text = "%02d / %02d" % [_quadro+1,QUADROS.size()]
	_pular.visible = _quadro < QUADROS.size()-1
	_avanco.text = (["To the office","Escritorio"][Txt.lang] if _quadro == QUADROS.size()-1 else ["Next","Avancar"][Txt.lang])
	_folha.queue_redraw()

func _avancar() -> void:
	if _quadro == QUADROS.size()-1:
		_fim()
		return
	_quadro += 1
	_atualizar()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_fim()

func _fim() -> void:
	if _saindo:
		return
	_saindo = true
	Jogo.abertura_vista = true
	Jogo.log_lab("LAB abertura fim")
	Jogo.ir("escritorio")
