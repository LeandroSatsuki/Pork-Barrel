extends Control
## Ferramentas da venda da Edna e preparação da maleta do perito.
const Mesa := preload("res://scripts/telas/mesa_ui.gd")
var palco: Control
var pagina: Control
var selecionado: String = ""
var fala := ""


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self, UI.cor("fundo"))
	palco = UI.palco(self)
	fala = Txt.t("edna_" + str([1, 4][Jogo.semana % 2]))
	if Jogo.lab.has("loja-comprar"):
		for f: String in str(Jogo.lab["loja-comprar"]).split(","):
			if Jogo.comprar_ferr(f):
				fala = Txt.t("edna_2")
	_mostrar(Jogo.FERR[0])


func _mostrar(f: String) -> void:
	if is_instance_valid(pagina):
		pagina.hide()
		pagina.queue_free()
	selecionado = f
	pagina = Control.new()
	pagina.size = Vector2(640, 360)
	palco.add_child(pagina)
	Mesa.cabecalho(pagina, Txt.t("armario_t"), Txt.t("armario_coroas", Jogo.economias))
	var lista := Mesa.bloco(pagina, Rect2(14, 45, 191, 240), UI.cor("azul"))
	Mesa.texto(lista, Txt.t("nav_equipamento"), Rect2(9, 4, 171, 22), 8, UI.cor("papel"))
	for i in Jogo.FERR.size():
		var id: String = Jogo.FERR[i]
		var b := Mesa.botao(lista, Txt.t("f_"+id), Rect2(7, 32 + i * 36, 177, 30), _mostrar.bind(id), id == f)
		b.name = "L_" + id
		if id == f:
			b.grab_focus()
	var papel := Mesa.folha(pagina, Rect2(215, 45, 411, 240))
	var nv := Jogo.nivel(f)
	Mesa.texto(papel, Txt.t("f_"+f), Rect2(12, 8, 270, 31), 16, UI.cor("tinta"))
	Mesa.texto(papel, Txt.t("armario_sem") if nv < 0 else Txt.t("armario_nivel", nv), Rect2(279, 12, 121, 21), 8, UI.cor("tinta_fraca"))
	Mesa.bloco(papel, Rect2(12, 44, 387, 1), UI.cor("tinta"))
	Mesa.texto(papel, Txt.t("f_%s_%s" % [f, "s" if nv < 0 else str(nv)]), Rect2(12, 48, 385, 39), 8, UI.cor("tinta"), true)
	var preco := Jogo.preco_ferr(f)
	if preco >= 0:
		Mesa.texto(papel, Txt.t("nav_proximo") + "  "+Txt.t("f_%s_%d" % [f, nv + 1]), Rect2(12, 91, 385, 48), 8, UI.cor("tinta"), true)
	var compra := Mesa.botao(papel, Txt.t("armario_max") if preco < 0 else Txt.t("armario_comprar" if nv < 0 else "armario_melhorar", preco), Rect2(10, 145, 188, 28), _comprar, true)
	compra.name = "Comprar"
	compra.disabled = preco < 0 or Jogo.economias < preco
	if Jogo.OPCIONAIS.has(f):
		var leva := Jogo.maleta.has(f)
		var cheia := not leva and Jogo.maleta.size() >= Jogo.MALETA_VAGAS
		var acao := "nav_retirar" if leva else ("armario_cheia" if cheia else "nav_equipar")
		var equipar := Mesa.botao(papel, Txt.t(acao), Rect2(205, 145, 195, 28), _equipar)
		equipar.name = "Maleta"
		equipar.disabled = nv < 0 or cheia
	else:
		Mesa.texto(papel, Txt.t("armario_sempre"), Rect2(207, 145, 195, 28), 8, UI.cor("tinta_fraca"))
	var nomes: Array = Jogo.maleta.map(func(x: String) -> String: return Txt.t("f_"+x))
	Mesa.texto(papel, Txt.t("maleta_t", [Jogo.MALETA_VAGAS, ", ".join(nomes) if not nomes.is_empty() else Txt.t("maleta_vazia")]), Rect2(12, 185, 388, 43), 8, UI.cor("tinta"), true)
	Mesa.texto(pagina, fala, Rect2(17, 291, 427, 54), 8, UI.cor("papel"), true).name = "FalaEdna"
	Mesa.botao(pagina, Txt.t("voltar"), Rect2(449, 311, 177, 30), Jogo.ir.bind("escritorio")).name = "Voltar"


func _comprar() -> void:
	if Jogo.comprar_ferr(selecionado):
		fala = Txt.t("edna_"+str([2, 3][Jogo.ferr.size()%2]))
		_mostrar(selecionado)


func _equipar() -> void:
	if Jogo.alternar_maleta(selecionado):
		_mostrar(selecionado)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		Jogo.ir("escritorio")
