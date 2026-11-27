extends Control
## Ofertas do líder de equipe e prestações de horas por contrato.
const Mesa := preload("res://scripts/telas/mesa_ui.gd")
var palco: Control
var pagina: Control
var relatorio := false
var relato: Array


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self, UI.cor("fundo"))
	palco = UI.palco(self)
	relato = Jogo.coach_relato.duplicate()
	if Jogo.lab.has("coach-pegar"):
		for id: String in str(Jogo.lab["coach-pegar"]).split(","):
			Jogo.pegar_meta(id)
	_montar()


func _montar(foco := "") -> void:
	if is_instance_valid(pagina):
		pagina.hide()
		pagina.queue_free()
	pagina = Control.new()
	pagina.size = Vector2(640, 360)
	palco.add_child(pagina)
	Mesa.cabecalho(pagina, Txt.t("coach_t"), Txt.t("banco_t") + "  "+Txt.t("horas_n", Jogo.horas))
	var papel := Mesa.folha(pagina, Rect2(14, 46, 612, 239))
	if relatorio:
		Mesa.texto(papel, Txt.t("nav_relato"), Rect2(10, 7, 592, 26), 16, UI.cor("tinta"))
		var scroll := ScrollContainer.new()
		scroll.position = Vector2(12, 42)
		scroll.size = Vector2(588, 184)
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		papel.add_child(scroll)
		var l := UI.label("\n\n".join(relato), 8, UI.cor("tinta"))
		l.custom_minimum_size = Vector2(559, 0)
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		scroll.add_child(l)
	else:
		Mesa.texto(papel, Txt.t("coach_ativas", Jogo.metas_ativas.size()), Rect2(12, 5, 399, 24), 16, UI.cor("tinta"))
		Mesa.texto(papel, Txt.t("coach_regra"), Rect2(12, 32, 584, 27), 8, UI.cor("tinta_fraca"), true)
		var lista := Jogo.metas_oferta()
		for i in lista.size():
			var id: String = lista[i]
			var y := 62 + i * 34
			Mesa.bloco(papel, Rect2(12, y, 588, 1), UI.cor("papel_3"))
			Mesa.texto(papel, Txt.t("meta_"+id), Rect2(12, y + 2, 246, 28), 8, UI.cor("tinta"), true)
			Mesa.texto(papel, Txt.t("coach_linha", [int(Jogo.metas_prog.get(id, 0)), Jogo.meta_alvo(id), Jogo.meta_taxa(id)]), Rect2(263, y + 2, 183, 28), 8, UI.cor("tinta_fraca"), true)
			var ativa := Jogo.metas_ativas.has(id)
			var cheio := Jogo.metas_ativas.size() >= 3
			var acao := ("coach_troca_usada" if Jogo.troca_usada else "coach_largar") if ativa else ("coach_cheio" if cheio else "coach_pegar")
			var b := Mesa.botao(papel, Txt.t(acao), Rect2(454, y + 3, 144, 26), _alternar.bind(id), ativa)
			b.name = "M_"+id
			b.disabled = Jogo.troca_usada if ativa else cheio
			if (foco == id or (foco == "" and i == 0)) and not b.disabled:
				b.grab_focus()
	Mesa.botao(pagina, Txt.t("voltar"), Rect2(449, 311, 177, 30), Jogo.ir.bind("escritorio")).name = "Voltar"
	Mesa.fotografia(pagina, Dialogo.retrato("coach"), Rect2(14, 293, 54, 54))
	var bt := Mesa.botao(pagina, Txt.t("coach_placa") if relatorio else Txt.t("nav_relato"), Rect2(79, 307, 164, 30), _trocar)
	bt.visible = not relato.is_empty()
	if relato.is_empty():
		Mesa.texto(pagina, Txt.t("coach_ola"), Rect2(79, 291, 353, 56), 8, UI.cor("papel"), true)
	if relatorio:
		bt.grab_focus()
	if get_viewport().gui_get_focus_owner() == null:
		(pagina.get_node("Voltar") as Button).grab_focus()


func _trocar() -> void:
	relatorio = not relatorio
	if relatorio:
		Jogo.coach_relato.clear()
	_montar()


func _alternar(id: String) -> void:
	var mudou := Jogo.largar_meta(id) if Jogo.metas_ativas.has(id) else Jogo.pegar_meta(id)
	if mudou:
		_montar(id)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		if relatorio:
			_trocar()
		else:
			Jogo.ir("escritorio")
