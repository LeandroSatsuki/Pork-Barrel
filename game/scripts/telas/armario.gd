extends Control
## r25 (D057/D058): a loja de ferramentas. r27 (D061): é a Venda da Edna, na esquina, fora da empresa. Menu PROVISÓRIO (D056):
## painel liso, texto e botões na Press Start 2P em 8/16 px, sem arte. Compra e melhora as ferramentas
## (melhoria direta, 2 níveis, em coroas) e escolhe o que vai na maleta (2 vagas para os opcionais).
## Nada é trancado pela loja: sem balde cata-se 1 resto por vez; sem carrinho anda-se devagar com o artefato.

var palco: Control
var _lista: VBoxContainer
var _coroas: Label
var _maleta: Label
var _fala: Label   # r27 (D061): a Dona Edna fala ao abrir e ao comprar


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self)
	palco = UI.palco(self)
	var p := UI.painel(Color("#1f1622"), Color("#6b5a70"))
	p.position = Vector2(6, 6)
	p.size = Vector2(628, 348)
	palco.add_child(p)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	p.add_child(v)
	var topo := HBoxContainer.new()
	v.add_child(topo)
	var t := UI.label(Txt.t("armario_t"), 16, Color("#f0d890"))
	t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	topo.add_child(t)
	_coroas = UI.label("", 16)
	topo.add_child(_coroas)
	_fala = UI.label(Txt.t("edna_" + str([1, 4][Jogo.semana % 2])), 8, Color("#e8c8a0"))
	_fala.name = "FalaEdna"
	_fala.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_fala.custom_minimum_size = Vector2(600, 0)
	v.add_child(_fala)
	_lista = VBoxContainer.new()
	_lista.add_theme_constant_override("separation", 4)
	v.add_child(_lista)
	_maleta = UI.label("", 16, Color("#a8e0a0"))
	v.add_child(_maleta)
	var b := UI.botao(Txt.t("voltar"), func() -> void: Jogo.ir("escritorio"), 16)
	b.name = "Voltar"
	b.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	v.add_child(b)
	_montar()
	if Jogo.lab.has("loja-comprar"):
		# lab r25: --lab-loja-comprar=balde,martelo compra em sequência (para a captura e o teste)
		for f: String in str(Jogo.lab["loja-comprar"]).split(","):
			if Jogo.comprar_ferr(f):
				_fala.text = Txt.t("edna_2")
		_montar()


func _montar() -> void:
	for c in _lista.get_children():
		c.queue_free()
	_coroas.text = Txt.t("armario_coroas", Jogo.economias)
	for f: String in Jogo.FERR:
		_linha(f)
	var nomes: Array = Jogo.maleta.map(func(x: String) -> String: return Txt.t("f_" + x))
	_maleta.text = Txt.t("maleta_t", [Jogo.MALETA_VAGAS, ", ".join(nomes) if not nomes.is_empty() else Txt.t("maleta_vazia")])
	print("ARMARIO %s maleta=%s economias=%d" % [JSON.stringify(Jogo.ferr), ",".join(Jogo.maleta), Jogo.economias])


func _linha(f: String) -> void:
	var h := HBoxContainer.new()
	h.name = "L_" + f
	h.add_theme_constant_override("separation", 6)
	h.custom_minimum_size = Vector2(0, 34)
	_lista.add_child(h)
	var nv := Jogo.nivel(f)
	var nome := UI.label(Txt.t("f_" + f), 16)
	nome.custom_minimum_size = Vector2(128, 0)
	nome.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	h.add_child(nome)
	var lv := UI.label(Txt.t("armario_sem") if nv < 0 else Txt.t("armario_nivel", nv), 8, Color("#c8b8c8"))
	lv.custom_minimum_size = Vector2(72, 0)
	lv.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	h.add_child(lv)
	# o que tem agora e o que o próximo nível dá
	var agora := Txt.t("f_%s_%s" % [f, "s" if nv < 0 else str(nv)])
	var prox := ""
	if nv < 2:
		prox = "\n> " + Txt.t("f_%s_%d" % [f, nv + 1])
	var d := UI.label(agora + prox, 8, Color("#e8e0d0"))
	d.custom_minimum_size = Vector2(188, 0)
	d.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	d.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	h.add_child(d)
	var preco := Jogo.preco_ferr(f)
	var txt := Txt.t("armario_max") if preco < 0 else Txt.t("armario_comprar" if nv < 0 else "armario_melhorar", preco)
	var b := UI.botao(txt, func() -> void:
		if Jogo.comprar_ferr(f):
			_fala.text = Txt.t("edna_" + str([2, 3][Jogo.ferr.size() % 2]))   # r27: o recibo / o caderninho
			_montar(), 8)
	b.name = "Comprar"
	b.custom_minimum_size = Vector2(98, 0)
	b.disabled = preco < 0 or Jogo.economias < preco
	h.add_child(b)
	if Jogo.OPCIONAIS.has(f):
		var na := Jogo.maleta.has(f)
		var cheia := not na and Jogo.maleta.size() >= Jogo.MALETA_VAGAS
		var m := UI.botao(Txt.t("armario_leva") if na else (Txt.t("armario_cheia") if cheia else Txt.t("armario_fora")), func() -> void:
			if Jogo.alternar_maleta(f):
				_montar(), 8)
		m.name = "Maleta"
		m.custom_minimum_size = Vector2(84, 0)
		m.disabled = nv < 0 or cheia
		m.toggle_mode = true
		m.button_pressed = na
		h.add_child(m)
	else:
		var s := UI.label(Txt.t("armario_sempre"), 8, Color("#a8e0a0"))
		s.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		h.add_child(s)
