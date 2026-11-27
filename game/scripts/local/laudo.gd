class_name Laudo
extends CanvasLayer
## Tela 4 — Laudo do Fiscal (UI r1, D020): porte do laudo.html, sobre o local congelado e escurecido.
## Folha de papel com o título, as provas que ficaram (ícone · o quê · onde · valor), os erros com a causa,
## a queixa do segurado, os totais, a COMISSÃO contando e o carimbo (NEGADO ou PAGO PARCIAL) que bate em
## escalas inteiras (3x, 2x, 1x) com hitstop (Feel.hitstop_carimbo), tremor de 2 px e respingos de tinta.
## Cálculo (GDD §3, CR-01): comissão = pedido − pago + artefato + perfeitos + tapete + pressa (mínimo 0).

const Mesa := preload("res://scripts/telas/mesa_ui.gd")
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
var _cont: Button
var _com_n: Label
var _carimbo: Control
var _reacao_l: Label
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
	_totais.append([Txt.t("pago"), str(emp(pago)), "ok"])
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
	_tipo_carimbo = "negado" if pago == 0 else ("integral" if pago >= int(local.pedido_inicial) else "parcial")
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
	Mesa.cabecalho(_palco, Txt.t("laudo"), Txt.t("local_"+str(local.c.get("cenario", "forja"))))
	var ficha := Mesa.folha(_palco, Rect2(14, 43, 375, 250))
	Mesa.texto(ficha, Narrativa.seg_nome(local.c), Rect2(10, 7, 351, 22), 16, UI.cor("tinta"))
	Mesa.texto(ficha, Txt.t("ficou"), Rect2(10, 33, 351, 17), 8, UI.cor("tinta_fraca"))
	var scroll := ScrollContainer.new()
	scroll.position = Vector2(9, 55)
	scroll.size = Vector2(354, 137)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	ficha.add_child(scroll)
	var lista := VBoxContainer.new()
	lista.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lista.add_theme_constant_override("separation", 5)
	scroll.add_child(lista)
	for p: Array in _provas:
		var lugar := str(p[2])
		if p[4] == "gato":
			lugar = Txt.t("foi_gato")
		elif p[4] == "coberto":
			lugar = Txt.t("coberto")
		_registro(lista, str(p[1]), lugar, "0" if p[4] in ["gato", "coberto"] else str(p[3]))
	if _provas.is_empty():
		_registro(lista, Txt.t("nenhuma_prova"), "", "")
	if not _erros.is_empty():
		_registro(lista, Txt.t("erros_t"), "", "")
		for p: Array in _erros:
			_registro(lista, str(p[1]), str(p[2]), str(p[3]))
	if _queixa != "":
		_registro(lista, _queixa, "", "")
	scroll.hide()
	_seq.append(scroll)
	var conta := Mesa.folha(_palco, Rect2(399, 43, 227, 250))
	Mesa.texto(conta, Txt.t("nav_liquidacao"), Rect2(9, 7, 183, 24), 8, UI.cor("tinta_fraca"))
	UI.selo_empresa(conta, Vector2(204, 16), 9)
	var y := 37
	for tt: Array in _totais:
		var linha := Control.new()
		linha.position = Vector2(10, y)
		linha.size = Vector2(208, 17)
		linha.mouse_filter = Control.MOUSE_FILTER_IGNORE
		conta.add_child(linha)
		var l := Mesa.texto(linha, str(tt[0]), Rect2(0, 0, 147, 17), 8, UI.cor("tinta"))
		l.clip_text = true
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		l.tooltip_text = str(tt[0])
		l.mouse_filter = Control.MOUSE_FILTER_PASS
		var valor := Mesa.texto(linha, str(tt[1]), Rect2(146, 0, 62, 17), 8, UI.cor("cera_2") if tt[2] == "neg" else UI.cor("tinta"))
		valor.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		linha.hide()
		_seq.append(linha)
		y += 18
	Mesa.bloco(conta, Rect2(10, 168, 207, 1), UI.cor("tinta"))
	Mesa.texto(conta, Txt.t("comissao", [Jogo.comissao_pct()]), Rect2(10, 175, 206, 16), 8, UI.cor("tinta"))
	_com_n = Mesa.texto(conta, "0", Rect2(10, 191, 206, 24), 16, UI.cor("tinta"))
	Mesa.texto(conta, Txt.t("banco_laudo", [_horas, _horas_metas]), Rect2(10, 217, 208, 30), 8, UI.cor("tinta"), true).name = "BancoHoras"
	_reacao_l = Mesa.texto(_palco, "", Rect2(16, 297, 375, 54), 8, UI.cor("creme"), true)
	_cont = Mesa.botao(_palco, Txt.t("nav_laudo"), Rect2(399, 313, 227, 30), _protocolar, true)
	_cont.hide()


func _registro(lista: VBoxContainer, nome: String, onde: String, valor: String) -> void:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 7)
	lista.add_child(h)
	var texto := UI.label(nome + ("  /  "+onde if onde != "" else ""), 8, UI.cor("tinta"))
	texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	texto.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(texto)
	var n := UI.label(valor, 8, UI.cor("tinta"), HORIZONTAL_ALIGNMENT_RIGHT)
	n.custom_minimum_size.x = 55
	h.add_child(n)

# ---------- carimbo: texto display, moldura dupla, falhas de tinta ----------
func _fazer_carimbo() -> Control:
	var negado := _tipo_carimbo == "negado"
	var tinta := UI.cor("cera_2") if negado else UI.cor("frio_2")
	if _ouro:
		tinta = UI.cor("ouro_2")
	var linhas: Array = [Txt.t("carimbo_negado")] if negado else Txt.lista("carimbo_" + _tipo_carimbo)
	return UI.carimbo(linhas, "Display40" if negado else "Display20", tinta, 4 if negado else 8)


func _carimbar() -> void:
	_carimbo = _fazer_carimbo()
	_palco.add_child(_carimbo)
	# o tamanho só existe depois de entrar na árvore (tema e fonte resolvidos)
	UI.ajustar_carimbo(_carimbo)
	_carimbo.position = Vector2(28, 263 - _carimbo.size.y / 2).round()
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
	_reacao_l.text = Narrativa.seg_nome(local.c) + "  /  " + linha.replace("{","").replace("}","")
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
			if _t > 0.4 and not _cont.visible:
				_cont.show()
				_cont.grab_focus()


func _input(event: InputEvent) -> void:
	if _fase == "pronto":
		if event.is_action_pressed("confirmar") and _cont.visible:
			get_viewport().set_input_as_handled()
			_protocolar()
		return
	var clicou := (event is InputEventMouseButton and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT and (event as InputEventMouseButton).pressed) or event.is_action_pressed("confirmar")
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

func _protocolar() -> void:
	if _fase != "pronto" or not _cont.visible:
		return
	_fase = "protocolado"
	_cont.disabled = true
	Jogo.fim_contrato(res)
	Jogo.depois_do_laudo()
