class_name Dialogo
extends Control
## Falas entre contratos. O quadro muda de tamanho com a pressão da conversa.
signal terminou

const ILUSTRADOS := ["hogsworth","bart","rosana","coach","juninho","gato"]
var falas: Array = []
var modo := "cena"
var area := Rect2(0,0,640,360)
var _i := -1
var _palco: Control
var _quadro: Panel
var _imagem: TextureRect
var _balao: Panel
var _nome: Label
var _texto: RichTextLabel
var _avanco: Button
var _pular: Button
var _fechado := false
var _foco_anterior: Control

static func retrato(quem: String, expr := "") -> Texture2D:
	if quem == "bart" and expr in ["assustado","derrotado"]:
		return load("res://assets/identidade/bart_recolhido.webp")
	if quem == "hogsworth" and expr == "desconfia":
		return load("res://assets/identidade/hogsworth_olho.webp")
	if quem in ILUSTRADOS:
		return load("res://assets/identidade/%s.webp" % quem)
	return preload("res://assets/identidade/brasao.png")

static func cena(lista: Array) -> Dialogo:
	var dl := Dialogo.new()
	dl.falas = lista
	return dl

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP if modo == "cena" else Control.MOUSE_FILTER_IGNORE
	if modo == "cena":
		_foco_anterior = get_viewport().gui_get_focus_owner()
		var fundo := ColorRect.new()
		fundo.color = UI.FUNDO
		fundo.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fundo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		add_child(fundo)
	_palco = UI.palco(self)
	_quadro = _painel(UI.TINTA)
	_imagem = TextureRect.new()
	_imagem.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_imagem.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_imagem.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_imagem.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_quadro.clip_contents = true
	_quadro.add_child(_imagem)
	_balao = _painel(UI.PAPEL)
	_nome = UI.label("",8,UI.VERMELHO)
	_balao.add_child(_nome)
	_texto = RichTextLabel.new()
	_texto.add_theme_font_size_override("normal_font_size",8)
	_texto.add_theme_color_override("default_color", UI.TINTA)
	_texto.add_theme_constant_override("line_separation",3)
	_texto.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_texto.bbcode_enabled = true
	_texto.scroll_active = false
	_balao.add_child(_texto)
	if modo == "cena":
		_pular = UI.botao(Txt.t("pular"),_fim,8)
		_botao(_pular,Rect2(18,319,94,28))
		_avanco = UI.botao(["Next","Avancar"][Txt.lang],avancar,8)
		_botao(_avanco,Rect2(502,319,120,28))
		_avanco.grab_focus()
	avancar()

func _painel(cor: Color) -> Panel:
	var p := Panel.new()
	p.add_theme_stylebox_override("panel", UI.caixa(cor,UI.TINTA,0))
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_palco.add_child(p)
	return p

func _botao(b: Button, r: Rect2) -> void:
	_palco.add_child(b)
	_colocar(b,r)
	b.focus_neighbor_left = b.get_path()
	b.focus_neighbor_right = b.get_path()
	if is_instance_valid(_avanco) and is_instance_valid(_pular):
		_pular.focus_next = _avanco.get_path()
		_avanco.focus_next = _pular.get_path()
		_pular.focus_previous = _avanco.get_path()
		_avanco.focus_previous = _pular.get_path()
		_pular.focus_neighbor_right = _avanco.get_path()
		_avanco.focus_neighbor_left = _pular.get_path()

func _colocar(c: Control, r: Rect2) -> void:
	c.position = r.position
	c.size = r.size

func avancar() -> void:
	if _fechado:
		return
	_i += 1
	if _i >= falas.size():
		_fim()
		return
	var f: Dictionary = falas[_i]
	var quem := str(f.get("quem",""))
	var pressao := str(f.get("expr","")) in ["grita","furioso","irritada","desconfia"]
	_imagem.texture = retrato(quem,str(f.get("expr","")))
	var quadro := Rect2(area.position-Vector2(0,50),Vector2(50,50))
	var balao := area
	if modo == "cena":
		quadro = Rect2(14,16,348,278) if pressao else Rect2(28,26,252,250)
		balao = Rect2(327,93,293,152) if pressao else Rect2(255,107,363,128)
	_colocar(_quadro,quadro)
	_colocar(_imagem,Rect2(Vector2(2,2),quadro.size-Vector2(4,4)))
	_colocar(_balao,balao)
	var pad := 12 if modo == "cena" else 5
	_colocar(_nome,Rect2(pad,pad,balao.size.x-2*pad,16))
	_nome.text = str(f.get("nome",""))
	_nome.clip_text = true
	_colocar(_texto,Rect2(pad,pad+17,balao.size.x-2*pad,balao.size.y-pad*2-17))
	_texto.text = Narrativa.bbcode(str(f.get("texto","")))
	if modo == "cena":
		var efeitos: Dictionary = f.get("efeito",{})
		if efeitos.has("som"):
			Som.tocar(str(efeitos["som"]))
		Jogo.log_lab("LAB dialogo fala=%d quem=%s" % [_i,quem])

func _input(ev: InputEvent) -> void:
	if modo != "cena" or not is_visible_in_tree() or _fechado:
		return
	if ev.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_fim()
	elif ev.is_action_pressed("confirmar"):
		get_viewport().set_input_as_handled()
		if _pular.has_focus():
			_fim()
		else:
			avancar()

func _gui_input(ev: InputEvent) -> void:
	if modo == "cena" and ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT and ev.pressed:
		accept_event()
		avancar()

func _fim() -> void:
	if _fechado:
		return
	_fechado = true
	if is_instance_valid(_foco_anterior) and _foco_anterior.is_visible_in_tree():
		_foco_anterior.grab_focus()
	terminou.emit()
	if modo == "cena":
		queue_free()

static func fala(quem: String, expr: String, par: Variant, efeito: Variant = {}) -> Dictionary:
	var nome := ""
	match quem:
		"hogsworth","bart","rosana","juninho","gato": nome = Txt.t("n_" + quem)
		_: nome = Narrativa.t(Narrativa.segurado(quem).get("nome",quem))
	return {"quem":quem,"expr":expr,"nome":nome,"texto":Narrativa.t(par),"efeito":efeito if efeito is Dictionary else {}}
