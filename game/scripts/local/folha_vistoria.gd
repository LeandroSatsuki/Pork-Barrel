extends Control
## Canhoto da repartição. O papel acompanha a altura do formulário.

const TITULO := preload("res://ui/fontes/BarlowCondensed-Bold.ttf")
const MAQUINA := preload("res://ui/fontes/CourierPrime-Regular.ttf")
const LETRA := preload("res://ui/fontes/PatrickHand-Regular.ttf")
const LAPIS := Color("#2d3740")
const TINTA := Color("#32241e")
const VINHO := Color("#891e27")
const REGUA := Color("#b6a483")

## Lápis de cor sobre o papel. Cada linha mantém o mesmo gesto quando o valor muda.
class Hachura extends ColorRect:
	var linha := 0

	func _draw() -> void:
		var largura := size.x
		if largura < 0.01:
			return
		for x in range(0, ceili(largura), 2):
			var pressao := sin(x * 2.2 + linha * 1.7)
			var inicio := Vector2(x, 5.0 + 0.5 * pressao)
			var fim := Vector2(minf(x + 2.8, largura), 0.8 + 0.6 * sin(x + linha))
			draw_line(inicio, fim, Color(0.48, 0.13, 0.17, 0.86 + 0.12 * pressao), 1.35, true)
		draw_line(Vector2(0, 3.4), Vector2(largura, 2.7), Color("#9337409a"), 0.9, true)

## Quadrinho de conferência, pauta e base da barra de lápis.
static func desenhar_linha(pai: Control, barra: ColorRect) -> void:
	pai.draw_polyline(PackedVector2Array([Vector2(0.8, 5.5), Vector2(6.3, 5),
		Vector2(6.1, 11.1), Vector2(0.6, 11.5), Vector2(0.8, 5.5)]), Color("#776d60"), 0.65, true)
	if is_equal_approx(barra.size.x, barra.get_parent_control().size.x):
		pai.draw_polyline(PackedVector2Array([Vector2(0, 8.4), Vector2(2.5, 10.8),
			Vector2(8.1, 3.7)]), VINHO, 1.4, true)
	pai.draw_line(Vector2(62, 11.3), Vector2(117, 10.8), Color("#817564"), 0.65, true)
	pai.draw_line(Vector2(0, 15.4), Vector2(157, 15.1), Color("#75899b38"), 0.55, true)

## Etiqueta de vencimento, com um filete de tinta de cada lado da legenda.
static func desenhar_prazo(pai: Control) -> void:
	var w := pai.size.x
	var h := pai.size.y
	var borda := PackedVector2Array([Vector2(1, 0), Vector2(w - 1, 0),
		Vector2(w, h - 6), Vector2(w - 6, h - 1), Vector2(6, h), Vector2(0, h - 5)])
	pai.draw_colored_polygon(Transform2D(0, Vector2(1, 2)) * borda, Color("#251a17b8"))
	pai.draw_colored_polygon(borda, Color("#f2e4c8"))
	pai.draw_line(Vector2(8, 8), Vector2(28, 8), REGUA, 0.7, true)
	pai.draw_line(Vector2(w - 28, 8), Vector2(w - 8, 8), REGUA, 0.7, true)

func _draw() -> void:
	var w := size.x
	var h := size.y
	# Inclina apenas o papel para manter os glifos das anotações alinhados à tela.
	draw_set_transform(Vector2.ZERO, deg_to_rad(-0.8))
	var borda := PackedVector2Array([Vector2(0, 2), Vector2(w - 8, 0), Vector2(w, 8),
		Vector2(w - 1, h - 2), Vector2(w * 0.72, h), Vector2(w * 0.28, h - 1), Vector2(1, h)])
	var sombra := Transform2D(0, Vector2(1.5, 2.5)) * borda
	draw_colored_polygon(sombra, Color("#21160dd0"))
	draw_polygon(borda, PackedColorArray([Color("#f8eed7"), Color("#f2e4c3"), Color("#e5cfa5"),
		Color("#e4cfa8"), Color("#eddbb9"), Color("#ecdcbe"), Color("#f3e5c9")]))
	draw_colored_polygon(PackedVector2Array([Vector2(w - 8, 0), Vector2(w, 8), Vector2(w - 8, 7)]), Color("#c6ac80"))
	draw_line(Vector2(5, 5), Vector2(5, h - 4), Color("#bb777063"), 0.6, true)
	# Pedaço de fita dobrado no topo da folha e sublinhado à mão.
	draw_colored_polygon(PackedVector2Array([Vector2(27, -2), Vector2(56, -3),
		Vector2(55, 3), Vector2(28, 4)]), Color("#c8ab75d0"))
	draw_line(Vector2(30, 0), Vector2(53, -1), Color("#f5e5bd80"), 0.65, true)
	draw_polyline(PackedVector2Array([Vector2(32, 26.3), Vector2(59, 25),
		Vector2(81, 25.4), Vector2(106, 24)]), VINHO, 1.0, true)
	draw_line(Vector2(37, 27.5), Vector2(73, 26), Color("#91373d78"), 0.7, true)

static func texto(pai: Control, caixa: Rect2, fonte: Font, corpo: int, cor := TINTA) -> Label:
	var l := Label.new()
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	l.add_theme_font_override("font", fonte)
	l.add_theme_font_size_override("font_size", corpo)
	l.add_theme_color_override("font_color", cor)
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.clip_text = true
	l.position = caixa.position
	l.size = caixa.size
	pai.add_child(l)
	return l
