class_name UI
extends RefCounted
## Peças de interface. UI de verdade (D020): porte do protótipo aprovado em ui-proto/ (contrato A,
## laudo, árvore, HUD). Tema único em res://ui/theme.tres (gerado por res://ui/gerar_tema.gd);
## cores vêm dos tokens do tema (UI.cor). Sprites exportados do pixel.js em res://ui/sprites/.
## As constantes abaixo espelham os mesmos tokens para as telas antigas (título, cláusula, fim da semana).

const FUNDO := Color("#120a14")
const PAPEL := Color("#f0dcae")
const TINTA := Color("#3a2232")
const OURO := Color("#ffe27a")
const VERMELHO := Color("#c43a3c")
const VERDE := Color("#76b63e")
const CINZA := Color("#8f88ab")

static var _tema: Theme
static var _tex := {}


static func tema() -> Theme:
	if _tema == null:
		_tema = load("res://ui/theme.tres")
	return _tema


## Cor de um token do tema (ui-proto/base.css). Nenhuma cor solta nas telas novas.
static func cor(nome: String) -> Color:
	return tema().get_color(nome, "Tokens")


static func spr(nome: String) -> Texture2D:
	if not _tex.has(nome):
		var c := "res://ui/sprites/%s.png" % nome
		_tex[nome] = load(c) if ResourceLoader.exists(c) else null
		if _tex[nome] == null:
			push_error("SPRITE faltando: " + nome)
	return _tex[nome]


## Sprite a 1x (pixel), posicionado em coordenadas do palco 640x360.
static func img(nome: String, pos := Vector2.ZERO, pai: Node = null) -> TextureRect:
	var t := TextureRect.new()
	t.texture = spr(nome)
	t.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	t.stretch_mode = TextureRect.STRETCH_KEEP
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	t.position = pos
	if t.texture != null:
		t.size = t.texture.get_size()
	if pai != null:
		pai.add_child(t)
	return t


## Texto com uma variação do tema (Texto12, Display30, Claro10...).
static func txt(texto: String, variacao: String, pos := Vector2.ZERO, pai: Node = null) -> Label:
	var l := Label.new()
	l.text = texto
	l.theme_type_variation = variacao
	l.position = pos
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if (variacao.begins_with("Display") or variacao.begins_with("Claro30")) and _tem_acento(texto):
		_acentos_pixel(l)
	if pai != null:
		pai.add_child(l)
	return l


# r14: na Jersey 10 os acentos das MAIÚSCULAS (Ã Õ Á É Í Ó Ú Â Ê Ô) ficam soltos 2–4 px acima da letra.
# A letra vai sem acento e o acento é desenhado em pixel (na grade da fonte: 1 unidade = tamanho/10)
# a 1 unidade do topo da maiúscula. Vale para o texto atual do Label (o til do DRAGÃO).
const ACENTOS := {"Ã": ["A", "til"], "Õ": ["O", "til"], "Á": ["A", "agudo"], "É": ["E", "agudo"], "Í": ["I", "agudo"],
	"Ó": ["O", "agudo"], "Ú": ["U", "agudo"], "Â": ["A", "circ"], "Ê": ["E", "circ"], "Ô": ["O", "circ"]}


static func _tem_acento(t: String) -> bool:
	for k: String in ACENTOS.keys():
		if t.contains(k):
			return true
	return false


static func _acentos_pixel(l: Label) -> void:
	var original := l.text
	var sem := original
	for k: String in ACENTOS.keys():
		sem = sem.replace(k, str(ACENTOS[k][0]))
	l.text = sem
	var marca := Control.new()
	marca.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.add_child(marca)
	marca.draw.connect(func() -> void:
		var f := l.get_theme_font("font")
		var tam := l.get_theme_font_size("font_size")
		var cor := l.get_theme_color("font_color")
		if f == null or l.text != sem:
			return
		var u := maxi(1, int(round(tam / 10.0)))
		var largura := f.get_string_size(sem, HORIZONTAL_ALIGNMENT_LEFT, -1, tam).x
		var x0 := 0.0
		if l.horizontal_alignment == HORIZONTAL_ALIGNMENT_CENTER:
			x0 = floor((l.size.x - largura) / 2.0)
		elif l.horizontal_alignment == HORIZONTAL_ALIGNMENT_RIGHT:
			x0 = l.size.x - largura
		var topo: float = round(tam * 0.3)   # topo da maiúscula (medido na Jersey: 9 px em 30, 6 px em 20)
		for i in original.length():
			var ch := original[i]
			if not ACENTOS.has(ch):
				continue
			var antes := f.get_string_size(sem.substr(0, i), HORIZONTAL_ALIGNMENT_LEFT, -1, tam).x
			var w := f.get_string_size(sem[i], HORIZONTAL_ALIGNMENT_LEFT, -1, tam).x
			var tipo: String = ACENTOS[ch][1]
			var pts: Array = {"til": [[1, 0], [3, 0], [0, 1], [2, 1]], "agudo": [[2, 0], [1, 1]], "circ": [[1, 0], [0, 1], [2, 1]]}[tipo]
			var lw := 4 if tipo == "til" else 3
			var bx: float = round(x0 + antes + (w - lw * u) / 2.0)
			for pt: Array in pts:
				marca.draw_rect(Rect2(bx + int(pt[0]) * u, topo - (3 - int(pt[1])) * u, u, u), cor))


## Palco 640x360 centrado (o protótipo foi desenhado nessa grade; a escala é inteira no projeto).
static func palco(raiz: Control) -> Control:
	var p := Control.new()
	p.set_anchors_preset(Control.PRESET_CENTER)
	p.offset_left = -320
	p.offset_top = -180
	p.offset_right = 320
	p.offset_bottom = 180
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	raiz.add_child(p)
	return p


## Fundo das telas 2D: o local 3D (captura do greybox) escurecido em ameixa, como no protótipo.
static func fundo_local(raiz: Control, escuro := 0.66) -> void:
	var f := TextureRect.new()
	f.texture = load("res://ui/fundos/local_forja.png")
	f.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	f.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	f.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	f.mouse_filter = Control.MOUSE_FILTER_IGNORE
	raiz.add_child(f)
	var c := ColorRect.new()
	c.color = cor("contorno")
	c.color.a = escuro
	c.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	raiz.add_child(c)


## Painel de papel 9-slice (papel9*.png, cantos de 3 px) num retângulo do palco.
static func papel9(rect: Rect2, variante := "papel9", pai: Node = null) -> NinePatchRect:
	var n := NinePatchRect.new()
	n.texture = spr(variante)
	n.patch_margin_left = 3
	n.patch_margin_right = 3
	n.patch_margin_top = 3
	n.patch_margin_bottom = 3
	n.position = rect.position
	n.size = rect.size
	n.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if pai != null:
		pai.add_child(n)
	return n


## Descrição só no hover (DicaHover lê esta meta).
static func dica(c: Control, titulo: String, texto := "") -> void:
	c.set_meta("dica", [titulo, texto])
	if c.mouse_filter == Control.MOUSE_FILTER_IGNORE:
		c.mouse_filter = Control.MOUSE_FILTER_PASS


static func tela_base(raiz: Control, cor := FUNDO) -> void:
	raiz.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var bg := ColorRect.new()
	bg.color = cor
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	raiz.add_child(bg)


## r23c (regressão da fonte): texto que passa da caixa desce um degrau na grade (32→24→16→8) até caber.
## Não mexe em layout, tamanho de caixa nem posição; só no tamanho da letra. Roda a cada 0,25 s (textos que mudam).
static func caber_tudo(raiz: Node) -> void:
	for n: Node in raiz.find_children("*", "Label", true, false):
		var l := n as Label
		if not l.is_visible_in_tree() or l.text == "":
			continue
		var quebra := l.autowrap_mode != TextServer.AUTOWRAP_OFF
		var f := l.get_theme_font("font")
		if f == null:
			continue
		var tam := l.get_theme_font_size("font_size")
		var disp := _largura_livre(l)
		if disp <= 0.0:
			continue
		if quebra:
			disp = l.size.x   # texto que quebra linha: a palavra mais longa tem que caber na largura dele
		var t := tam
		while t > 8 and (_maior_palavra(f, l.text, t) if quebra else _largura_texto(f, l.text, t)) > disp + 1.0:
			t = 24 if t > 24 else (16 if t > 16 else 8)
		if t != tam:
			l.add_theme_font_size_override("font_size", t)
			if Jogo.lab.has("caber-log"):
				print("CABER %s %d->%d disp=%.0f '%s'" % [l.get_path(), tam, t, disp, l.text.left(20)])


static func _largura_texto(f: Font, txt: String, t: int) -> float:
	var w := 0.0
	for linha: String in txt.split(char(10)):
		w = maxf(w, f.get_string_size(linha, HORIZONTAL_ALIGNMENT_LEFT, -1, t).x)
	return w


static func _maior_palavra(f: Font, txt: String, t: int) -> float:
	var w := 0.0
	for pal: String in txt.replace(char(10), " ").split(" ", false):
		w = maxf(w, f.get_string_size(pal, HORIZONTAL_ALIGNMENT_LEFT, -1, t).x)
	return w


## r23c: encolhe já (antes de medir a caixa em volta), na grade, até caber na largura.
static func encolher(l: Label, largura: float) -> Label:
	var f := l.get_theme_font("font")
	var t := l.get_theme_font_size("font_size")
	while t > 8 and f != null and _largura_texto(f, l.text, t) > largura:
		t = 24 if t > 24 else (16 if t > 16 else 8)
	l.add_theme_font_size_override("font_size", t)
	return caber_em(l, largura)


## Marca a largura que um texto pode ocupar (quando a caixa visível não é o pai: o título da ficha até o brasão).
static func caber_em(l: Label, largura: float) -> Label:
	l.set_meta("caber", largura)
	return l


static func _largura_livre(l: Label) -> float:
	if l.has_meta("caber"):
		return float(l.get_meta("caber"))
	var p := l.get_parent()
	# o Label cresce até o tamanho do texto; a caixa que conta é a do pai (o papel, a ficha, o botão)
	if p is Control and (p as Control).size.x > 4.0:
		return (p as Control).size.x - maxf(l.position.x, 0.0)
	return l.get_viewport_rect().size.x - l.global_position.x


## r23b (D050): o tamanho pedido vai para a grade de 8 px da Press Start 2P.
static func tam_grade(tam: int) -> int:
	return 8 if tam <= 13 else (16 if tam <= 20 else (24 if tam <= 30 else 32))


static func label(txt: String, tam := 12, cor := Color.WHITE, alinhar := HORIZONTAL_ALIGNMENT_LEFT) -> Label:
	var l := Label.new()
	l.text = txt
	# r23b (D050): Press Start 2P na grade de 8 px (8, 16, 24 ou 32; nunca fracionário)
	var t := tam_grade(tam)
	if t >= 24:
		l.theme_type_variation = "Display30"
	l.add_theme_font_size_override("font_size", t)
	l.add_theme_color_override("font_color", cor)
	l.horizontal_alignment = alinhar
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


static func botao(txt: String, cb: Callable, tam := 12) -> Button:
	var b := Button.new()
	b.text = txt
	b.add_theme_font_size_override("font_size", 8 if tam < 12 else 16)   # r23b: Press Start 2P na grade de 8 px
	b.pressed.connect(func() -> void:
		Som.tocar("clique")
		cb.call())
	b.focus_mode = Control.FOCUS_ALL
	return b


static func caixa(cor: Color, borda := Color(0, 0, 0, 0), raio := 2) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = cor
	s.set_corner_radius_all(raio)
	if borda.a > 0.0:
		s.border_color = borda
		s.set_border_width_all(2)
	s.content_margin_left = 8
	s.content_margin_right = 8
	s.content_margin_top = 6
	s.content_margin_bottom = 6
	return s


static func painel(cor: Color, borda := Color(0, 0, 0, 0)) -> PanelContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", caixa(cor, borda))
	return p


static func centro(raiz: Control) -> CenterContainer:
	var c := CenterContainer.new()
	c.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	raiz.add_child(c)
	return c


static func mmss(seg: float) -> String:
	var s := maxi(int(ceil(seg)), 0)
	return "%d:%02d" % [s / 60, s % 60]


## r4: selo provisório da empresa do protagonista (o nome é a chave "empresa"; o dono ainda escolhe).
static func selo_empresa(pai: Control, centro: Vector2, raio: int) -> Control:
	var c := Control.new()
	c.position = centro - Vector2(raio, raio)
	c.size = Vector2(raio * 2, raio * 2)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.draw.connect(func() -> void:
		var m := Vector2(raio, raio)
		c.draw_circle(m, raio, cor("contorno"))
		c.draw_circle(m, raio - 1, cor("cera_2"))
		c.draw_arc(m, raio - 3, 0, TAU, 20, cor("cera_3"), 1.0)
		c.draw_circle(m - Vector2(1, 1), 1.5, cor("cera_1")))
	pai.add_child(c)
	var l := txt(Txt.t("empresa_sigla"), "Display14", Vector2.ZERO, c)
	l.add_theme_color_override("font_color", cor("creme"))
	l.size = c.size
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.position.y = -1
	return c


## r6 (D027): carimbo com o logo da empresa (círculo "PB") e linhas de texto; moldura dupla e falhas de tinta.
## Depois de pôr na árvore, chame UI.ajustar_carimbo(box) para calcular o tamanho.
static func carimbo(linhas: Array, variacao: String, tinta: Color, seed_falhas := 4) -> Control:
	var box := Control.new()
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 6)
	h.position = Vector2(9, 4)
	h.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_child(h)
	var logo := Control.new()
	logo.custom_minimum_size = Vector2(22, 22)
	logo.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	logo.draw.connect(func() -> void:
		logo.draw_arc(Vector2(11, 11), 10, 0, TAU, 24, tinta, 2.0)
		logo.draw_arc(Vector2(11, 11), 7, 0, TAU, 20, tinta, 1.0))
	var ll := txt(Txt.t("empresa_sigla"), "Display14", Vector2(0, 0), logo)
	ll.add_theme_color_override("font_color", tinta)
	ll.size = Vector2(22, 22)
	ll.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ll.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	h.add_child(logo)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", -6 if variacao != "Display40" else 0)
	h.add_child(v)
	for l: String in linhas:
		var lb := txt(l, variacao, Vector2.ZERO, v)
		lb.add_theme_color_override("font_color", tinta)
		lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.draw.connect(func() -> void:
		var s := box.size
		box.draw_rect(Rect2(Vector2.ZERO, s), tinta, false, 3.0)
		box.draw_rect(Rect2(Vector2(5, 5), s - Vector2(10, 10)), tinta, false, 1.0)
		var rng := RandomNumberGenerator.new()
		rng.seed = seed_falhas
		var furo := cor("papel")
		for k in int(s.x * s.y / 40.0):
			var x := rng.randi_range(0, int(s.x) - 2)
			var y := rng.randi_range(0, int(s.y) - 2)
			var tam := 2 if rng.randf() < 0.4 else 1
			box.draw_rect(Rect2(x, y, tam, tam), furo))
	return box


static func ajustar_carimbo(box: Control) -> void:
	var h := box.get_child(0) as Control
	h.reset_size()
	box.size = h.get_combined_minimum_size() + Vector2(18, 10)
	h.size.x = box.size.x - 18
	box.pivot_offset = (box.size / 2).round()
