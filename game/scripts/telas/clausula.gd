extends Control
## Tela 5 — Cláusula: escolher 1 de 3 cartas sorteadas de 6 (GDD §6). Vale até o fim da semana.

var opcoes: Array = []


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self, Color(0.12, 0.10, 0.14))
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([Jogo.run_seed, Jogo.semana, Jogo.dia, "clausula"])
	var livres: Array = Jogo.CLAUSULAS.filter(func(x: String) -> bool: return not Jogo.clausulas.has(x))
	var n_cartas := Feel.i("lareira_clausulas") if Jogo.tem("lareira") else 3   # r12: Escritório com Lareira
	if livres.size() < n_cartas:
		livres = Jogo.CLAUSULAS.duplicate()
	while opcoes.size() < n_cartas:
		var k: String = livres[rng.randi_range(0, livres.size() - 1)]
		if not opcoes.has(k):
			opcoes.append(k)
	var r := Jogo.resultado
	var topo := UI.label(Txt.t("escolha_clausula"), 16, UI.PAPEL, HORIZONTAL_ALIGNMENT_CENTER)
	topo.set_anchors_preset(Control.PRESET_TOP_WIDE)
	topo.offset_top = 20
	add_child(topo)
	if not r.is_empty():
		var sub := UI.label("%s +%d" % [Txt.t("comissao", [Jogo.comissao_pct()]), r["comissao"]], 12, UI.OURO, HORIZONTAL_ALIGNMENT_CENTER)
		sub.set_anchors_preset(Control.PRESET_TOP_WIDE)
		sub.offset_top = 44
		add_child(sub)
	var cc := UI.centro(self)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 12)
	cc.add_child(h)
	for k in opcoes.size():
		var id: String = opcoes[k]
		var carta := Button.new()
		carta.custom_minimum_size = Vector2(150 if opcoes.size() <= 3 else 138, 170)
		carta.add_theme_stylebox_override("normal", UI.caixa(UI.PAPEL, UI.TINTA, 4))
		carta.add_theme_stylebox_override("hover", UI.caixa(UI.PAPEL.lightened(0.15), UI.OURO, 4))
		carta.add_theme_stylebox_override("focus", UI.caixa(UI.PAPEL.lightened(0.15), UI.OURO, 4))
		carta.add_theme_stylebox_override("pressed", UI.caixa(UI.OURO, UI.TINTA, 4))
		carta.pressed.connect(_escolher.bind(k))
		var v := VBoxContainer.new()
		v.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		v.offset_left = 8
		v.offset_right = -8
		v.offset_top = 10
		v.mouse_filter = Control.MOUSE_FILTER_IGNORE
		carta.add_child(v)
		v.add_child(UI.label("%d" % (k + 1), 10, UI.TINTA.lightened(0.4), HORIZONTAL_ALIGNMENT_CENTER))
		var n := UI.label(Txt.t("c_" + id), 15, UI.TINTA, HORIZONTAL_ALIGNMENT_CENTER)
		n.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		v.add_child(n)
		var d := UI.label(Txt.t("c_" + id + "_d"), 11, UI.TINTA.lightened(0.2), HORIZONTAL_ALIGNMENT_CENTER)
		d.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		v.add_child(d)
		h.add_child(carta)
		if k == 0:
			carta.grab_focus()


func _escolher(k: int) -> void:
	Som.tocar("selo")
	Jogo.escolher_clausula(opcoes[k])


func _unhandled_input(event: InputEvent) -> void:
	for k in mini(opcoes.size(), 3):
		if event.is_action_pressed("card_%d" % (k + 1)):
			_escolher(k)
