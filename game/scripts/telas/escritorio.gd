extends Control
## Tela 2 — Escritório (UI r1, D020): porte do contrato.html variação A ("pergaminho em pé").
## Fundo: o local escurecido. Calendário da semana e cota no canto, quadro da árvore na parede,
## economias embaixo. Contrato: acontecimento + motivo, retrato preso por tacha, valor/tempo/sala,
## as 5 ações sempre no mesmo lugar (a ausente apagada, descrição só no hover), assinatura × e selo com fita
## que racha no clique. Coordenadas no palco 640x360 iguais às do protótipo.

const ACOES := ["esfregar", "consertar", "guardar", "queimar", "levar"]
const ICONE_EVENTO := {"slime": "mancha16", "dragao": "chama16", "roubo": "bota16", "gigante": "cacos16"}

var c: Dictionary
var palco: Control
var _pc: Control            # pergaminho aberto (r4)
var _meta: Control          # r13: o bilhete da meta (some com o contrato aberto, para não ficar por baixo dele)
var _mesa: Control          # os 2 contratos sobre a mesa (r4)
var _selo: Control
var _selo_e: TextureRect
var _selo_d: TextureRect
var _brilho: Control
var _indo := false
var _t := 0.0


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	UI.fundo_local(self)
	palco = UI.palco(self)
	_moveis()
	_montar_mesa()
	var dh := DicaHover.new()
	add_child(dh)
	_gato()
	# r12: o que a árvore comprou aparece no escritório
	if Jogo.tem("cafe"):
		var cf := UI.img("cafeteira", Vector2(128, 322), palco)
		UI.dica(cf, Txt.t("n_cafe"), Txt.t("n_cafe_d"))
	if Jogo.tem("lareira"):
		var lr := UI.img("lareira", Vector2(166, 322), palco)
		UI.dica(lr, Txt.t("n_lareira"), Txt.t("n_lareira_d"))
	# r7: na volta, os interrogatórios dos artefatos com dono entregues; r6: o episódio do capítulo novo
	var ep: Array = []
	var ints: Dictionary = Narrativa.d().get("interrogatorios", {})
	for id: String in Jogo.interrog_pendente:
		ep.append_array(Narrativa.para_dialogo(ints.get(id, [])))
		Jogo.log_lab("LAB interrogatorio %s falas=%d" % [id, (ints.get(id, []) as Array).size()])
	Jogo.interrog_pendente.clear()
	if Jogo.episodio_pendente != "":
		ep.append_array(Narrativa.para_dialogo(Narrativa.episodio(Jogo.episodio_pendente), Jogo.pistas.size()))
		Jogo.log_lab("LAB episodio %s" % Jogo.episodio_pendente)
		Jogo.episodio_pendente = ""
	if not ep.is_empty():
		add_child(Dialogo.cena(ep))


# ---------- mesa: calendário, meta, cofrinho, quadro (r13: peças de papel pixel, texto reto e no grid) ----------
## Papel desenhado: contorno de 1 px, fundo creme, faixa de cor no topo e sombra de 1 px. Nada girado (fonte pixel
## girada ou em escala fracionária fica borrada).
func _papel(r: Rect2, topo := Color(0, 0, 0, 0), pai: Control = null) -> Control:
	var p := Control.new()
	p.position = r.position.round()
	p.size = r.size.round()
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var cor_topo := topo
	p.draw.connect(func() -> void:
		var t := p.size
		p.draw_rect(Rect2(Vector2(1, 1), t), UI.cor("contorno") * Color(1, 1, 1, 0.45))
		p.draw_rect(Rect2(Vector2.ZERO, t), UI.cor("contorno"))
		p.draw_rect(Rect2(Vector2(1, 1), t - Vector2(2, 2)), UI.cor("papel"))
		p.draw_rect(Rect2(Vector2(1, t.y - 3), Vector2(t.x - 2, 2)), UI.cor("papel_3"))
		if cor_topo.a > 0.0:
			p.draw_rect(Rect2(Vector2(1, 1), Vector2(t.x - 2, 9)), cor_topo)
			p.draw_rect(Rect2(Vector2(1, 10), Vector2(t.x - 2, 1)), UI.cor("contorno")))
	(pai if pai != null else palco).add_child(p)
	return p


func _moveis() -> void:
	# calendário de parede: argolas, faixa vermelha, a semana e os 3 dias (os feitos riscados com X)
	var cal := _papel(Rect2(8, 6, 152, 62), UI.cor("cera_2"))
	for ax: int in [30, 122]:
		var arg := ColorRect.new()
		arg.color = UI.cor("ferro_2")
		arg.position = Vector2(ax, -3)
		arg.size = Vector2(3, 7)
		cal.add_child(arg)
	var ts := UI.txt(Txt.t("semana", Jogo.semana).to_upper(), "Display20", Vector2(0, 8), cal)
	ts.size = Vector2(152, 20)
	ts.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var nomes: Array = Txt.lista("dias")
	var tams: Array = Txt.lista("tam_letra")
	for k in 3:
		var feito := k < Jogo.comissoes.size()
		var atual := k == Jogo.dia and not feito
		var cx := 6 + k * 48
		var dia := Control.new()
		dia.position = Vector2(cx, 32)
		dia.size = Vector2(44, 24)
		dia.mouse_filter = Control.MOUSE_FILTER_IGNORE
		dia.draw.connect(func() -> void:
			dia.draw_rect(Rect2(Vector2.ZERO, dia.size), UI.cor("contorno"))
			dia.draw_rect(Rect2(Vector2(1, 1), dia.size - Vector2(2, 2)), UI.cor("ouro_1") if atual else UI.cor("papel_2"))
			if feito:
				for d in 22:
					dia.draw_rect(Rect2(Vector2(11 + d, 1 + d), Vector2(2, 1)), UI.cor("cera_2"))
					dia.draw_rect(Rect2(Vector2(32 - d, 1 + d), Vector2(2, 1)), UI.cor("cera_2")))
		cal.add_child(dia)
		var ld := UI.txt("%s %s" % [nomes[k], tams[k]], "Texto12", Vector2(0, 4), dia)
		ld.size = Vector2(44, 14)
		ld.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	UI.dica(cal, Txt.t("semana", Jogo.semana), Jogo.capitulo_txt())
	cal.mouse_filter = Control.MOUSE_FILTER_PASS
	# capítulo, logo abaixo, em texto claro com sombra
	UI.txt(Jogo.capitulo_txt(), "Claro12", Vector2(10, 72), palco)
	# a meta do Barão: bilhete preso com o carimbo PB
	var meta := _papel(Rect2(168, 6, 150, 40))   # r26: 22 px a mais, para a cota de 4 dígitos não ficar sob o brasão
	_meta = meta
	UI.txt(Txt.t("meta"), "Display20", Vector2(8, 2), meta)
	var mv := UI.caber_em(UI.txt("%d/%d" % [Jogo.total_semana(), Jogo.cota], "Display20", Vector2(8, 18), meta), 104)
	mv.add_theme_color_override("font_color", UI.cor("gosma_2") if Jogo.total_semana() >= Jogo.cota else UI.cor("tinta"))
	UI.img("brasao", Vector2(112, 2), meta)
	UI.img("pino", Vector2(71, -4), meta)
	meta.mouse_filter = Control.MOUSE_FILTER_PASS
	UI.dica(meta, Txt.t("d_cota_t"), Txt.t("d_cota"))
	# cofrinho de porco com as economias
	var ec := _papel(Rect2(546, 322, 86, 32))
	UI.img("cofrinho", Vector2(2, 2), ec)
	var ev := UI.txt(str(Jogo.economias), "Display20", Vector2(38, 6), ec)
	ev.size = Vector2(44, 20)
	ev.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	ec.mouse_filter = Control.MOUSE_FILTER_PASS
	UI.dica(ec, Txt.t("d_econ_t"), Txt.t("d_econ"))
	# o quadro da parede (atalho para a árvore), com plaquinha e brilho no hover
	var q := Control.new()
	q.position = Vector2(570, 6)
	q.size = Vector2(62, 50)
	q.mouse_filter = Control.MOUSE_FILTER_STOP
	q.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	palco.add_child(q)
	var qi := UI.img("quadro_mini", Vector2(7, 0), q)
	var pl := _papel(Rect2(0, 32, 62, 16), Color(0, 0, 0, 0), q)
	var lq := UI.txt(Txt.t("quadro_placa"), "Display10", Vector2(0, 2), pl)
	lq.size = Vector2(62, 12)
	lq.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	q.gui_input.connect(func(ev2: InputEvent) -> void:
		if ev2 is InputEventMouseButton and (ev2 as InputEventMouseButton).pressed and not _indo:
			Som.tocar("clique")
			Jogo.ir("arvore"))
	q.mouse_entered.connect(func() -> void:
		qi.modulate = Color(1.2, 1.2, 1.2)
		q.position.y = 5)
	q.mouse_exited.connect(func() -> void:
		qi.modulate = Color.WHITE
		q.position.y = 6)
	UI.dica(q, Txt.t("d_quadro_t"), Txt.t("d_quadro"))
	# r25 (D057/D058): o Armário de Equipamentos (loja de ferramentas). Botão provisório (D056), sem arte
	var ba := UI.botao(Txt.t("armario_placa"), func() -> void:
		if not _indo:
			Jogo.ir("armario"), 8)
	ba.name = "Armario"
	ba.position = Vector2(436, 8)
	ba.size = Vector2(92, 24)
	palco.add_child(ba)
	ba.reset_size()
	ba.position.x = 562 - ba.size.x   # r27: "VENDA DA EDNA" é mais largo; encosta no quadro
	# r27 (D060): as metas do Coach Max; botão provisório
	var bc := UI.botao(Txt.t("coach_placa"), func() -> void:
		if not _indo:
			Jogo.ir("coach"), 8)
	bc.name = "Coach"
	palco.add_child(bc)
	bc.reset_size()
	bc.position = Vector2(ba.position.x - bc.size.x - 6, 8)
	# r27: o banco de horas aparece no escritório (nunca no HUD da fase)
	var bh := _papel(Rect2(430, 322, 110, 32))
	bh.name = "BancoHoras"
	UI.img("relogio16", Vector2(4, 8), bh)
	var bv := UI.txt(Txt.t("banco_v", Jogo.horas), "Display20", Vector2(22, 6), bh)
	bv.size = Vector2(84, 20)
	bv.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	bh.mouse_filter = Control.MOUSE_FILTER_PASS
	UI.dica(bh, Txt.t("d_horas_t"), Txt.t("d_horas"))
	# r27: o Coach reporta a fatia das metas e os 100% (painel liso; clique fecha)
	if not Jogo.coach_relato.is_empty():
		var pr := UI.painel(Color("#16202a"), Color("#5a7088"))
		pr.name = "RelatoCoach"
		pr.position = Vector2(150, 50)
		pr.custom_minimum_size = Vector2(340, 0)
		pr.mouse_filter = Control.MOUSE_FILTER_STOP
		var vr := VBoxContainer.new()
		pr.add_child(vr)
		for linha: String in Jogo.coach_relato:
			var l := UI.label(linha, 8, Color("#e8e0d0"))
			l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			l.custom_minimum_size = Vector2(324, 0)
			vr.add_child(l)
		palco.add_child(pr)
		pr.z_index = 20
		Jogo.coach_relato.clear()
		pr.gui_input.connect(func(e: InputEvent) -> void:
			if e is InputEventMouseButton and (e as InputEventMouseButton).pressed:
				pr.queue_free())


# ---------- r4: a mesa com 2 contratos (o 2º é arriscado) ----------
func _montar_mesa() -> void:
	_mesa = Control.new()
	_mesa.size = Vector2(640, 360)
	_mesa.mouse_filter = Control.MOUSE_FILTER_IGNORE
	palco.add_child(_mesa)
	var t := UI.txt(Txt.t("mesa_escolha"), "Claro20Ouro", Vector2(0, 86), _mesa)
	t.size = Vector2(640, 20)
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	# r13: cartões maiores, retos (texto nítido), ocupando a mesa; a "bagunça" é só um degrau de altura
	var ops := Jogo.contratos_da_mesa()
	# r25 (M1): 3 chamados (4 com o Contrato Duplo)
	var w := 196 if ops.size() <= 2 else (180 if ops.size() == 3 else 154)   # r26: 154 cabe o ARRISCADO a 16 px
	var gap := 24 if ops.size() <= 2 else (10 if ops.size() == 3 else 4)
	var x0 := int((640 - ops.size() * w - (ops.size() - 1) * gap) / 2)
	for i in ops.size():
		_cartao_mesa(ops[i], i, Vector2(x0 + i * (w + gap), 108 + (3 if i % 2 else 0)), w)


func _cartao_mesa(cc: Dictionary, i: int, pos: Vector2, w := 196) -> void:
	var h := 206   # r25: + a linha do lugar (cenário) do chamado e a do carimbo de arriscado
	var card := _papel(Rect2(pos, Vector2(w, h)), Color(0, 0, 0, 0), _mesa)
	card.mouse_filter = Control.MOUSE_FILTER_STOP
	card.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	var sin: String = cc["sinistro"]
	# topo: ícone + acontecimento + brasão
	UI.img(ICONE_EVENTO.get(sin, "mancha16"), Vector2(8, 14), card)
	UI.caber_em(UI.txt(Txt.t("sin_" + sin).to_upper(), "Display30", Vector2(28, 6), card), w - 28 - 42)   # r23c: até o brasão
	UI.img("brasao", Vector2(w - 40, 4), card)
	var y := 38
	if cc.get("duplo", false):
		var du := UI.txt(Txt.t("duplo") + " + " + Txt.t("sin_" + str(cc["sinistro2"])).to_upper(), "Display20Ouro", Vector2(8, y - 6), card)
		du.size = Vector2(w - 50, 20)
		du.clip_text = true
		y += 14
	# motivo: 2 linhas em Pixelify 12 (tamanho em que o traço fica de 1 px)
	var mot := UI.txt(Txt.t("mot_%s_%d" % [sin, cc["motivo"]]), "Texto12Fraco", Vector2(8, y), card)
	mot.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	mot.max_lines_visible = 1   # r26: a 2ª linha agora é do ataque
	mot.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	mot.custom_minimum_size = Vector2(w - 16, 0)
	mot.size = Vector2(w - 16, 12)
	# r26 (D055): na ficha, o lugar do motivo vai para o que o ataque exige (por enquanto, o que o gerador já faz).
	# O motivo continua no contrato aberto, na fala do segurado.
	mot.visible = false
	var ex := UI.txt(Txt.t("exige_" + sin), "Texto12", Vector2(8, y), card)
	ex.name = "Ataque"
	ex.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	ex.max_lines_visible = 2 if cc.get("duplo", false) else 3
	ex.custom_minimum_size = Vector2(w - 16, 0)
	ex.size = Vector2(w - 16, 30)
	ex.add_theme_constant_override("line_spacing", 1)
	ex.add_theme_color_override("font_color", UI.cor("cera_2"))
	if sin == "slime" or str(cc.get("sinistro2", "")) == "slime":
		# r30 (CR-06): os 2 caminhos do Grudado na ficha (esfregar a poça ou arrancar)
		UI.img("esfregar16", Vector2(w - 44, 54), card)
		UI.img("puxar16", Vector2(w - 26, 54), card)
	_clausulas(card, Vector2(8, 72), w - 16, 1)
	# números: valor grande, tempo e tamanho
	UI.img("moeda16", Vector2(8, 88), card)   # r26: a linha de números desce 4 px (o ataque tem até 3 linhas)
	UI.caber_em(UI.txt(str(int(cc["pedido"]) * Jogo.EMPRESA_X), "Display30", Vector2(28, 74), card), w - 36)   # r27: valor da empresa
	UI.img("relogio16", Vector2(8, 114), card)
	UI.txt(UI.mmss(cc["tempo"]), "Display20", Vector2(28, 106), card)
	var tam: String = (Txt.lista("tam_letra") as Array)[clampi(int(cc["dia"]), 0, 2)]
	UI.img("sala16", Vector2(86, 114), card)
	UI.txt(tam, "Display20", Vector2(106, 106), card)
	if cc.get("arriscado", false):
		# carimbo reto (texto pixel não gira): moldura dupla em cera
		var cb := PanelContainer.new()
		cb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0, 0, 0, 0)
		sb.border_color = UI.cor("cera_2")
		sb.set_border_width_all(2)
		sb.content_margin_left = 5 if w > 160 else 1
		sb.content_margin_right = 5 if w > 160 else 1
		sb.content_margin_top = 0
		sb.content_margin_bottom = 1
		cb.add_theme_stylebox_override("panel", sb)
		# r26: o carimbo tem linha própria, então volta aos 16 px (a 8 px ficava ilegível)
		var la := UI.txt(Txt.t("arriscado"), "Display20Cera")
		la.add_theme_font_size_override("font_size", 16)
		cb.add_child(UI.encolher(la, w - 8.0))
		card.add_child(cb)
		cb.reset_size()
		cb.position = Vector2(maxi(2, w - int(cb.size.x) - 8), 144)   # r25: numa linha própria (não cobre o pedido)
		UI.dica(card, Txt.t("arriscado"), Txt.t("arriscado_d"))
	# as 5 ações (as ausentes apagadas), legíveis a 1x
	var n := Gerador.acoes(cc)
	var mapa := {"esfregar": "esfregar", "consertar": "consertar", "guardar": "guardar", "queimar": "queimar", "levar": "levar"}
	var passo := mini(34, int((w - 8) / 5))
	var ix := int((w - 5 * passo) / 2)
	for k in ACOES.size():
		var a: String = ACOES[k]
		var tem := n.has(a)
		UI.img(mapa[a] if tem else a + "_silhueta", Vector2(ix + k * passo, h - 42), card)
	# r25 (M1): o lugar do chamado (os cenários abertos continuam na mesa)
	var cen := str(cc.get("cenario", "forja"))
	var lc := UI.txt(Txt.t("local_" + cen).to_upper(), "Texto10", Vector2(8, 130), card)
	lc.name = "Lugar"
	lc.size = Vector2(w - 16, 10)
	lc.clip_text = true
	card.mouse_entered.connect(func() -> void: card.position.y = pos.y - 2)
	card.mouse_exited.connect(func() -> void: card.position.y = pos.y)
	card.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and not _indo:
			Som.tocar("clique")
			_abrir(i))


func _abrir(i: int) -> void:
	Jogo.escolher_contrato(i)
	c = Jogo.contrato_do_dia()
	_mesa.visible = false
	if _meta != null:
		_meta.visible = false
	_pc = Control.new()
	_pc.size = Vector2(640, 360)
	_pc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	palco.add_child(_pc)
	_contrato()
	# r5: o segurado fala (narrativa.json, aberturas_contrato), com a palavra-chave da pista destacada
	if c.has("fala"):
		var f: Dictionary = c["fala"]
		var dl := Dialogo.new()
		dl.modo = "balao"
		dl.area = Rect2(8, 156, 182, 116)
		dl.falas = [Dialogo.fala(str(f["segurado"]), "preocupado", f["fala"])]
		_pc.add_child(dl)
	_postit_bonus()
	_talvez_dica()
	# o pergaminho desenrola: entra de baixo em passos
	_pc.position.y = 40
	_pc.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(_pc, "position:y", 0.0, 0.18).set_trans(Tween.TRANS_QUAD)
	tw.parallel().tween_property(_pc, "modulate:a", 1.0, 0.12)
	var v := UI.papel9(Rect2(470, 300, 70, 20), "papel9", _pc)
	var lv := UI.txt(Txt.t("mesa_voltar"), "Display20", Vector2(0, -4), v)
	lv.size = Vector2(70, 20)
	lv.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.mouse_filter = Control.MOUSE_FILTER_STOP
	v.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and not _indo:
			Som.tocar("clique")
			_pc.queue_free()
			_pc = null
			_selo = null
			_mesa.visible = true
			if _meta != null:
				_meta.visible = true)


# ---------- o contrato (variação A) ----------
func _contrato() -> void:
	var X := 196
	var Y := 40
	var W := 248
	var H := 278
	UI.img("papel_contrato", Vector2(X, Y), _pc)
	UI.img("rolo", Vector2(X - 8, Y - 5), _pc)
	UI.img("rolo", Vector2(X - 8, Y + H - 5), _pc)
	# r4: nome e selo da empresa do protagonista no topo de todo contrato
	UI.img("brasao", Vector2(X + W - 46, Y + 6), _pc)   # r6 (D027): brasão no topo do contrato
	var emp := UI.txt(Txt.t("empresa").to_upper(), "Texto10Fraco", Vector2(X + 14, Y + H - 16), _pc)
	emp.size = Vector2(W - 28, 12)
	var sin: String = c["sinistro"]
	UI.img(ICONE_EVENTO.get(sin, "mancha16"), Vector2(X + 14, Y + 15), _pc)
	UI.caber_em(UI.txt(Txt.t("sin_" + sin).to_upper(), "Display30", Vector2(X + 34, Y + 4), _pc), W - 34 - 50)   # r23c: até o brasão
	var mt := UI.txt(Txt.t("mot_%s_%d" % [sin, c["motivo"]]), "Texto12Fraco", Vector2(X + 14, Y + 37), _pc)
	mt.size = Vector2(W - 64, 14)
	mt.clip_text = true
	mt.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	# retrato (provisório, o mesmo para todos) preso por tacha
	var seg: PackedStringArray = PackedStringArray([Narrativa.seg_nome(c), Narrativa.seg_oficio(c)])
	var ret := UI.img("moldura_retrato", Vector2(X + 14, Y + 58), _pc)
	var id_seg: String = Narrativa.seg_id(c)
	var rt := UI.img("retrato", Vector2(3, 3), ret)
	if ResourceLoader.exists("res://ui/retratos/%s_preocupado.png" % id_seg):
		rt.texture = load("res://ui/retratos/%s_preocupado.png" % id_seg)
	UI.dica(ret, seg[0], Txt.t("d_retrato"))
	UI.img("pino", Vector2(X + 45, Y + 55), _pc)
	UI.txt(seg[0], "Display20", Vector2(X + 92, Y + 58), _pc)
	UI.txt(seg[1] if seg.size() > 1 else "", "Texto10Fraco", Vector2(X + 92, Y + 79), _pc)
	# números ao lado do retrato
	_stat("moeda16", Vector2(X + 92, Y + 96), str(int(c["pedido"]) * Jogo.EMPRESA_X), "Display30", Txt.t("d_valor_t"), Txt.t("d_valor"))
	_stat("relogio16", Vector2(X + 92, Y + 124), UI.mmss(c["tempo"]), "Display20", Txt.t("d_tempo_t"), Txt.t("d_tempo", UI.mmss(c["tempo"])))
	var tam: String = (Txt.lista("tam_letra") as Array)[clampi(int(c["dia"]), 0, 2)]
	_stat("sala16", Vector2(X + 160, Y + 124), tam, "Display20", Txt.t("d_sala_t", tam), Txt.t("d_sala"))
	UI.img("divisor", Vector2(X + 14, Y + 146), _pc)
	# as 5 ações, sempre no mesmo lugar
	var n := _contagem()
	for i in ACOES.size():
		_slot(ACOES[i], int(n.get(ACOES[i], 0)), Vector2(X + 18 + i * 44, Y + 158))
	# r6 (D027): cláusulas em linhas finas e o campo de assinatura
	_clausulas(_pc, Vector2(X + 14, Y + 204), W - 28, 5)
	UI.txt(Txt.t("assinatura"), "Texto10Fraco", Vector2(X + 30, Y + H - 38), _pc)
	_ass = Control.new()
	_ass.position = Vector2(X + 72, Y + H - 44)
	_ass.size = Vector2(88, 22)
	_ass.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ass.draw.connect(_desenhar_assinatura)
	_pc.add_child(_ass)
	_ass_pos = Vector2(X + 100, Y + H - 50)
	# assinatura × e selo com fita
	var linha := ColorRect.new()
	linha.color = UI.cor("papel_3")
	linha.position = Vector2(X + 18, Y + H - 24)
	linha.size = Vector2(140, 1)
	linha.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_pc.add_child(linha)
	UI.txt("×", "Display16Fraco", Vector2(X + 18, Y + H - 41), _pc)
	UI.img("fita", Vector2(X + W - 52, Y + H - 30), _pc)
	_criar_selo(Vector2(X + W - 65, Y + H - 58))


func _stat(sprite: String, pos: Vector2, valor: String, variacao: String, titulo: String, desc: String) -> void:
	var w := Control.new()
	w.position = pos
	w.size = Vector2(70, 22)
	_pc.add_child(w)
	UI.img(sprite, Vector2(0, 2), w)
	UI.txt(valor, variacao, Vector2(18, -8 if variacao == "Display30" else -5), w)
	UI.dica(w, titulo, desc)


func _contagem() -> Dictionary:
	var n := {"levar": 1}
	for p: Dictionary in c["provas"]:
		var a := ""
		match str(p["tipo"]):
			"mancha", "brasa": a = "esfregar"
			"dano", "goteira": a = "consertar"
			"guardar": a = "guardar"
			"queimar": a = "queimar"
		if a != "":
			n[a] = int(n.get(a, 0)) + 1
	return n


func _slot(acao: String, n: int, pos: Vector2) -> void:
	var s := Control.new()
	s.position = pos
	s.size = Vector2(36, 36)
	_pc.add_child(s)
	UI.img(acao if n > 0 else acao + "_silhueta", Vector2(2, 2), s)
	if n > 1:
		var q := PanelContainer.new()
		q.theme_type_variation = "Qtd"
		q.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var l := UI.txt("×%d" % n, "Display14")
		l.add_theme_color_override("font_color", UI.cor("creme"))
		q.add_child(l)
		s.add_child(q)
		q.position = Vector2(20, 26)
	var titulo := Txt.t("a_" + acao) + ((" ×%d" % n) if n > 0 else "")
	var desc := Txt.t("d_" + acao) if n > 0 else Txt.t("d_queimar_nada" if acao == "queimar" else "d_" + acao)
	UI.dica(s, titulo, desc)
	s.mouse_entered.connect(func() -> void: s.position.y = pos.y - 1)
	s.mouse_exited.connect(func() -> void: s.position.y = pos.y)


# ---------- selo: respira, brilha no hover e racha no clique ----------
var _ass: Control


# ---------- r7 (D030): dica de quem passa pela mesa, com bônus (no máximo 1 por contrato) ----------
func _talvez_dica() -> void:
	if c.has("bonus"):
		return   # já ouvida (o post-it já está no contrato)
	if not c.has("dica"):
		var rng := RandomNumberGenerator.new()
		rng.seed = hash([int(c["seed"]), "dica"])
		var chance := Feel.f("dica_chance")
		if Jogo.lab.has("dica"):
			chance = float(Jogo.lab["dica"])
		c["dica"] = -1
		if rng.randf() < chance:
			var lista: Array = (Narrativa.d().get("escritorio", {}) as Dictionary).get("dicas", [])
			var ok: Array = []
			for k in lista.size():
				var a := str((lista[k] as Dictionary).get("acontecimento", "*"))
				if a == "*" or a == str(c["sinistro"]):
					ok.append(k)
			if not ok.is_empty():
				c["dica"] = ok[rng.randi_range(0, ok.size() - 1)]
	if int(c["dica"]) < 0:
		return
	var pc := _pc
	get_tree().create_timer(Feel.f("dica_entra_t")).timeout.connect(func() -> void:
		if _pc == pc and is_instance_valid(pc) and not _indo:
			_dica_entra())


func _dica_entra() -> void:
	var dd: Dictionary = (Narrativa.d().get("escritorio", {}) as Dictionary).get("dicas", [])[int(c["dica"])]
	var dl := Dialogo.new()
	dl.modo = "balao"
	dl.area = Rect2(452, 132, 182, 104)
	dl.falas = [Dialogo.fala(str(dd["quem"]), str(dd["expr"]), dd["fala"])]
	_pc.add_child(dl)
	# entra pela direita, como quem passa pela mesa
	dl.position.x = 200
	var tw := create_tween()
	tw.tween_property(dl, "position:x", 0.0, 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	Som.tocar("papel", 1.2, -8.0)
	c["bonus"] = str(dd.get("bonus", ""))
	Jogo.log_lab("LAB dica quem=%s bonus=%s" % [dd["quem"], c["bonus"]])
	tw.tween_callback(_postit_bonus)


func _postit_bonus() -> void:
	var b := str(c.get("bonus", ""))
	if b == "" or _pc == null:
		return
	var txts: Dictionary = (Narrativa.d().get("escritorio", {}) as Dictionary).get("bonus_texto", {})
	var p := Control.new()
	p.position = Vector2(196 + 248 - 24, 40 + 200)   # preso na borda direita do contrato, ao lado do selo
	p.size = Vector2(86, 52)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.draw.connect(func() -> void:
		p.draw_rect(Rect2(Vector2(1, 2), p.size), UI.cor("contorno") * Color(1, 1, 1, 0.35))
		p.draw_rect(Rect2(Vector2.ZERO, p.size), Color("#ffe27a"))
		p.draw_rect(Rect2(Vector2(0, p.size.y - 3), Vector2(p.size.x, 3)), Color("#f0aa3a")))
	_pc.add_child(p)
	var l := UI.txt(Narrativa.t(txts.get(b, b)), "Texto12", Vector2(5, 4), p)   # r13: Pixelify 12 (nítida)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_constant_override("line_spacing", -3)
	l.custom_minimum_size = Vector2(78, 0)
	l.size = Vector2(78, 44)
	l.max_lines_visible = 4
	l.add_theme_color_override("font_color", UI.cor("tinta"))
	UI.img("pino", Vector2(38, -4), p)
	# aparece como papel colado: pequeno pulo de escala
	p.pivot_offset = p.size / 2
	p.scale = Vector2(1.3, 1.3)
	create_tween().tween_property(p, "scale", Vector2.ONE, 0.12)


# ---------- r7 (D030): o Gato do escritório (sem texto) ----------
const GATO_Y := 330.0
const GATO_X := [40.0, 470.0]
const ALMOFADA := Vector2(486, 326)
const MESA_JUNINHO := Vector2(30, 324)
var _gato_no: TextureRect
var _gato_estado := "anda"
var _gato_dir := 1.0
var _gato_t := 0.0
var _gato_rng := RandomNumberGenerator.new()


func _gato() -> void:
	_gato_rng.seed = hash([Jogo.run_seed, Jogo.semana, Jogo.dia, Jogo.run_contratos, "gato"])
	UI.img("almofada_chefe", ALMOFADA, palco)
	UI.img("mesa_juninho", MESA_JUNINHO, palco)
	_gato_no = TextureRect.new()
	_gato_no.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_gato_no.mouse_filter = Control.MOUSE_FILTER_IGNORE
	palco.add_child(_gato_no)
	var r := _gato_rng.randf()
	if Jogo.lab.has("gato"):
		r = {"juninho": 0.1, "almofada": 0.5, "anda": 0.9}.get(str(Jogo.lab["gato"]), r)
	if r < 0.25:
		_gato_deita(MESA_JUNINHO + Vector2(4, -5))   # raro: deitado sobre o crachá e a caneca
		_gato_estado = "juninho"
	elif r < 0.6:
		_gato_deita(ALMOFADA + Vector2(3, -9))
	else:
		_gato_no.texture = UI.spr("gato_anda1")
		_gato_no.position = Vector2(_gato_rng.randf_range(GATO_X[0], GATO_X[1]), GATO_Y - 18)
		_gato_estado = "anda"
	Jogo.log_lab("LAB gato %s" % _gato_estado)


## r14 (lote 4): deitado, o gato é o modelo 3D (gato.glb) desenhado num SubViewport pequeno e nítido.
var _gato_vp: SubViewportContainer


func _gato3d() -> SubViewportContainer:
	var cam_glb := "res://assets/modelos/figuras/gato.glb"
	if not bool(Feel.FEEL.get("arte_noct", false)) or not ResourceLoader.exists(cam_glb):
		return null
	var cont := SubViewportContainer.new()
	cont.size = Vector2(48, 30)
	cont.stretch = true
	cont.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cont.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	var vp := SubViewport.new()
	vp.size = Vector2i(48, 30)
	vp.transparent_bg = true
	vp.own_world_3d = true
	cont.add_child(vp)
	var g: Node3D = (load(cam_glb) as PackedScene).instantiate()
	g.rotation_degrees.y = -30.0
	vp.add_child(g)
	var c3 := Camera3D.new()
	c3.projection = Camera3D.PROJECTION_ORTHOGONAL
	c3.size = 0.42
	c3.position = Vector3(0.0, 0.32, 0.9)
	c3.look_at_from_position(c3.position, Vector3(0, 0.14, 0))
	vp.add_child(c3)
	var luz := DirectionalLight3D.new()
	luz.rotation_degrees = Vector3(-40, 30, 0)
	luz.light_energy = 1.2
	vp.add_child(luz)
	var amb := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_CLEAR_COLOR
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.7, 0.62, 0.7)
	env.ambient_light_energy = 0.6
	amb.environment = env
	vp.add_child(amb)
	palco.add_child(cont)
	return cont


func _gato_deita(pos: Vector2) -> void:
	_gato_no.texture = UI.spr("gato_deitado")
	_gato_no.position = pos
	if _gato_vp == null:
		_gato_vp = _gato3d()
	if _gato_vp != null:
		_gato_vp.position = (pos + Vector2(-10, -14)).round()
		_gato_vp.visible = true
		_gato_no.visible = false
	_gato_no.flip_h = false
	_gato_estado = "deitado"
	_gato_t = _gato_rng.randf_range(6.0, 12.0)


func _gato_passo(delta: float) -> void:
	if _gato_no == null:
		return
	match _gato_estado:
		"anda":
			_gato_no.position.x += _gato_dir * 14.0 * delta
			_gato_no.position.x = roundf(_gato_no.position.x * 2.0) / 2.0
			_gato_no.flip_h = _gato_dir < 0.0
			_gato_no.texture = UI.spr("gato_anda1" if fmod(_t, 0.5) < 0.25 else "gato_anda2")
			if _gato_no.position.x > GATO_X[1]:
				# chegou ao cantinho do chefe: deita um pouco
				_gato_deita(ALMOFADA + Vector2(3, -9))
			elif _gato_no.position.x < GATO_X[0]:
				_gato_dir = 1.0
		"deitado":
			_gato_t -= delta
			if _gato_t <= 0.0:
				if _gato_vp != null:
					_gato_vp.visible = false
				_gato_no.visible = true
				_gato_estado = "anda"
				_gato_dir = -1.0
				_gato_no.position.y = GATO_Y - 18
var _ass_prog := 0.0
var _ass_pts := PackedVector2Array()
var _ass_pos := Vector2.ZERO


func _criar_selo(pos: Vector2) -> void:
	_selo = Control.new()
	_selo.position = pos
	_selo.size = Vector2(36, 36)
	_selo.mouse_filter = Control.MOUSE_FILTER_STOP
	_selo.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_pc.add_child(_selo)
	_brilho = Control.new()
	_brilho.position = Vector2(-3, -3)
	_brilho.size = Vector2(42, 42)
	_brilho.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_brilho.visible = false
	_brilho.draw.connect(func() -> void: _brilho.draw_rect(Rect2(Vector2(0.5, 0.5), _brilho.size - Vector2.ONE), UI.cor("ouro_1"), false, 1.0))
	_selo.add_child(_brilho)
	var tex := UI.spr("selo")
	for lado in 2:
		var a := AtlasTexture.new()
		a.atlas = tex
		a.region = Rect2(18 * lado, 0, 18, 36)
		var t := TextureRect.new()
		t.texture = a
		t.position = Vector2(18 * lado, 0)
		t.size = Vector2(18, 36)
		t.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_selo.add_child(t)
		if lado == 0:
			_selo_e = t
		else:
			_selo_d = t
	UI.dica(_selo, Txt.t("assinar"), Txt.t("d_selo"))
	_selo.mouse_entered.connect(func() -> void: _brilho.visible = true)
	_selo.mouse_exited.connect(func() -> void: _brilho.visible = false)
	_selo.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and (ev as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
			_quebrar())


func _process(delta: float) -> void:
	_t += delta
	_gato_passo(delta)
	if _selo != null and is_instance_valid(_selo) and not _indo:
		# respira: sobe 1 px por um instante a cada 1,6 s
		var f := fmod(_t, 1.6) / 1.6
		_selo_e.position.y = -1.0 if f > 0.7 and f < 0.8 else 0.0
		_selo_d.position.y = _selo_e.position.y
		if _brilho.visible:
			_brilho.modulate.a = 1.0 if fmod(_t, 0.5) < 0.25 else 0.0


## r6 (D027): "Assinar" = o Bart rabisca a assinatura (~0,5 s), o carimbo da empresa bate, e só então o selo quebra.
func _quebrar() -> void:
	if _indo:
		return
	_indo = true
	_brilho.visible = false
	Som.tocar("papel", 1.6, -6.0)
	var tw := create_tween()
	tw.tween_method(func(v: float) -> void:
		_ass_prog = v
		_ass.queue_redraw(), 0.0, 1.0, float(Feel.FEEL.get("assinatura_t", 0.5)))
	tw.tween_interval(0.12)
	tw.tween_callback(_bater_carimbo)
	tw.tween_interval(0.55)
	tw.tween_callback(_quebrar_selo)


func _bater_carimbo() -> void:
	var cb := UI.carimbo([Txt.t("empresa").to_upper(), Txt.t("empresa_slogan")], "Texto10", UI.cor("cera_2"), 11)
	cb.get_child(0).get_child(1).get_child(0).theme_type_variation = "Display16"
	_pc.add_child(cb)
	UI.ajustar_carimbo(cb)
	cb.position = _ass_pos - (cb.size / 2).round()
	cb.scale = Vector2(3, 3)
	cb.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(cb, "modulate:a", 1.0, 0.05)
	tw.parallel().tween_property(cb, "scale", Vector2(0.94, 0.94), 0.1).set_ease(Tween.EASE_IN)
	tw.tween_callback(func() -> void:
		Som.tocar("carimbo")
		var tt := create_tween()
		for k in 2:
			tt.tween_property(palco, "position", palco.position + Vector2(-2, 1), 0.04)
			tt.tween_property(palco, "position", palco.position, 0.04))
	tw.tween_property(cb, "scale", Vector2.ONE, 0.08)


func _clausulas(pai: Control, pos: Vector2, larg: float, n: int) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = int(pos.x * 31 + pos.y)
	for k in n:
		var l := ColorRect.new()
		l.color = UI.cor("papel_3")
		l.color.a = 0.7
		l.position = pos + Vector2(0, k * 5)
		l.size = Vector2(round(larg * (0.55 if k == n - 1 else rng.randf_range(0.8, 1.0))), 1)
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		pai.add_child(l)


func _desenhar_assinatura() -> void:
	if _ass_prog <= 0.0:
		return
	if _ass_pts.is_empty():
		# rabisco "Bart": laçadas que andam para a direita, com um traço final
		for i in 60:
			var t := i / 59.0
			var x := 2.0 + t * 74.0 + sin(t * TAU * 5.0) * 4.0
			var y := 13.0 - sin(t * TAU * 5.0 + 1.2) * 6.0 * (1.0 - t * 0.5) - t * 3.0
			_ass_pts.append(Vector2(x, y).round())
		_ass_pts.append(Vector2(16, 19))
		_ass_pts.append(Vector2(84, 15))
	var n := clampi(int(ceil(_ass_prog * _ass_pts.size())), 2, _ass_pts.size())
	_ass.draw_polyline(_ass_pts.slice(0, n), UI.cor("tinta"), 1.0)


func _quebrar_selo() -> void:
	Som.tocar("selo")
	# tremor do palco: 1 px, 2 vezes
	var tw := create_tween()
	for k in 2:
		tw.tween_property(palco, "position", palco.position + Vector2(1, -1), 0.06).set_trans(Tween.TRANS_LINEAR)
		tw.tween_property(palco, "position", palco.position, 0.06)
	# as metades do selo: abrem e caem (em passos, como o protótipo)
	for lado in 2:
		var t: TextureRect = _selo_e if lado == 0 else _selo_d
		var sx := -1.0 if lado == 0 else 1.0
		var tt := create_tween()
		tt.tween_property(t, "position", t.position + Vector2(4 * sx, -3), 0.14)
		tt.tween_property(t, "position", t.position + Vector2(15 * sx, 42), 0.56).set_ease(Tween.EASE_IN)
		tt.parallel().tween_property(t, "modulate:a", 0.0, 0.56)
	# lascas de cera
	for k in 8:
		var l := ColorRect.new()
		l.color = UI.cor("cera_2")
		l.size = Vector2(2, 2)
		l.position = _selo.position + Vector2(14 + (k % 4) * 3, 12 + (k / 4) * 6)
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		palco.add_child(l)
		var dx := (1.0 if k % 2 else -1.0) * (6 + k * 3)
		var dy := -10.0 - (k % 3) * 6
		var tl := create_tween()
		tl.tween_property(l, "position", l.position + Vector2(dx, dy), 0.25)
		tl.tween_property(l, "position", l.position + Vector2(dx * 1.6, dy + 50), 0.45).set_ease(Tween.EASE_IN)
		tl.parallel().tween_property(l, "modulate:a", 0.0, 0.45)
	# "A Forja..." e vai
	var ida := ColorRect.new()
	ida.color = UI.cor("contorno")
	ida.color.a = 0.0
	ida.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ida.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(ida)
	# r26: com os chamados em lugares diferentes, a ida diz o lugar do contrato (antes era sempre "A Forja...")
	var lt := UI.txt(Txt.t("local_" + str(c.get("cenario", "forja"))) + "...", "Claro30", Vector2.ZERO, ida)
	lt.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	lt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lt.grow_horizontal = Control.GROW_DIRECTION_BOTH
	lt.grow_vertical = Control.GROW_DIRECTION_BOTH
	lt.modulate.a = 0.0
	var ti := create_tween()
	ti.tween_interval(0.38)
	ti.tween_property(ida, "color:a", 1.0, 0.3)
	ti.parallel().tween_property(lt, "modulate:a", 1.0, 0.3)
	ti.tween_interval(0.35)
	ti.tween_callback(func() -> void: Jogo.ir("local"))


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("confirmar"):
		if _pc == null:
			_abrir(0)
		elif _selo != null:
			_quebrar()
