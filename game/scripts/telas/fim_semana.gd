extends Control
## Tela 5b — Fim da semana: cota conferida; promovido (continua) ou demitido (fim da run).

var _carimbo: Label


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self, Color(0.10, 0.09, 0.08))
	var f := Jogo.fim
	var cc := UI.centro(self)
	var papel := UI.painel(UI.PAPEL, UI.TINTA)
	papel.custom_minimum_size = Vector2(320, 200)
	cc.add_child(papel)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	papel.add_child(v)
	v.add_child(UI.label(Txt.t("fim_semana", f.get("semana", 1)), 16, UI.TINTA, HORIZONTAL_ALIGNMENT_CENTER))
	v.add_child(UI.label(Txt.t("total_semana", [f.get("total", 0), f.get("cota", 0)]), 14, UI.TINTA, HORIZONTAL_ALIGNMENT_CENTER))
	var prom: bool = f.get("promovido", false)
	_carimbo = UI.label(Txt.t("promovido" if prom else "demitido"), 30, UI.VERDE.darkened(0.2) if prom else UI.VERMELHO, HORIZONTAL_ALIGNMENT_CENTER)
	v.add_child(_carimbo)
	v.add_child(UI.label(Txt.t("promovido_d" if prom else "demitido_d"), 12, UI.TINTA, HORIZONTAL_ALIGNMENT_CENTER))
	v.add_child(UI.label(Txt.t("para_economias", f.get("ganho", 0)), 14, UI.OURO.darkened(0.3), HORIZONTAL_ALIGNMENT_CENTER))
	var b := UI.botao(Txt.t("quadro"), func() -> void: Jogo.ir("arvore"), 14)
	v.add_child(b)
	b.grab_focus()
	_carimbo.pivot_offset = Vector2(150, 18)
	_carimbo.scale = Vector2(2.5, 2.5)
	_carimbo.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_interval(0.4)
	tw.tween_property(_carimbo, "modulate:a", 1.0, 0.05)
	tw.parallel().tween_property(_carimbo, "scale", Vector2.ONE, 0.08)
	tw.tween_callback(Som.tocar.bind("carimbo"))
	# r5: o Barão volta no fim da semana (promovido ou demitido)
	var res := "promovido" if prom else "demitido"
	var lista := Narrativa.episodio("fim_semana_%d_%s" % [int(f.get("semana", 1)), res],
		Narrativa.episodio("fim_semana_" + res, Narrativa.fim_semana(prom, 99)))
	var falas: Array = Narrativa.para_dialogo(lista, Jogo.pistas.size())
	if not falas.is_empty():
		var dl := Dialogo.cena(falas)
		add_child(dl)
		Jogo.log_lab("LAB fim_semana dialogo %d falas" % falas.size())


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("confirmar"):
		Jogo.ir("arvore")
