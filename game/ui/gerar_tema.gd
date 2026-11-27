extends SceneTree
## Reconstrói o tema institucional da seguradora. Os aliases mantêm compatibilidade
## com os consumidores do HUD, laudo e telas de progresso.
const TOKENS := {
	"fundo": "#101922", "azul": "#183244", "contorno": "#101519", "tinta": "#182630",
	"tinta_fraca": "#4f5754", "creme": "#f5ead0", "papel": "#e9dcc0",
	"papel_2": "#d8c8a9", "papel_3": "#ac9a78", "cera_1": "#ed8063",
	"cera_2": "#9c3429", "cera_3": "#692620", "frio_1": "#abc1c6",
	"frio_2": "#587787", "frio_3": "#293f4b", "ouro_1": "#eac58a",
	"ouro_2": "#c3a069", "ouro_3": "#865a2d", "ameixa_esc": "#182735",
	"ameixa": "#344855", "ferro_1": "#b6c0bb", "ferro_2": "#839396",
	"ferro_3": "#44555a", "madeira_1": "#c2956e", "madeira_2": "#956a4c",
	"madeira_3": "#674532", "gosma_1": "#a6bb92", "gosma_2": "#42614a",
	"barbante_morto": "#968d80", "barbante_portao": "#6e706d"
}
var tema := Theme.new()

func _initialize() -> void:
	for token: String in TOKENS:
		tema.set_color(token, "Tokens", Color(TOKENS[token]))
	tema.default_font = load("res://ui/fontes/PressStart2P-Regular.ttf")
	tema.default_font_size = 8
	tema.set_color("font_color", "Label", _cor("tinta"))
	for n: String in ["Texto10","Texto12","Display10","Display14"]:
		_letra(n, 8, "tinta")
	for n: String in ["Texto10Fraco","Texto12Fraco"]:
		_letra(n, 8, "tinta_fraca")
	for n: String in ["Display16","Display20","Display24"]:
		_letra(n, 16, "tinta")
	_letra("Display16Fraco", 16, "tinta_fraca")
	_letra("Display20Cera", 16, "cera_2")
	_letra("Display20Ouro", 16, "ouro_3")
	_letra("Display30", 24, "tinta")
	_letra("Display30Cera", 24, "cera_2")
	_letra("Display40", 32, "tinta")
	for dados: Array in [["Claro10",8,"papel"],["Claro12",8,"papel"],["Claro30",24,"papel"],
			["Claro16Ouro",16,"ouro_1"],["Claro20Ouro",16,"ouro_1"]]:
		_letra(dados[0], dados[1], dados[2])
		tema.set_color("font_shadow_color", dados[0], _cor("contorno"))
		tema.set_constant("shadow_offset_x", dados[0], 1)
		tema.set_constant("shadow_offset_y", dados[0], 1)
	for dados: Array in [["Voa20Cera","cera_1"],["Voa20Ouro","ouro_1"],["Voa16Claro","creme"]]:
		_letra(dados[0],16,dados[1])
		tema.set_color("font_outline_color", dados[0], _cor("contorno"))
		tema.set_constant("outline_size", dados[0], 2)
	tema.set_font("normal_font", "RichTextLabel", tema.default_font)
	tema.set_font_size("normal_font_size", "RichTextLabel", 8)
	tema.set_color("default_color", "RichTextLabel", _cor("tinta"))
	for dados: Array in [["Papel","papel",4],["Dica","creme",6],["Dia","papel_2",3],
			["DiaAtual","ouro_1",3],["DiaFeito","gosma_1",3],["Qtd","contorno",2],["Preco","papel",2]]:
		tema.set_type_variation(dados[0], "PanelContainer")
		tema.set_stylebox("panel", dados[0], _caixa(dados[1],"contorno",dados[2],2))
	tema.set_stylebox("panel", "TooltipPanel", _caixa("creme","contorno",6,4))
	tema.set_color("font_color", "TooltipLabel", _cor("tinta"))
	_botao("Button","papel","azul","tinta","creme")
	_botao("Navegacao","azul","cera_2","creme","creme")
	_botao("Principal","papel","creme","tinta","tinta")
	var trilho := _caixa("papel_3","tinta",0,2)
	tema.set_stylebox("slider","HSlider",trilho)
	tema.set_stylebox("grabber_area","HSlider",_caixa("azul","azul",0,2))
	tema.set_stylebox("grabber_area_highlight","HSlider",_caixa("cera_2","cera_2",0,2))
	var manopla := GradientTexture2D.new()
	manopla.width = 8
	manopla.height = 14
	manopla.gradient = Gradient.new()
	manopla.gradient.colors = PackedColorArray([_cor("contorno"),_cor("contorno")])
	tema.set_icon("grabber","HSlider",manopla)
	tema.set_icon("grabber_highlight","HSlider",manopla)
	quit(ResourceSaver.save(tema,"res://ui/theme.tres"))

func _cor(token: String) -> Color:
	return Color(TOKENS[token])

func _letra(nome: String, tamanho: int, tinta: String) -> void:
	tema.set_type_variation(nome, "Label")
	tema.set_color("font_color", nome, _cor(tinta))
	tema.set_font_size("font_size", nome, tamanho)

func _botao(tipo: String, papel: String, selecionado: String, texto: String, texto_selecao: String) -> void:
	if tipo != "Button":
		tema.set_type_variation(tipo, "Button")
	tema.set_font_size("font_size",tipo,8)
	tema.set_stylebox("normal",tipo,_caixa(papel, "frio_2" if tipo == "Navegacao" else "tinta",8,3))
	tema.set_stylebox("disabled",tipo,_caixa("papel_2","papel_3",8,3))
	tema.set_stylebox("hover",tipo,_caixa(selecionado,"tinta",8,3))
	tema.set_stylebox("pressed",tipo,_caixa(selecionado,"cera_1",8,3))
	var foco := _caixa("ouro_1","ouro_2",8,3)
	foco.draw_center = false
	foco.border_width_left = 4
	foco.border_width_bottom = 2
	tema.set_stylebox("focus",tipo,foco)
	for chave: String in ["font_color","font_focus_color"]:
		tema.set_color(chave,tipo,_cor(texto))
	for chave: String in ["font_pressed_color","font_hover_color","font_hover_pressed_color"]:
		tema.set_color(chave,tipo,_cor(texto_selecao))
	tema.set_color("font_disabled_color",tipo,_cor("tinta_fraca"))

func _caixa(fundo: String, borda: String, x: int, y: int) -> StyleBoxFlat:
	var estilo := StyleBoxFlat.new()
	estilo.bg_color = _cor(fundo)
	estilo.border_color = _cor(borda)
	estilo.set_border_width_all(1)
	estilo.content_margin_left = x
	estilo.content_margin_right = x
	estilo.content_margin_top = y
	estilo.content_margin_bottom = y
	return estilo
