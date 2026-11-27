extends Control
## Tela 5b — Fim da semana: cota conferida; promovido (continua) ou demitido (fim da run).

const Mesa := preload("res://scripts/telas/mesa_ui.gd")
var _carimbo: Label


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self, UI.cor("fundo"))
	var f := Jogo.fim
	var palco := UI.palco(self)
	Mesa.cabecalho(palco, Txt.t("fim_semana", f.get("semana", 1)), Txt.t("empresa"))
	var prom: bool = f.get("promovido", false)
	var folha := Mesa.folha(palco, Rect2(58, 54, 524, 239))
	UI.img("brasao", Vector2(13, 11), folha)
	Mesa.texto(folha, Txt.t("total_semana", [f.get("total", 0), f.get("cota", 0)]), Rect2(61, 15, 447, 30), 8, UI.cor("tinta"))
	Mesa.bloco(folha, Rect2(14, 55, 496, 1), UI.cor("tinta"))
	_carimbo = Mesa.texto(folha, Txt.t("promovido" if prom else "demitido"), Rect2(15, 66, 490, 43), 24, UI.cor("cera_2"))
	Mesa.texto(folha, Txt.t("promovido_d" if prom else "demitido_d"), Rect2(16, 113, 484, 50), 8, UI.cor("tinta"), true)
	Mesa.texto(folha, Txt.t("para_economias", f.get("ganho", 0)), Rect2(16, 170, 485, 39), 16, UI.cor("tinta"))
	var b := Mesa.botao(palco, Txt.t("voltar"), Rect2(370, 306, 212, 32), Jogo.ir.bind("escritorio"), true)
	var rh := Mesa.botao(palco, Txt.t("nav_carreira"), Rect2(58, 306, 200, 32), Jogo.ir.bind("arvore"))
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
		b.disabled = true
		rh.disabled = true
		dl.terminou.connect(func() -> void:
			b.disabled = false
			rh.disabled = false
			b.grab_focus())
		add_child(dl)
		Jogo.log_lab("LAB fim_semana dialogo %d falas" % falas.size())
