class_name Laudo
extends CanvasLayer
## Tela 4 — Laudo do Fiscal (UI r1, D020): porte do laudo.html, sobre o local congelado e escurecido.
## Folha de papel com o título, as provas que ficaram (ícone · o quê · onde · valor), os erros com a causa,
## a queixa do segurado, os totais, a COMISSÃO contando e o carimbo (NEGADO ou PAGO PARCIAL) que bate em
## escalas inteiras (3x, 2x, 1x) com hitstop (Feel.hitstop_carimbo), tremor de 2 px e respingos de tinta.
## Cálculo (GDD §3, CR-01): comissão = pedido − pago + artefato + perfeitos + tapete + pressa (mínimo 0).

const X := 158
const Y := 8
const W := 324
const H := 328
const ICONE := {"mancha": "mancha16", "brasa": "chama16", "dano": "prego16", "goteira": "prego16", "resto": "cacos16",
	"guardar": "livro16", "queimar": "chama16"}

var local: Node
var sobrou := 0.0
var _horas := 0         # r27: banco de horas do turno (sobra com laudo limpo)
var _horas_metas := 0   # r27: fatia das metas do Coach
var res := {}

var _raiz: Control
var _palco: Control
var _seq: Array = []          # Controls que entram em sequência
var _i := 0
var _t := 0.0
var _fase := "linhas"         # linhas | conta | antecipa | congela | pronto
var _q := 0
var _congela := 0.0
var _tremor := 0.0
var _palco_pos := Vector2.ZERO
var _cont: Label
var _com_n: Label
var _carimbo: Control
var _y_tot := 0
var _provas: Array = []       # [ícone, o quê, onde, valor, tipo]
var _erros: Array = []        # [ícone, o quê, onde, valor]
var _totais: Array = []       # [chave, valor, tipo]
var _queixa := ""
var _tipo_carimbo := "parcial"
var _ouro := false


func _ready() -> void:
	layer = 20
	process_mode = Node.PROCESS_MODE_ALWAYS
	_calcular()
	local.hud.visible = false   # o laudo cobre o local congelado, sem o HUD (como no protótipo)
	_raiz = Control.new()
	_raiz.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_raiz.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(_raiz)
	var esc := ColorRect.new()
	esc.color = UI.cor("contorno")
	esc.color.a = 0.62
	esc.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	esc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_raiz.add_child(esc)
	_palco = UI.palco(_raiz)
	_palco_pos = _palco.position
	_montar()
	# r4: o laudo surge como um contrato que sobe do pé da tela (em passos) antes das linhas
	_fase = "entra"
	_palco.position.y = _palco_pos.y + 360
	Som.tocar("selo", 0.8, -6.0)
	_raiz.add_child(DicaHover.new())


## r27 (Amarração A): a sobra do turno vira horas no banco, só com o laudo limpo (>= pressa_min_limpo), com teto.
static func horas_do_turno(sobrou_s: float, limpo_frac: float, bonus: String) -> int:
	if limpo_frac < Feel.f("pressa_min_limpo"):
		return 0
	var h: float = floor(sobrou_s) * Feel.f("horas_por_s")
	if bonus == "pressa_50":
		h *= 1.0 + Feel.f("bonus_pressa")
	return mini(int(floor(h)), Feel.i("horas_teto"))


## r27: valor da empresa na tela (a comissão é 10% dele: o que cai no bolso é o valor interno).
static func emp(v: int) -> int:
	return v * Jogo.EMPRESA_X


func _calcular() -> void:
	var rest: Array = local.provas.duplicate()
	rest.sort_custom(func(a: Node, b: Node) -> bool: return int(a.valor) > int(b.valor))
	var gato: Node = null
	var coberto: Node = null
	if Jogo.tem("culpar_gato") and rest.size() > 0:
		gato = rest[0]
	if Jogo.tem_clausula("seguro_do_seguro"):
		for p: Node in rest:
			if p != gato:
				coberto = p
				break
	var pago := 0
	var dobro: bool = local.tesouro_no_barril()
	for p: Node in rest:
		var lugar := Gerador.lugar({"pos": p.pos_mundo(), "sup": p.sup()})
		var val := int(p.valor)
		if dobro and p is Mancha and bool((p as Mancha).d.get("trilha", false)):
			val = int(round(val * Feel.f("pegada_dobro")))
		var tipo := "normal"
		if p == gato:
			tipo = "gato"
		elif p == coberto:
			tipo = "coberto"
		else:
			pago += val
		_provas.append([ICONE.get(str(p.tipo), "mancha16"), Txt.t(p.d["nome"]), lugar, emp(val), tipo])
	# r3: todo erro aparece com a causa escrita
	var e: Dictionary = local.erros
	if dobro:
		_erros.append(["bota16", Txt.t("e_pegadas"), "", "×2"])
	if int(e["prego"]) > 0:
		_erros.append(["prego16", Txt.t("e_prego", int(e["prego"])), "", "+%d" % int(e["prego"])])
	for nm: String in e["fole"]:
		_erros.append(["chama16", Txt.t("e_fole", nm), "", "−"])
	for nm: String in e["caiu_fogo"]:
		_erros.append(["chama16", Txt.t("e_caiu_fogo", nm), "", "−"])
	for q: Array in e["quebrou"]:
		_erros.append(["cacos16", Txt.t("e_quebrou", [q[0], q[1]]), "", "−50%"])   # r27: o texto diz "desconto em folha"
	if local.artefato_entregue:
		_queixa = Txt.t("queixa_" + str(local.c["sinistro"]))
	# r27: a pressa não paga coroas; a sobra do turno com laudo limpo vai para o Banco de Horas
	var pressa := 0
	var limpo_frac := 1.0 - float(pago) / maxf(float(local.pedido_inicial), 1.0)
	_horas = horas_do_turno(sobrou, limpo_frac, str(local.bonus))
	var verbos: Dictionary = local.verbos()
	var mt := Jogo.calcular_metas(verbos)
	_horas_metas = int(mt["horas"])
	if Jogo.lab.has("laudo-horas"):
		# lab r27 (captura): --lab-laudo-horas=turno,metas mostra a linha do banco com valores de exemplo
		var hv := str(Jogo.lab["laudo-horas"]).split(",")
		_horas = int(hv[0])
		_horas_metas = int(hv[1]) if hv.size() > 1 else 0
	# os valores da empresa aparecem ×10; a comissão (10%) é o valor interno de sempre
	_totais.append([Txt.t("pedido_inicial"), str(emp(local.pedido_inicial)), "ok"])
	_totais.append([Txt.t("pago"), ("−%d" % emp(pago)) if pago > 0 else "0", "neg" if pago > 0 else "ok"])
	if local.artefato_entregue:
		var did := str(local.c["artefato"].get("dono_id", ""))
		var nome_a := Txt.t(local.c["artefato"]["nome"]).capitalize()
		if did != "":
			nome_a = Narrativa.t((Narrativa.d().get("artefatos_dono", {}) as Dictionary).get(did, {}).get("nome", did))
		_totais.append([Txt.t("salvado", nome_a) + (Txt.t("salvado_folha") if local.artefato_quebrado else ""), "+%d" % emp(local.extra_artefato), "pos"])
	if local.extra_perfeito > 0:
		_totais.append([Txt.t("perfeitos"), "+%d" % emp(local.extra_perfeito), "pos"])
	if local.extra_tapete != 0:
		_totais.append([Txt.t("sob_tapete"), "%d" % emp(local.extra_tapete), "neg"])
	var comissao: int = maxi(0, int(local.pedido_inicial) - pago + int(local.extra_artefato) + int(local.extra_perfeito) + int(local.extra_tapete) + pressa)
	comissao = int(round(comissao * Jogo.comissao_pct() / 10.0))   # r31 (D067): 11% e 12% do Plano de Carreira
	_tipo_carimbo = "negado" if pago == 0 else "parcial"
	if Jogo.tem("carimbo_ouro") and rest.is_empty():
		# r12 (Carimbo de Ouro): laudo limpo dobra a comissão; o carimbo é dourado
		var a_mais := int(round(comissao * (Feel.f("carimbo_ouro_mult") - 1.0)))
		_totais.append([Txt.t("carimbo_ouro"), "+%d" % emp(a_mais), "pos"])
		comissao += a_mais
		_ouro = true
	res = {"comissao": comissao, "pago": pago, "restantes": rest.size(), "pressa": pressa, "artefato": local.extra_artefato,
		"perfeito": local.extra_perfeito, "gato": gato != null, "coberto": coberto != null,
		"horas": _horas, "verbos": verbos}
	Jogo.log_lab("LAB horas turno=%d metas=%d sobrou=%.1f limpo=%.2f verbos=%s" % [_horas, _horas_metas, sobrou, limpo_frac, JSON.stringify(verbos)])
	Jogo.log_lab("LAB laudo comissao=%d pedido=%d pago=%d restantes=%d artefato=%d perfeito=%d pressa=%d" % [
		comissao, local.pedido_inicial, pago, rest.size(), local.extra_artefato, local.extra_perfeito, pressa])


# ---------- montagem (coordenadas do laudo.html) ----------
func _montar() -> void:
	UI.img("papel_laudo", Vector2(X, Y), _palco)
	UI.selo_empresa(_palco, Vector2(X + W - 24, Y + 22), 9)
	var emp := UI.txt(Txt.t("empresa").to_upper(), "Texto10Fraco", Vector2(X + 14, Y + 6), _palco)
	emp.size = Vector2(W - 56, 12)
	var t := UI.txt(Txt.t("laudo"), "Display30", Vector2(X, Y + 8), _palco)
	t.size = Vector2(W, 30)
	UI.caber_em(t, W - 56)   # r23c: o título cabe no papel, sem passar pelo brasão
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var sin := Txt.t("sin_" + str(local.c["sinistro"]))
	var seg := Narrativa.seg_nome(local.c)
	var tam: String = (Txt.lista("tam_letra") as Array)[clampi(int(local.c["dia"]), 0, 2)]
	var sb := UI.txt("%s · %s · %s %s" % [seg, sin, Txt.t("local_" + str(local.c.get("cenario", "forja"))), tam], "Texto10Fraco", Vector2(X, Y + 38), _palco)
	sb.size = Vector2(W, 12)
	sb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	for dy in [0, 3]:
		_linha_px(Vector2(X + 14, Y + 53 + dy), W - 28)
	var y := Y + 62
	_seq.append(_secao(Txt.t("ficou"), y))
	y += 14
	var max_l := 6 if _erros.is_empty() else 4
	for k in mini(_provas.size(), max_l):
		_seq.append(_linha(_provas[k], y))
		y += 17
	if _provas.size() > max_l:
		_seq.append(_secao("… +%d" % (_provas.size() - max_l), y))
		y += 14
	if _provas.is_empty():
		_seq.append(_secao(Txt.t("nenhuma_prova"), y, false))
		y += 18
	if not _erros.is_empty():
		y += 4
		_seq.append(_secao(Txt.t("erros_t"), y))
		y += 14
		for k in mini(_erros.size(), 3):
			_seq.append(_linha_erro(_erros[k], y))
			y += 17
	if _queixa != "":
		_seq.append(_secao(_queixa, y + 3, false))
		y += 20
	# totais
	y = maxi(y, Y + 214)
	_linha_px(Vector2(X + 14, y), W - 28)
	y += 5
	_y_tot = y
	for tt: Array in _totais.slice(0, 5):
		var r := Control.new()
		r.position = Vector2(X + 14, y)   # r27: linha inteira (valores ×10 têm 4–5 dígitos)
		r.size = Vector2(W - 28, 18)
		r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_palco.add_child(r)
		UI.txt(str(tt[0]), "Texto12", Vector2(0, 1), r)
		var n := UI.txt(str(tt[1]), {"neg": "Display20Cera", "pos": "Display20Ouro"}.get(tt[2], "Display20"), Vector2(0, -5), r)
		n.size = Vector2(W - 28, 20)
		n.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		r.visible = false
		_seq.append(r)
		y += 18
	var com := Control.new()
	com.position = Vector2(X + 14, Y + H - 40)
	com.size = Vector2(W - 28, 32)
	com.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_palco.add_child(com)
	UI.txt(Txt.t("comissao", [Jogo.comissao_pct()]), "Display20", Vector2(0, -2), com)   # r27: 16 px (o rótulo ganhou o "10%")
	# r27: o banco de horas aparece no laudo (nunca no HUD): sobra do turno + metas do Coach
	var hb := UI.txt(Txt.t("banco_laudo", [_horas, _horas_metas]), "Texto12", Vector2(0, 20), com)
	hb.name = "BancoHoras"
	hb.add_theme_color_override("font_color", UI.cor("frio_2"))
	_com_n = UI.txt("0", "Display40", Vector2(0, -14), com)
	_com_n.size = Vector2(W - 28, 40)
	_com_n.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	com.visible = false
	_seq.append(com)
	_cont = UI.txt(Txt.t("continuar"), "Claro12", Vector2(0, 340), _palco)
	_cont.size = Vector2(640, 14)
	_cont.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_cont.visible = false


func _linha_px(pos: Vector2, w: int) -> void:
	var r := ColorRect.new()
	r.color = UI.cor("papel_3")
	r.position = pos
	r.size = Vector2(w, 1)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_palco.add_child(r)


func _secao(texto: String, y: int, maiusc := true) -> Control:
	var l := UI.txt(texto.to_upper() if maiusc else texto, "Texto10Fraco" if maiusc else "Texto12Fraco", Vector2(X + 14, y), _palco)
	l.visible = false
	return l


func _linha(p: Array, y: int) -> Control:
	var r := Control.new()
	r.position = Vector2(X + 14, y)
	r.size = Vector2(W - 28, 16)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_palco.add_child(r)
	UI.img(str(p[0]), Vector2.ZERO, r)
	# r4: o texto nunca sai da folha: "o quê" e "· onde" em Labels que cortam com reticências
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 4)
	h.position = Vector2(20, -1)
	h.size = Vector2(W - 28 - 20 - 68, 16)   # r27: o valor da empresa tem 4 dígitos (×10)
	h.clip_contents = true
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.add_child(h)
	var o := UI.txt(str(p[1]), "Texto12", Vector2.ZERO, h)
	o.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	o.clip_text = true
	var fonte: Font = UI.tema().default_font if UI.tema().default_font != null else ThemeDB.fallback_font
	var larg := fonte.get_string_size(o.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 2
	o.custom_minimum_size.x = minf(larg, h.size.x * (0.62 if str(p[2]) != "" or str(p[4]) != "normal" else 1.0))
	var onde := str(p[2])
	match str(p[4]):
		"gato":
			onde = Txt.t("foi_gato").trim_prefix("— ")
		"coberto":
			onde = Txt.t("coberto").trim_prefix("— ")
	if str(p[4]) in ["gato", "coberto"]:
		# riscado: uma linha de 1 px sobre o nome
		o.draw.connect(func() -> void: o.draw_line(Vector2(0, o.size.y / 2 + 1), Vector2(o.size.x, o.size.y / 2 + 1), UI.cor("tinta_fraca"), 1.0))
		o.theme_type_variation = "Texto12Fraco"
	if onde != "":
		var w := UI.txt("· " + onde, "Texto12Fraco", Vector2.ZERO, h)
		w.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		w.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		w.clip_text = true
		if str(p[4]) == "gato":
			w.add_theme_color_override("font_color", UI.cor("ouro_3"))
	else:
		o.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := UI.txt(str(p[3]), "Display20Cera" if p[4] == "normal" else "Display20", Vector2(0, -5), r)
	v.size = Vector2(W - 28, 20)
	v.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	if p[4] in ["gato", "coberto"]:
		v.text = "0"
	r.visible = false
	return r


func _linha_erro(p: Array, y: int) -> Control:
	var r := _linha([p[0], p[1], "", 0, "erro"], y)
	var v := r.get_child(2) as Label
	v.theme_type_variation = "Display16Fraco"
	v.text = str(p[3])
	v.position.y = -2
	return r


# ---------- carimbo: texto display, moldura dupla, falhas de tinta ----------
func _fazer_carimbo() -> Control:
	var negado := _tipo_carimbo == "negado"
	var tinta := UI.cor("cera_2") if negado else UI.cor("frio_2")
	if _ouro:
		tinta = UI.cor("ouro_2")
	var linhas: Array = [Txt.t("carimbo_negado")] if negado else Txt.lista("carimbo_parcial")
	return UI.carimbo(linhas, "Display40" if negado else "Display20", tinta, 4 if negado else 8)


func _carimbar() -> void:
	_carimbo = _fazer_carimbo()
	_palco.add_child(_carimbo)
	# o tamanho só existe depois de entrar na árvore (tema e fonte resolvidos)
	UI.ajustar_carimbo(_carimbo)
	var cx := X + 12 + int(_carimbo.size.x / 2)
	var cy := _y_tot + 32
	_carimbo.position = Vector2(cx, cy) - (_carimbo.size / 2).round()
	_carimbo.pivot_offset = (_carimbo.size / 2).round()
	_carimbo.scale = Vector2(3, 3)


func _respingos() -> void:
	var c := _carimbo.position + _carimbo.size / 2
	var cor := UI.cor("cera_2") if _tipo_carimbo == "negado" else UI.cor("frio_2")
	var rng := RandomNumberGenerator.new()
	rng.seed = Time.get_ticks_msec() & 255
	for k in 14:
		var s := ColorRect.new()
		s.color = cor
		s.size = Vector2(2, 2)
		var ang := rng.randf() * TAU
		var dist := _carimbo.size.x / 2 + 4 + rng.randf() * 14
		s.position = (c + Vector2(cos(ang) * dist, sin(ang) * dist * 0.45)).round()
		s.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_palco.add_child(s)


## r5: o segurado reage (feliz ≥60% do pedido pago, desconfiado 20–60%, furioso <20%).
func _reacao() -> void:
	var pedido := maxf(float(local.pedido_inicial), 1.0)
	var frac := float(res["pago"]) / pedido
	var faixa := "feliz" if frac >= 0.6 else ("desconfiado" if frac >= 0.2 else "furioso")
	var rng := RandomNumberGenerator.new()
	rng.seed = int(local.c["seed"]) + 7
	var linha := Narrativa.reacao(faixa, bool(res["gato"]), rng, str(local.c.get("cenario", "")))
	if linha == "":
		return
	var id_seg: String = Narrativa.seg_id(local.c)
	var dl := Dialogo.new()
	dl.modo = "balao"
	dl.area = Rect2(6, 254, 148, 88)
	var f := Dialogo.fala(id_seg, faixa, linha)
	dl.falas = [f]
	_raiz.add_child(dl)
	Jogo.log_lab("LAB reacao %s frac=%.2f" % [faixa, frac])


func _process(delta: float) -> void:
	_t += delta
	if _tremor > 0.0:
		_tremor -= delta
		var passo := int((0.24 - _tremor) / 0.06)
		var off: Array = [Vector2(2, 2), Vector2(-2, 1), Vector2(1, -1), Vector2(-1, 0)]
		_palco.position = _palco_pos + (off[clampi(passo, 0, 3)] if _tremor > 0.0 else Vector2.ZERO)
		var cam: Camera3D = local.jog.cam
		var m := Feel.f("tremor_carimbo") * clampf(_tremor / 0.24, 0.0, 1.0)
		cam.h_offset = randf_range(-m, m)
		cam.v_offset = randf_range(-m, m)
		if _tremor <= 0.0:
			_palco.position = _palco_pos
			cam.h_offset = 0.0
			cam.v_offset = 0.0
	match _fase:
		"entra":
			var k := clampf(_t / Feel.f("laudo_entra_t"), 0.0, 1.0)
			var passos := floorf(k * 8.0) / 8.0
			_palco.position.y = _palco_pos.y + roundf(360.0 * (1.0 - passos) * (1.0 - passos))
			if k >= 1.0:
				_palco.position = _palco_pos
				_fase = "linhas"
				_t = 0.0
		"linhas":
			if _t >= Feel.f("laudo_linha"):
				_t = 0.0
				if _i < _seq.size():
					(_seq[_i] as Control).visible = true
					Som.tocar("linha", 1.0 + 0.05 * _i)
					_i += 1
				else:
					_fase = "conta"
		"conta":
			# a comissão sobe contando em 0,5 s
			var k := clampf(_t / 0.5, 0.0, 1.0)
			_com_n.text = str(int(round(int(res["comissao"]) * k)))
			if k >= 1.0 and _t > 0.68:
				_fase = "antecipa"
				_q = 0
				_carimbar()
		"antecipa":
			# escalas inteiras: 3x (2 quadros), 2x (2 quadros), 1x no impacto
			_q += 1
			if _q == 3:
				_carimbo.scale = Vector2(2, 2)
			elif _q >= 5:
				_carimbo.scale = Vector2.ONE
				_carimbo.position.y += 1
				Som.tocar("carimbo")
				_congela = Feel.f("hitstop_carimbo")
				_fase = "congela"
				Jogo.log_lab("LAB carimbo quadro=%d" % Engine.get_frames_drawn())
		"congela":
			_congela -= delta
			if _congela <= 0.0:
				_carimbo.position.y -= 1
				_tremor = 0.24
				_respingos()
				_fase = "pronto"
				_reacao()
				_t = 0.0
		"pronto":
			if _t > 0.4:
				_cont.visible = fmod(_t, 1.0) < 0.5 or _t < 0.5


func _input(event: InputEvent) -> void:
	var clicou := (event is InputEventMouseButton and (event as InputEventMouseButton).pressed) or event.is_action_pressed("confirmar")
	if not clicou:
		return
	get_viewport().set_input_as_handled()
	if _fase == "linhas":
		while _i < _seq.size():
			(_seq[_i] as Control).visible = true
			_i += 1
		_t = Feel.f("laudo_linha")
	elif _fase == "entra":
		return
	elif _fase == "pronto" and _t > 0.4:
		Jogo.fim_contrato(res)
		Jogo.depois_do_laudo()
