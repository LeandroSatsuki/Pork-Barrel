extends RefCounted
## Peças da papelaria da agência. A área segura é a mesma do HUD (640 × 360).

static func bloco(pai: Control, r: Rect2, cor: Color) -> ColorRect:
	var p := ColorRect.new()
	p.position = r.position
	p.size = r.size
	p.color = cor
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pai.add_child(p)
	return p


static func texto(pai: Control, rotulo: String, r: Rect2, tam: int, cor: Color, quebra := false) -> Label:
	var l := UI.label(rotulo, tam, cor)
	pai.add_child(l)
	l.clip_text = true
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	if quebra:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.add_theme_constant_override("line_spacing", 2)
	else:
		UI.encolher(l, r.size.x)
	l.position = r.position
	l.size = r.size
	return l


static func botao(pai: Control, rotulo: String, r: Rect2, cb: Callable, principal := false) -> Button:
	var b := UI.botao(rotulo, cb, 8)
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.position = r.position
	b.size = r.size
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_stylebox_override("normal", UI.caixa(UI.cor("cera_2") if principal else UI.cor("fundo"), UI.cor("contorno"), 0))
	b.add_theme_stylebox_override("hover", UI.caixa(UI.cor("contorno"), UI.cor("papel"), 0))
	b.add_theme_stylebox_override("pressed", UI.caixa(UI.cor("contorno"), UI.cor("cera_2"), 0))
	for estado in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		b.add_theme_color_override(estado, UI.cor("creme"))
	var aro := StyleBoxFlat.new()
	aro.draw_center = false
	aro.border_color = UI.cor("ouro_1")
	aro.set_border_width_all(2)
	b.add_theme_stylebox_override("focus", aro)
	pai.add_child(b)
	return b


static func folha(pai: Control, r: Rect2) -> Control:
	var p := bloco(pai, r, UI.cor("papel"))
	bloco(p, Rect2(0, 0, r.size.x, 3), UI.cor("cera_2"))
	return p


static func fotografia(pai: Control, imagem: Texture2D, r: Rect2) -> TextureRect:
	var foto := TextureRect.new()
	foto.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	foto.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	foto.texture = imagem
	foto.position = r.position
	foto.size = r.size
	foto.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pai.add_child(foto)
	return foto


static func cabecalho(pai: Control, titulo: String, info := "") -> void:
	texto(pai, titulo, Rect2(14, 6, 380, 28), 16, UI.cor("creme"))
	var l := texto(pai, info, Rect2(395, 8, 231, 24), 8, UI.cor("papel"))
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	bloco(pai, Rect2(14, 34, 612, 1), UI.cor("papel_3"))
