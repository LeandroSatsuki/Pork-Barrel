extends Control
## Plano de carreira e arquivo de investigação. Cada trilha mantém seus pré-requisitos.
const Mesa := preload("res://scripts/telas/mesa_ui.gd")
const RAMOS := [
	["labia", ["lupa", "culpar_gato", "relogio_bolso", "letra_dourada", "carimbo_ouro", "contrato_duplo"]],
	["rh", ["comissao_11", "comissao_12"]],
	["contatos", ["cafe", "rato", "juninho", "corvo", "primo", "lareira"]]
]
var palco: Control
var pagina: Control
var ramo := 0
var indice := 0
var arquivo := false
var arquivo_direto := false


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self, UI.cor("fundo"))
	palco = UI.palco(self)
	_montar()
	if Jogo.lab.has("comprar"):
		var pedido := str(Jogo.lab["comprar"])
		for r in RAMOS.size():
			var nos: Array = RAMOS[r][1]
			if nos.has(pedido):
				_selecionar(r, nos.find(pedido))
				_comprar()
				break


func _nome(id: String) -> String:
	return Txt.t("n_"+("juninho_aj" if id == "juninho" else id))


func _selecionar(r: int, i: int) -> void:
	ramo = r
	indice = i
	_montar()


func _montar() -> void:
	if is_instance_valid(pagina):
		pagina.hide()
		pagina.queue_free()
	pagina = Control.new()
	pagina.size = Vector2(640, 360)
	palco.add_child(pagina)
	Mesa.cabecalho(pagina, Txt.t("nav_anotacoes" if arquivo else "plano_t"), Txt.t("banco_t") + "  "+Txt.t("horas_n", Jogo.horas))
	if arquivo:
		_montar_arquivo()
	else:
		_montar_plano()
	var arquivo_b := Mesa.botao(pagina, Txt.t("plano_t" if arquivo else "nav_anotacoes"), Rect2(14, 313, 196, 28), _trocar)
	Mesa.botao(pagina, Txt.t("voltar"), Rect2(449, 313, 177, 28), Jogo.ir.bind("escritorio")).name = "Voltar"
	if arquivo_direto:
		arquivo_b.hide()
		(pagina.get_node("Voltar") as Button).grab_focus()
	elif arquivo:
		arquivo_b.grab_focus()


func _montar_plano() -> void:
	var folha := Mesa.folha(pagina, Rect2(14, 47, 378, 248))
	for r in RAMOS.size():
		var nos: Array = RAMOS[r][1]
		var y := 10 + r * 75
		Mesa.texto(folha, Txt.t("r_%s_up" % RAMOS[r][0]), Rect2(12, y, 354, 19), 8, UI.cor("tinta"))
		Mesa.bloco(folha, Rect2(29, y + 39, 58 * (nos.size()-1), 2), UI.cor("cera_2"))
		for i in nos.size():
			var no_id: String = nos[i]
			var marca := "+" if Jogo.tem(no_id) else str(i + 1)
			var b := Mesa.botao(folha, marca, Rect2(11 + i * 58, y + 24, 39, 31), _selecionar.bind(r, i), r == ramo and i == indice)
			b.tooltip_text = _nome(no_id)
			b.alignment = HORIZONTAL_ALIGNMENT_CENTER
			b.name = no_id
			if r == ramo and i == indice:
				b.grab_focus()
	var dados: Array = RAMOS[ramo][1]
	var id: String = dados[indice]
	var custo := Feel.i(Jogo.NOS[id][1])
	var tem := Jogo.tem(id)
	var requer := indice > 0 and not Jogo.tem(dados[indice - 1])
	var lateral := Mesa.bloco(pagina, Rect2(402, 47, 224, 248), UI.cor("azul"))
	Mesa.texto(lateral, _nome(id), Rect2(11, 8, 201, 39), 16, UI.cor("creme"), true)
	Mesa.texto(lateral, Txt.t("n_"+("juninho_aj" if id == "juninho" else id) + "_d"), Rect2(11, 56, 200, 84), 8, UI.cor("papel"), true)
	var estado := Txt.t("comprado") if tem else Txt.t("horas_n", custo)
	if requer:
		estado = Txt.t("nav_requer") + " "+_nome(dados[indice - 1])
	Mesa.fotografia(lateral, Dialogo.retrato("rosana"), Rect2(11, 150, 50, 50))
	Mesa.texto(lateral, Txt.t("n_rosana"), Rect2(68, 150, 149, 17), 8, UI.cor("creme"))
	Mesa.texto(lateral, estado, Rect2(68, 169, 149, 31), 8, UI.cor("papel"), true)
	var comprar := Mesa.botao(lateral, Txt.t("nav_cursar"), Rect2(10, 207, 204, 30), _comprar, true)
	comprar.disabled = tem or requer or Jogo.horas < custo
	comprar.name = "Comprar"


func _comprar() -> void:
	var ids: Array = RAMOS[ramo][1]
	var id: String = ids[indice]
	if indice > 0 and not Jogo.tem(ids[indice - 1]):
		return
	if Jogo.comprar(id):
		Som.tocar("carimbo")
		_montar()


func _montar_arquivo() -> void:
	var papel := Mesa.folha(pagina, Rect2(14, 47, 612, 248))
	Mesa.texto(papel, Txt.t("nav_arquivo"), Rect2(12, 8, 588, 23), 16, UI.cor("tinta"))
	var scroll := ScrollContainer.new()
	scroll.position = Vector2(13, 45)
	scroll.size = Vector2(586, 183)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	papel.add_child(scroll)
	var lista := VBoxContainer.new()
	lista.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lista.add_theme_constant_override("separation", 7)
	scroll.add_child(lista)
	var objetos: Dictionary = Narrativa.d().get("artefatos_dono", {})
	var imagens: Dictionary = {}
	for id: String in Jogo.fotos:
		if objetos.has(id):
			var item: Dictionary = objetos[id]
			var dono := str(item["dono"])
			if not imagens.has(dono):
				var linha := HBoxContainer.new()
				linha.add_theme_constant_override("separation", 12)
				lista.add_child(linha)
				var foto := TextureRect.new()
				foto.texture = Dialogo.retrato(dono)
				foto.custom_minimum_size = Vector2(58, 58)
				foto.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
				foto.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
				foto.mouse_filter = Control.MOUSE_FILTER_IGNORE
				linha.add_child(foto)
				var ficha := VBoxContainer.new()
				ficha.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				linha.add_child(ficha)
				ficha.add_child(UI.label(Txt.t("n_"+dono), 8, UI.cor("cera_2")))
				imagens[dono] = ficha
			(imagens[dono] as VBoxContainer).add_child(UI.label(Narrativa.t(item.get("nome", id)), 8, UI.cor("tinta")))
	if bool(Feel.FEEL.get("pistas_na_fase", false)):
		for id: String in Jogo.pistas:
			var pista := Narrativa.pista(id)
			var l := UI.label("%s  /  %s" % [Narrativa.t(pista.get("nome", id)), Narrativa.t(pista.get("quadro", ""))], 8, UI.cor("tinta"))
			l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			lista.add_child(l)
	if lista.get_child_count() == 0:
		lista.add_child(UI.label(Txt.t("nav_arquivo_vazio"), 8, UI.cor("tinta")))


func _trocar() -> void:
	arquivo = not arquivo
	_montar()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		if arquivo and not arquivo_direto:
			_trocar()
		else:
			Jogo.ir("escritorio")
