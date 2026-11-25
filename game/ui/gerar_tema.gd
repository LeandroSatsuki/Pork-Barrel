extends SceneTree
## Gera res://ui/theme.tres a partir dos tokens do protótipo aprovado (ui-proto/base.css e pixel.js).
## Rode depois de mudar tokens ou de pôr as fontes em res://ui/fontes/:
##   Godot --headless --path game --script res://ui/gerar_tema.gd
## Fontes (OFL, Google Fonts): res://ui/fontes/Jersey10-Regular.ttf (display e números) e
## res://ui/fontes/PixelifySans*.ttf (texto). Sem os arquivos, o tema usa a fonte padrão e avisa.

const TOKENS := {
	# rampa da paleta "Pintado Quente" (pixel.js PAL) e nomes do base.css
	"contorno": "#24152a", "ameixa_esc": "#3f2540", "ameixa": "#6b3a5a", "creme": "#fff3d6",
	"papel": "#f0dcae", "papel_2": "#d9b783", "papel_3": "#b48660",
	"madeira_1": "#eea55e", "madeira_2": "#c46a38", "madeira_3": "#85402f",
	"ferro_1": "#cfc9df", "ferro_2": "#8f88ab", "ferro_3": "#5b527c",
	"cera_1": "#f26c4c", "cera_2": "#c43a3c", "cera_3": "#7e2238",
	"ouro_1": "#ffe27a", "ouro_2": "#f0aa3a", "ouro_3": "#b5652e",
	"gosma_1": "#c8ee5c", "gosma_2": "#76b63e", "frio_1": "#a9cdf0", "frio_2": "#5c79b6", "frio_3": "#3a4580",
	"tinta": "#3a2232", "tinta_fraca": "#7a5548",
	"fundo": "#120a14", "barbante_morto": "#9a7a78", "barbante_portao": "#7a5a6a",
}


func _initialize() -> void:
	var t := Theme.new()
	for k: String in TOKENS:
		t.set_color(k, "Tokens", Color(TOKENS[k]))
	var display := _fonte("res://ui/fontes/Jersey10-Regular.ttf")
	var texto := _fonte_glob("res://ui/fontes", "PixelifySans")
	if texto != null:
		t.default_font = texto
	t.default_font_size = 12
	var tinta := Color(TOKENS["tinta"])
	var fraca := Color(TOKENS["tinta_fraca"])
	var papel := Color(TOKENS["papel"])
	var contorno := Color(TOKENS["contorno"])
	# Label padrão: tinta sobre papel
	t.set_color("font_color", "Label", tinta)
	# variações (tamanhos do base.css: s 10, m 12, l 20, xl 30, xxl 40)
	_var(t, "Texto10", texto, 10, tinta)
	_var(t, "Texto10Fraco", texto, 10, fraca)
	_var(t, "Texto12", texto, 12, tinta)
	_var(t, "Texto12Fraco", texto, 12, fraca)
	# r13: Jersey 10 é desenhada numa grade de 10 px: só 10/20/30/40 ficam nítidos (14, 16 e 24 borravam)
	_var(t, "Display10", display, 10, tinta)
	_var(t, "Display14", display, 10, tinta)
	_var(t, "Display16", display, 20, tinta)
	_var(t, "Display16Fraco", display, 20, fraca)
	_var(t, "Display20", display, 20, tinta)
	_var(t, "Display20Cera", display, 20, Color(TOKENS["cera_2"]))
	_var(t, "Display20Ouro", display, 20, Color(TOKENS["ouro_3"]))
	_var(t, "Display24", display, 20, tinta)
	_var(t, "Display30", display, 30, tinta)
	_var(t, "Display30Cera", display, 30, Color(TOKENS["cera_2"]))
	_var(t, "Display40", display, 40, tinta)
	# texto claro com sombra de 1 px (sobre o 3D escuro)
	for v: Array in [["Claro10", texto, 10, papel], ["Claro12", texto, 12, papel], ["Claro20Ouro", display, 20, Color(TOKENS["ouro_1"])],
			["Claro16Ouro", display, 20, Color(TOKENS["ouro_1"])], ["Claro30", display, 30, papel]]:
		_var(t, v[0], v[1], v[2], v[3])
		t.set_color("font_shadow_color", v[0], contorno)
		t.set_constant("shadow_offset_x", v[0], 1)
		t.set_constant("shadow_offset_y", v[0], 1)
	# número que voa (com contorno)
	for v: Array in [["Voa20Cera", Color(TOKENS["cera_1"])], ["Voa20Ouro", Color(TOKENS["ouro_1"])], ["Voa16Claro", papel]]:
		_var(t, v[0], display, 20, v[1])
		t.set_color("font_outline_color", v[0], contorno)
		t.set_constant("outline_size", v[0], 2)
	# RichTextLabel das linhas do laudo
	if texto != null:
		t.set_font("normal_font", "RichTextLabel", texto)
	t.set_font_size("normal_font_size", "RichTextLabel", 12)
	t.set_color("default_color", "RichTextLabel", tinta)
	# papel 9-slice (cantos de 3 px)
	var p9 := _caixa_tex("res://ui/sprites/papel9.png", 3)
	t.set_type_variation("Papel", "PanelContainer")
	t.set_stylebox("panel", "Papel", p9)
	t.set_type_variation("Dica", "PanelContainer")
	var dica := _caixa_tex("res://ui/sprites/papel9.png", 3)
	dica.content_margin_left = 6
	dica.content_margin_right = 6
	dica.content_margin_top = 4
	dica.content_margin_bottom = 5
	t.set_stylebox("panel", "Dica", dica)
	# caixas do calendário e da quantidade
	t.set_type_variation("Dia", "PanelContainer")
	t.set_stylebox("panel", "Dia", _flat(Color(TOKENS["papel_2"]), contorno, 3, 2))
	t.set_type_variation("DiaAtual", "PanelContainer")
	t.set_stylebox("panel", "DiaAtual", _flat(Color(TOKENS["ouro_1"]), contorno, 3, 2))
	t.set_type_variation("DiaFeito", "PanelContainer")
	t.set_stylebox("panel", "DiaFeito", _flat(Color(TOKENS["gosma_1"]), contorno, 3, 2))
	t.set_type_variation("Qtd", "PanelContainer")
	t.set_stylebox("panel", "Qtd", _flat(contorno, contorno, 2, 0))
	t.set_type_variation("Preco", "PanelContainer")
	t.set_stylebox("panel", "Preco", _flat(papel, contorno, 2, 0))
	# botões: papel; foco/hover com borda de ouro
	var bn := _caixa_tex("res://ui/sprites/papel9.png", 3)
	bn.content_margin_left = 8
	bn.content_margin_right = 8
	bn.content_margin_top = 2
	bn.content_margin_bottom = 3
	var bh := _flat(Color(TOKENS["creme"]), Color(TOKENS["ouro_2"]), 8, 2)
	for st: String in ["normal", "pressed", "disabled"]:
		t.set_stylebox(st, "Button", bn)
	t.set_stylebox("hover", "Button", bh)
	t.set_stylebox("focus", "Button", _flat(Color(0, 0, 0, 0), Color(TOKENS["ouro_1"]), 8, 1))
	for c: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		t.set_color(c, "Button", tinta)
	t.set_color("font_disabled_color", "Button", fraca)
	if display != null:
		t.set_font("font", "Button", display)
	t.set_font_size("font_size", "Button", 20)
	# tooltip nativo (se algum Control usar tooltip_text)
	t.set_stylebox("panel", "TooltipPanel", dica)
	t.set_color("font_color", "TooltipLabel", tinta)
	var r := ResourceSaver.save(t, "res://ui/theme.tres")
	print("TEMA salvo (", r, ") display=", display != null, " texto=", texto != null)
	quit()


func _var(t: Theme, nome: String, fonte: Font, tam: int, cor: Color) -> void:
	t.set_type_variation(nome, "Label")
	if fonte != null:
		t.set_font("font", nome, fonte)
	t.set_font_size("font_size", nome, tam)
	t.set_color("font_color", nome, cor)


func _fonte(caminho: String) -> FontFile:
	if not FileAccess.file_exists(caminho):
		push_warning("fonte faltando: " + caminho + " (usando a padrão)")
		return null
	var f := FontFile.new()
	f.load_dynamic_font(caminho)
	# pixel: sem antialias, sem hinting suave, sem posicionamento subpixel
	f.antialiasing = TextServer.FONT_ANTIALIASING_NONE
	f.hinting = TextServer.HINTING_NONE
	f.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	f.generate_mipmaps = false
	return f


func _fonte_glob(pasta: String, prefixo: String) -> FontFile:
	if not DirAccess.dir_exists_absolute(pasta):
		return null
	for a: String in DirAccess.get_files_at(pasta):
		if a.begins_with(prefixo) and (a.ends_with(".ttf") or a.ends_with(".otf")):
			return _fonte(pasta.path_join(a))
	push_warning("fonte faltando: " + prefixo + " em " + pasta + " (usando a padrão)")
	return null


func _caixa_tex(caminho: String, m: int) -> StyleBoxTexture:
	var s := StyleBoxTexture.new()
	s.texture = load(caminho)
	s.texture_margin_left = m
	s.texture_margin_right = m
	s.texture_margin_top = m
	s.texture_margin_bottom = m
	s.content_margin_left = m + 1
	s.content_margin_right = m + 1
	s.content_margin_top = m
	s.content_margin_bottom = m
	return s


func _flat(fundo: Color, borda: Color, mx: int, my: int) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = fundo
	s.border_color = borda
	s.set_border_width_all(1)
	s.content_margin_left = mx
	s.content_margin_right = mx
	s.content_margin_top = my
	s.content_margin_bottom = my
	return s
