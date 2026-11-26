extends Control
## r27 (D060): as metas do Coach Max, Líder de Equipe. Menu PROVISÓRIO (D056): painel liso, texto e botões.
## 5 metas na oferta da semana; pega-se até 3; largar uma gasta a troca da semana. Metas exorbitantes pagas por
## fatia em horas no fim de cada contrato (Jogo.calcular_metas); não existe falhar. A 100% ele triplica.

var palco: Control
var _lista: VBoxContainer
var _ativas: Label


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self)
	palco = UI.palco(self)
	var p := UI.painel(Color("#16202a"), Color("#5a7088"))
	p.position = Vector2(6, 6)
	p.size = Vector2(628, 348)
	palco.add_child(p)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	p.add_child(v)
	var topo := HBoxContainer.new()
	v.add_child(topo)
	var t := UI.label(Txt.t("coach_t"), 16, Color("#f0d890"))
	t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	topo.add_child(t)
	var hb := UI.label(Txt.t("banco_t") + ": " + Txt.t("banco_v", Jogo.horas), 8, Color("#a8d0f0"))
	hb.name = "Banco"
	topo.add_child(hb)
	for k: String in ["coach_ola", "coach_regra"]:
		var l := UI.label(Txt.t(k), 8, Color("#e8e0d0") if k == "coach_ola" else Color("#a8a0b0"))
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size = Vector2(600, 0)
		v.add_child(l)
	_ativas = UI.label("", 8, Color("#a8e0a0"))
	v.add_child(_ativas)
	_lista = VBoxContainer.new()
	_lista.add_theme_constant_override("separation", 4)
	v.add_child(_lista)
	var b := UI.botao(Txt.t("voltar"), func() -> void: Jogo.ir("escritorio"), 16)
	b.name = "Voltar"
	b.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	v.add_child(b)
	if Jogo.lab.has("coach-pegar"):
		for id: String in str(Jogo.lab["coach-pegar"]).split(","):
			Jogo.pegar_meta(id)
	_montar()


func _montar() -> void:
	for c in _lista.get_children():
		c.queue_free()
	_ativas.text = Txt.t("coach_ativas", Jogo.metas_ativas.size()) + ("   " + Txt.t("coach_troca_usada") if Jogo.troca_usada else "")
	for id: String in Jogo.metas_oferta():
		_linha(id)
	print("COACH oferta=%s ativas=%s" % [",".join(Jogo.metas_oferta()), ",".join(Jogo.metas_ativas)])


func _linha(id: String) -> void:
	var h := HBoxContainer.new()
	h.name = "M_" + id
	h.add_theme_constant_override("separation", 8)
	h.custom_minimum_size = Vector2(0, 26)
	_lista.add_child(h)
	var ativa := Jogo.metas_ativas.has(id)
	var nome := UI.label(Txt.t("meta_" + id), 16, Color("#a8e0a0") if ativa else Color("#e8e0d0"))
	nome.custom_minimum_size = Vector2(300, 0)
	nome.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	h.add_child(nome)
	var prog := int(Jogo.metas_prog.get(id, 0))
	var d := UI.label(Txt.t("coach_linha", [prog, Jogo.meta_alvo(id), Jogo.meta_taxa(id)]), 8, Color("#c8c0d0"))
	d.custom_minimum_size = Vector2(190, 0)
	d.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	h.add_child(d)
	var b: Button
	if ativa:
		b = UI.botao(Txt.t("coach_troca_usada") if Jogo.troca_usada else Txt.t("coach_largar"), func() -> void:
			if Jogo.largar_meta(id):
				_montar(), 8)
		b.disabled = Jogo.troca_usada
	else:
		var cheio := Jogo.metas_ativas.size() >= 3
		b = UI.botao(Txt.t("coach_cheio") if cheio else Txt.t("coach_pegar"), func() -> void:
			if Jogo.pegar_meta(id):
				_montar(), 8)
		b.disabled = cheio
	b.name = "Botao"
	b.custom_minimum_size = Vector2(96, 0)
	h.add_child(b)
