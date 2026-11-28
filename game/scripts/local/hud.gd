class_name Hud
extends CanvasLayer
## HUD de vistoria. O local informa as provas abertas; o laudo usa a mesma lista.
## Mira e instrumentos continuam a responder ao gesto que o jogador está executando.

var local: Node
var relogio: Label
var pedido: Label
var bolsa: Label
var _bolsa_box: Control
var verbo: Label
var mira: Control
var debug: Label
var aviso: Label
const Mesa := preload("res://scripts/telas/mesa_ui.gd")
var pausa: Control
var _painel_pausa: Control
var _ajustes: Control
var _acao_pausa := ""
var _tit_pedido: Label
var _tit_parte: Label
var _tit_sino: Label
var _tit_prazo: Label
var _tit_tarefas: Label
var _tarefas_numero: Label
var _tarefas_atalho: Label
const Folha := preload("res://scripts/local/folha_vistoria.gd")
var _folha: Control
var _rodape: Control
var _valores: Control
var _linhas := {}
var _expandida := false
const TAREFA_POR_TIPO := {
	"mancha": "limpar", "brasa": "limpar", "dano": "consertar", "goteira": "consertar",
	"resto": "recolher", "guardar": "guardar", "queimar": "queimar",
}
const GRUPOS_TAREFAS := ["limpar", "consertar", "recolher", "guardar", "queimar", "outros"]
var _efeitos: Control
var _bolsa_mostra := 0.0
var _bolsa_alvo := 0
var _pedido_mostra := 0.0
var _pulso := 0.0
var _seg_ant := -1
var _primeira_moeda := false
var _sem_mouse := 0.0
var _painel_antes := false
## Só pausa por "perdeu o mouse" se ele chegou a ser capturado de verdade.
## No navegador o pointer lock é assíncrono e pode falhar (Chrome recusa por ~1 s depois do ESC);
## pausar nesse caso prendia o jogador num laço de pausa (relato do dono, 22/11).
var _tinha_captura := false
var _captura_t := 0.0
var _dica_sino: Control
var _dica: Label
var _dica_box: Control
var _verbo_ic: TextureRect
var _verbo_ic2: TextureRect   # r30: o 2º ícone do grudado (mão puxando)
var _rel_box: Control
var _fase_mira := 0
var _t_mira := 0.0
const VERBO_ICONE := {"v_esfregar": "esfregar16", "v_martelar": "prego16", "v_endireitar": "prego16", "v_pegar": "cacos16",
	"v_guardar": "livro16", "v_queimar": "chama16", "v_bombear": "chama16", "v_carregar": "carro16", "v_pesado": "carro16",
	"v_esconder": "mancha16", "v_bolso": "bolso16", "v_grudado": "esfregar16"}
var _pistas: Label
var dica_texto := ""              # dica de onboarding (o local decide)
var dica_pos := Vector3.ZERO
var dica_fornalha := false        # ícone pulsando sobre a boca da fornalha
var _inicio: Control              # cartão "Clique para começar"


func _ready() -> void:
	layer = 10
	process_mode = Node.PROCESS_MODE_ALWAYS
	add_to_group("debug_ui")
	var raiz := Control.new()
	raiz.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	raiz.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(raiz)
	# palco 640x360 centrado: as peças ficam nas coordenadas do HUD.html
	var pc := UI.palco(raiz)
	_montar_ficha(raiz)
	local.provas_alteradas.connect(_atualizar_tarefas)
	Txt.mudou.connect(_traduzir_campo)
	_traduzir_campo()
	mira = Control.new()
	mira.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mira.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mira.draw.connect(_desenhar_mira)
	raiz.add_child(mira)
	_verbo_ic = TextureRect.new()
	_verbo_ic.set_anchors_preset(Control.PRESET_CENTER)
	_verbo_ic.offset_left = 14
	_verbo_ic.offset_top = 8
	_verbo_ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_verbo_ic.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	raiz.add_child(_verbo_ic)
	_verbo_ic2 = TextureRect.new()
	_verbo_ic2.set_anchors_preset(Control.PRESET_CENTER)
	_verbo_ic2.offset_left = 31
	_verbo_ic2.offset_top = 8
	_verbo_ic2.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_verbo_ic2.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	raiz.add_child(_verbo_ic2)
	verbo = UI.label("", 10, Color.WHITE, HORIZONTAL_ALIGNMENT_CENTER)
	verbo.visible = false   # o protótipo mostra só o ícone; o nome do verbo fica para a dica
	verbo.set_anchors_preset(Control.PRESET_CENTER)
	verbo.offset_left = -80
	verbo.offset_right = 80
	verbo.offset_top = 12
	verbo.offset_bottom = 28
	verbo.add_theme_color_override("font_outline_color", Color.BLACK)
	verbo.add_theme_constant_override("outline_size", 4)
	raiz.add_child(verbo)
	aviso = UI.label("", 14, UI.OURO, HORIZONTAL_ALIGNMENT_CENTER)
	aviso.add_theme_font_override("font", Folha.TITULO)
	aviso.set_anchors_preset(Control.PRESET_CENTER)
	aviso.offset_left = -150
	aviso.offset_right = 150
	aviso.offset_top = -70
	aviso.offset_bottom = -50
	aviso.add_theme_color_override("font_outline_color", Color.BLACK)
	aviso.add_theme_constant_override("outline_size", 4)
	raiz.add_child(aviso)
	# "E tocar o sino", discreto, no canto de baixo
	var sh := HBoxContainer.new()
	sh.add_theme_constant_override("separation", 3)
	sh.position = Vector2(6, 341)
	sh.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var tecla := PanelContainer.new()
	tecla.theme_type_variation = "Preco"
	var letra := UI.txt("E", "Texto10")
	letra.add_theme_font_override("font", Folha.MAQUINA)
	tecla.add_child(letra)
	sh.add_child(tecla)
	_tit_sino = UI.txt(Txt.t("sino_curto"), "Claro10")
	_tit_sino.add_theme_font_override("font", Folha.TITULO)
	sh.add_child(_tit_sino)
	sh.modulate.a = 0.8
	sh.visible = false
	pc.add_child(sh)
	_dica_sino = sh
	# dica contextual: papel com o ícone do mouse, logo abaixo da mira
	var db := PanelContainer.new()
	db.theme_type_variation = "Dica"
	db.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var dh := HBoxContainer.new()
	dh.add_theme_constant_override("separation", 4)
	dh.add_child(UI.img("mouse16"))
	_dica = UI.txt("", "Texto12")
	_dica.add_theme_font_override("font", Folha.TITULO)
	dh.add_child(_dica)
	db.add_child(dh)
	db.visible = false
	pc.add_child(db)
	_dica_box = db
	_efeitos = Control.new()
	_efeitos.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_efeitos.mouse_filter = Control.MOUSE_FILTER_IGNORE
	raiz.add_child(_efeitos)
	debug = UI.label("", 9, Color(0.6, 1, 0.6))
	debug.position = Vector2(10, 60)
	debug.visible = false
	raiz.add_child(debug)
	_montar_pausa()
	_aquecer_glifos()
	_montar_inicio()


func _montar_inicio() -> void:
	_inicio = ColorRect.new()
	(_inicio as ColorRect).color = UI.cor("contorno") * Color(1, 1, 1, 0.66)
	_inicio.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_inicio)
	var cc := UI.centro(_inicio)
	var v := VBoxContainer.new()
	cc.add_child(v)
	# r4: o capítulo (nome vem de res://dados/capitulos.json)
	var cap := UI.txt(Jogo.capitulo_txt(), "Claro20Ouro")
	cap.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(cap)
	var com := UI.txt(Txt.t("comecar"), "Claro30")
	com.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(com)
	var c: Dictionary = local.c
	v.add_child(UI.label("%s · %s %d · %s" % [Txt.t("sin_" + str(c["sinistro"])), Txt.t("pedido"), int(c["pedido"]) * Jogo.EMPRESA_X, UI.mmss(c["tempo"])], 12, UI.PAPEL, HORIZONTAL_ALIGNMENT_CENTER))
	for rotulo: Label in v.get_children():
		rotulo.add_theme_font_override("font", Folha.TITULO)
	_inicio.visible = not local.iniciado


var _estilos := {}


func _moeda_estilo(r: int) -> StyleBoxFlat:
	if _estilos.has(r):
		return _estilos[r]
	_estilos[r] = _moeda_estilo_novo(r)
	return _estilos[r]


## Glifos dos números flutuantes rasterizados no carregamento (fonte com contorno, tamanhos 14 e 16).
func _aquecer_glifos() -> void:
	for tam in [14, 16]:
		var l := UI.label("0123456789-+♪" + Txt.t("perfeito") + Txt.t("puf"), tam, Color(1, 1, 1, 0.01))
		l.add_theme_color_override("font_outline_color", Color.BLACK)
		l.add_theme_constant_override("outline_size", 4)
		l.position = Vector2(2, 2)  # na tela (glifo só rasteriza ao desenhar), quase invisível
		add_child(l)
		get_tree().create_timer(0.3).timeout.connect(l.queue_free)


func _moeda_estilo_novo(r: int) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = UI.OURO
	s.border_color = Color(0.6, 0.4, 0.05)
	s.set_border_width_all(1)
	s.set_corner_radius_all(r)
	return s


func atualizar_pistas() -> void:
	if _pistas == null:
		return
	_pistas.text = Txt.t("pistas_hud", Jogo.pistas.size())
	_pistas.visible = bool(Feel.FEEL.get("pistas_na_fase", false)) and (Jogo.pistas.size() > 0 or str(local.c.get("pista", "")) != "")


func alternar_debug() -> void:
	debug.visible = not debug.visible


## r12 (Balde): quantos restos estão no balde (fora o da mão).
var _balde_l: Label


func balde(n: int) -> void:
	if _balde_l == null:
		var p := UI.papel9(Rect2(8, 300, 92, 20), "papel9", self)
		UI.img("balde", Vector2(-4, -12), p)
		_balde_l = UI.txt("", "Display16", Vector2(22, -2), p)
		_balde_l.add_theme_font_override("font", Folha.TITULO)
	_balde_l.get_parent().visible = n > 0
	_balde_l.text = Txt.t("balde_n", [n + 1, int(local.nv("balde_cap_nv", "balde"))])


## O canhoto registra o trabalho e o extrato. O prazo fica acima da mira.
func _montar_ficha(raiz: Control) -> void:
	_folha = Folha.new()
	_folha.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_folha.position = Vector2(7, 6)
	_folha.size = Vector2(177, 110)
	raiz.add_child(_folha)
	var selo := UI.img("brasao", Vector2(9, 4), _folha)
	selo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	selo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	selo.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	selo.size = Vector2(20, 22)
	_tit_tarefas = Folha.texto(_folha, Rect2(32, 2, 136, 26), Folha.LETRA, 18, Folha.LAPIS)
	_tit_tarefas.rotation = deg_to_rad(-1.4)
	_rel_box = Mesa.bloco(raiz, Rect2(), Color.TRANSPARENT)
	_rel_box.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_rel_box.offset_left = -50
	_rel_box.offset_right = 50
	_rel_box.offset_top = 3
	_rel_box.offset_bottom = 48
	_rel_box.draw.connect(Folha.desenhar_prazo.bind(_rel_box))
	_tit_prazo = Folha.texto(_rel_box, Rect2(4, 1, 92, 12), Folha.TITULO, 10, Folha.VINHO)
	_tit_prazo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	relogio = Folha.texto(_rel_box, Rect2(2, 9, 96, 35), Folha.MAQUINA, 28)
	relogio.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_pistas = Folha.texto(raiz, Rect2(9, 130, 200, 14), Folha.TITULO, 11, Color.WHITE)
	for grupo: String in GRUPOS_TAREFAS:
		var linha := Mesa.bloco(_folha, Rect2(10, 34, 157, 14), Color.TRANSPARENT)
		var nome := Folha.texto(linha, Rect2(10, -1, 52, 17), Folha.LETRA, 12, Folha.LAPIS)
		var trilho := Mesa.bloco(linha, Rect2(62, 5, 55, 6), Color.TRANSPARENT)
		var barra := Folha.Hachura.new()
		barra.linha = _linhas.size()
		barra.color = Color.TRANSPARENT
		barra.mouse_filter = Control.MOUSE_FILTER_IGNORE
		trilho.add_child(barra)
		barra.size = trilho.size
		var percentual := Folha.texto(linha, Rect2(118, -3, 39, 20), Folha.LETRA, 17, Folha.LAPIS)
		percentual.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		linha.draw.connect(Folha.desenhar_linha.bind(linha, barra))
		_linhas[grupo] = {"raiz": linha, "nome": nome, "barra": barra, "percentual": percentual}
	_rodape = Mesa.bloco(_folha, Rect2(10, 93, 157, 16), Color.TRANSPARENT)
	Mesa.bloco(_rodape, Rect2(0, 0, 157, 0.65), Folha.REGUA)
	_tarefas_numero = Folha.texto(_rodape, Rect2(0, 1, 81, 14), Folha.MAQUINA, 9)
	_tarefas_atalho = Folha.texto(_rodape, Rect2(81, 1, 76, 14), Folha.TITULO, 9, Folha.VINHO)
	_tarefas_atalho.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_valores = Mesa.bloco(_rodape, Rect2(0, 16, 157, 28), Color.TRANSPARENT)
	_tit_pedido = Folha.texto(_valores, Rect2(0, 0, 87, 13), Folha.TITULO, 10)
	pedido = Folha.texto(_valores, Rect2(94, 0, 63, 13), Folha.MAQUINA, 10)
	pedido.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_tit_parte = Folha.texto(_valores, Rect2(0, 13, 87, 13), Folha.TITULO, 10)
	_bolsa_box = Mesa.bloco(_valores, Rect2(94, 13, 63, 13), Color.TRANSPARENT)
	_bolsa_box.pivot_offset = Vector2(61, 6)
	bolsa = Folha.texto(_bolsa_box, Rect2(0, 0, 63, 13), Folha.MAQUINA, 10, Folha.VINHO)
	bolsa.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT


func _traduzir_campo() -> void:
	_tit_pedido.text = Txt.t("hud_a_indenizar")
	_tit_parte.text = Txt.t("hud_comissao")
	_tit_prazo.text = Txt.t("hud_prazo")
	_tit_tarefas.text = Txt.t("hud_trabalho_feito")
	for grupo: String in GRUPOS_TAREFAS:
		_linhas[grupo].nome.text = Txt.t("hud_cat_" + grupo)
	_atualizar_tarefas()
	atualizar_pistas()


func _atualizar_tarefas() -> void:
	var abertas := {}
	var concluidas := {}
	for prova: Node in local.provas:
		var grupo: String = TAREFA_POR_TIPO.get(prova.tipo, "outros")
		abertas[grupo] = int(abertas.get(grupo, 0)) + 1
	for prova: Dictionary in local.fechadas:
		var grupo: String = TAREFA_POR_TIPO.get(prova.tipo, "outros")
		concluidas[grupo] = int(concluidas.get(grupo, 0)) + 1
	var y := 33
	for grupo: String in GRUPOS_TAREFAS:
		var linha: Dictionary = _linhas[grupo]
		var faltam := int(abertas.get(grupo, 0))
		var feitas := int(concluidas.get(grupo, 0))
		var total := faltam + feitas
		linha.raiz.visible = total > 0
		if total == 0:
			continue
		linha.raiz.position.y = y
		var fracao := float(feitas) / total
		var porcento := roundi(100.0 * fracao)
		if faltam > 0 and faltam < total:
			porcento = clampi(porcento, 1, 99)
		linha.percentual.text = "%d%%" % porcento
		linha.barra.size.x = linha.barra.get_parent().size.x * fracao
		linha.barra.queue_redraw()
		linha.raiz.queue_redraw()
		y += 16
	_rodape.position.y = y + 2
	_tarefas_numero.text = Txt.t("hud_abertas", local.provas.size()) if not local.provas.is_empty() else Txt.t("hud_em_dia")
	_tarefas_atalho.text = Txt.t("hud_recolher_lista" if _expandida else "hud_detalhes")
	_valores.visible = _expandida
	_folha.size.y = _rodape.position.y + (48 if _expandida else 18)
	_folha.queue_redraw()
	_pistas.position.y = _folha.position.y + _folha.size.y + 3


func iniciar(pedido_ini: int) -> void:
	_pedido_mostra = pedido_ini
	pedido.text = str(pedido_ini * Jogo.EMPRESA_X)   # r27: o pedido é dinheiro da empresa (×10); a sua parte é a comissão
	bolsa.text = "0"


func _process(delta: float) -> void:
	if local == null:
		return
	var real := delta / maxf(Engine.time_scale, 0.0001)
	# relógio
	var t: float = local.tempo
	var rt := UI.mmss(t)
	if relogio.text != rt:
		relogio.text = rt
	var final: bool = t <= Feel.f("alerta_final") and not local.acabou
	if final:
		_pulso += real
		var s := 1.0 + 0.12 * maxf(0.0, cos(_pulso * TAU))   # 1 Hz
		_rel_box.position.y = 3.0 + (1.0 if s > 1.1 else 0.0)   # tique de 2 px (escala inteira)
		relogio.add_theme_color_override("font_color", Folha.VINHO)
		var seg := int(ceil(t))
		if seg != _seg_ant and not get_tree().paused:
			_seg_ant = seg
			Som.tocar("tique")
	else:
		_rel_box.position.y = 3.0
		relogio.add_theme_color_override("font_color", Color("#22586b") if local.cha_rest > 0.0 else Folha.TINTA)
	# verbo sob a mira
	var j: Jogador = local.jog
	var vb := ""
	if j.estado == "esfregando":
		vb = "v_esfregar"
	elif j.alvo != null and is_instance_valid(j.alvo):
		vb = str(j.alvo.verbo())
	verbo.text = Txt.t(vb) if vb != "" else ""
	_verbo_ic.texture = _com_borda(VERBO_ICONE.get(vb, "esfregar16")) if vb != "" and j.estado != "esfregando" else null
	_verbo_ic2.texture = _com_borda("puxar16") if vb == "v_grudado" and j.estado != "esfregando" else null   # r30: esfrega ou arranca
	_t_mira += real
	if _t_mira > 0.25:
		_t_mira = 0.0
		_fase_mira ^= 1
	mira.queue_redraw()
	_inicio.visible = not local.iniciado
	_dica_sino.visible = local.iniciado and not local.acabou and (final or local.pedido_atual <= local.pedido_inicial * 0.5)
	_dica_box.visible = dica_texto != "" and not local.acabou
	if _dica_box.visible:
		_dica.text = dica_texto
		_dica_box.reset_size()
		_dica_box.position = Vector2(320 - int(_dica_box.size.x / 2), 222)
	# F1 (LabTune): o painel de ajuste precisa do mouse solto, sem cair na pausa
	var tune := get_node_or_null("/root/LabTune")
	var painel_aberto: bool = tune != null and tune.get("_panel") != null and (tune.get("_panel") as Control).visible
	if painel_aberto != _painel_antes:
		_painel_antes = painel_aberto
		if Jogo.lab.is_empty() and not local.acabou and not pausa.visible:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if painel_aberto else Input.MOUSE_MODE_CAPTURED
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_captura_t += real
		if _captura_t > 1.0:
			_tinha_captura = true
	else:
		_captura_t = 0.0
	if painel_aberto:
		_sem_mouse = 0.0
	elif _tinha_captura and Jogo.lab.is_empty() and local.iniciado and not local.acabou and not pausa.visible and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		_sem_mouse += real
		if _sem_mouse > 0.4:
			pausar("perdeu_mouse")
	else:
		_sem_mouse = 0.0
	if debug.visible:
		debug.text = "FPS %d\nestado %s\nvel %.2f m/s\npos %s\nprovas %d\nseed %d\narremessos %d entalados %d\nt %.1f" % [
			Engine.get_frames_per_second(), j.estado, Vector2(j.velocity.x, j.velocity.z).length(),
			str(j.global_position.snapped(Vector3.ONE * 0.01)), local.provas.size(), local.c["seed"],
			local.arremessos, local.entalados, local.t_local]


var _bordas := {}


## r30: o ícone do verbo com 1 px de borda escura (no sol do Porto o martelo sumia no banco claro).
func _com_borda(nome: String) -> Texture2D:
	if _bordas.has(nome):
		return _bordas[nome]
	var t := UI.spr(nome)
	if t == null:
		return null
	var src := t.get_image()
	if src == null:
		return t
	src = src.duplicate()
	if src.is_compressed():
		src.decompress()
	src.convert(Image.FORMAT_RGBA8)
	var w := src.get_width()
	var h := src.get_height()
	var out := Image.create(w + 2, h + 2, false, Image.FORMAT_RGBA8)
	var escuro := Color(0.07, 0.04, 0.09, 1.0)
	for y in h:
		for x in w:
			if src.get_pixel(x, y).a > 0.5:
				for dy in [-1, 0, 1]:
					for dx in [-1, 0, 1]:
						out.set_pixel(x + 1 + dx, y + 1 + dy, escuro)
	for y2 in h:
		for x2 in w:
			var c := src.get_pixel(x2, y2)
			if c.a > 0.5:
				out.set_pixel(x2 + 1, y2 + 1, c)
	var it := ImageTexture.create_from_image(out)
	_bordas[nome] = it
	return it


func _desenhar_mira() -> void:
	var j: Jogador = local.jog
	var c := mira.size * 0.5
	if j.estado == "esfregando" or j.estado == "travado":
		return   # r12a: esfregando, quem aparece é o esfregão 3D na mancha (nada de cursor 2D)
	# r3: anel de precisão sobre o prego da vez
	if is_instance_valid(j.alvo) and j.alvo is Dano and not (j.alvo as Dano).fechada:
		var dn := j.alvo as Dano
		var pp := tela(dn.prego_mundo())
		var ralvo := Feel.f("anel_ralvo")
		if dn.prego_torto():
			mira.draw_line(pp + Vector2(-7, -7), pp + Vector2(7, 7), Color(1, 0.3, 0.25), 2.5)
			mira.draw_line(pp + Vector2(-7, 7), pp + Vector2(7, -7), Color(1, 0.3, 0.25), 2.5)
		else:
			var T := Feel.f("anel_t")
			var f := clampf(dn.anel_t / T, 0.0, 1.0)
			var r_anel := lerpf(Feel.f("anel_r0"), ralvo, f)
			var dt := absf(dn.anel_t - T)
			var cor_a := Color(1, 1, 1, 0.85)
			if dt <= Feel.f("anel_perfeito"):
				cor_a = UI.OURO
			elif dt <= Feel.f("anel_bom"):
				cor_a = Color(0.5, 1.0, 0.5)
			mira.draw_arc(pp, ralvo, 0, TAU, 24, Color(1, 1, 1, 0.5), 1.5)
			mira.draw_arc(pp, r_anel, 0, TAU, 32, cor_a, 2.5)
		mira.draw_string(mira.get_theme_default_font(), pp + Vector2(-10, 22), dn.pregos_txt(), HORIZONTAL_ALIGNMENT_CENTER, 20, 9, Color(1, 1, 1, 0.8))
	# r3: barra de queima sobre a boca da fornalha
	if local.queimando != null and is_instance_valid(local.queimando):
		# abaixo da boca (a dica fica em cima)
		var b2 := tela(local._boca_fogo) + Vector2(-42, 22)
		mira.draw_rect(Rect2(b2, Vector2(84, 10)), Color(0, 0, 0, 0.75))
		mira.draw_rect(Rect2(b2 + Vector2(2, 2), Vector2(80 * local.queimando.queima, 6)), Color(1.0, 0.5, 0.1))
		var parado: bool = local.t_local - local._ult_bomba > Feel.f("fole_pausa")
		mira.draw_rect(Rect2(b2, Vector2(84, 10)), Color(1, 0.3, 0.2) if parado else Color(1, 0.8, 0.4), false, 1.5)
	_desenhar_destino()
	if dica_fornalha:
		var b := tela(local.sala.boca)
		var pul := 0.5 + 0.5 * sin(Time.get_ticks_msec() / 1000.0 * TAU * 2.0)
		var co := Color(1.0, 0.6, 0.2)
		mira.draw_arc(b, 12.0 + 6.0 * pul, 0, TAU, 24, co, 2.0)
		mira.draw_line(b + Vector2(0, -36 - 4 * pul), b + Vector2(0, -20), co, 2.0)
		mira.draw_line(b + Vector2(-6, -26), b + Vector2(0, -20), co, 2.0)
		mira.draw_line(b + Vector2(6, -26), b + Vector2(0, -20), co, 2.0)
	var k := UI.cor("contorno")
	var w := UI.cor("creme")
	var o := (c - Vector2(20, 20)).floor()
	if j.alvo == null:
		mira.draw_rect(Rect2(o + Vector2(18, 18), Vector2(5, 5)), k)
		mira.draw_rect(Rect2(o + Vector2(19, 19), Vector2(3, 3)), w)
	else:
		var a := 10 if _fase_mira else 11   # pulsa 1 px
		for sxy: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(-1, 1), Vector2(1, 1)]:
			var cx := 20 + sxy.x * a
			var cy := 20 + sxy.y * a
			var hx := cx if sxy.x < 0 else cx - 4
			var vy := cy if sxy.y < 0 else cy - 4
			mira.draw_rect(Rect2(o + Vector2(hx - 1, cy - 1), Vector2(7, 4)), k)
			mira.draw_rect(Rect2(o + Vector2(cx - 1, vy - 1), Vector2(4, 7)), k)
			mira.draw_rect(Rect2(o + Vector2(hx, cy), Vector2(5, 2)), w)
			mira.draw_rect(Rect2(o + Vector2(cx, vy), Vector2(2, 5)), w)
		mira.draw_rect(Rect2(o + Vector2(19, 19), Vector2(3, 3)), k)
		mira.draw_rect(Rect2(o + Vector2(20, 20), Vector2(1, 1)), w)
	var p := j.progresso_sino()
	if p > 0.0:
		mira.draw_arc(c, 14, -PI / 2, -PI / 2 + TAU * minf(p, 1.0), 24, UI.OURO, 3.0)
	var pc := j.progresso_cha()
	if pc > 0.0:
		mira.draw_arc(c, 18, -PI / 2, -PI / 2 + TAU * minf(pc, 1.0), 24, Color(0.6, 0.85, 1.0), 2.0)


## r4 (guardar): seta para o lugar do objeto na mão. Na tela: seta que quica sobre o lugar, com o ícone
## da classe; fora da tela ou atrás: seta na borda apontando para lá.
const ICONE_CLASSE := {"livro": "livro16", "ferramenta": "prego16", "panela": "chama16", "pote": "livro16"}


func _desenhar_destino() -> void:
	var dest: Vector3 = local.slot_destino()
	if dest == Vector3.INF:
		return
	var cam: Camera3D = local.jog.cam
	var tam := mira.size
	var ouro := UI.cor("ouro_1")
	var k := UI.cor("contorno")
	var ic := UI.spr(ICONE_CLASSE.get(local.classe_segurada(), "livro16"))
	var quica := 3.0 * absf(sin(Time.get_ticks_msec() / 1000.0 * TAU * 1.5))
	var atras := cam.is_position_behind(dest)
	var p := cam.unproject_position(dest)
	var margem := 26.0
	var dentro := not atras and p.x > margem and p.x < tam.x - margem and p.y > margem and p.y < tam.y - margem
	if dentro:
		var topo := (p + Vector2(0, -22 - quica)).round()
		mira.draw_colored_polygon(PackedVector2Array([topo + Vector2(-6, 0), topo + Vector2(6, 0), topo + Vector2(0, 8)]), k)
		mira.draw_colored_polygon(PackedVector2Array([topo + Vector2(-4, 1), topo + Vector2(4, 1), topo + Vector2(0, 6)]), ouro)
		mira.draw_texture(ic, (topo + Vector2(-8, -18)).round())
		mira.draw_arc(p.round(), 9.0 + quica, 0, TAU, 20, ouro, 1.5)
		return
	var c := tam / 2
	var dirv := (p - c)
	if atras:
		dirv = -dirv
	if dirv.length() < 1.0:
		dirv = Vector2(0, -1)
	dirv = dirv.normalized()
	# ponto na borda (retângulo com margem)
	var ex := (tam.x / 2 - margem) / maxf(absf(dirv.x), 0.001)
	var ey := (tam.y / 2 - margem) / maxf(absf(dirv.y), 0.001)
	var bp := (c + dirv * minf(ex, ey)).round()
	var n := Vector2(-dirv.y, dirv.x)
	var ponta := bp + dirv * (16 + quica)
	mira.draw_colored_polygon(PackedVector2Array([ponta, bp + n * 12, bp - n * 12]), k)
	mira.draw_colored_polygon(PackedVector2Array([ponta - dirv * 3, bp + n * 8 + dirv * 2, bp - n * 8 + dirv * 2]), ouro)
	# ícone da classe num papel atrás da seta
	var pi := (bp - dirv * 18 - Vector2(10, 10)).round()
	mira.draw_rect(Rect2(pi, Vector2(20, 20)), k)
	mira.draw_rect(Rect2(pi + Vector2.ONE, Vector2(18, 18)), UI.cor("papel"))
	mira.draw_texture(ic, pi + Vector2(2, 2))


# ---------- moedas e números ----------

func tela(p: Vector3) -> Vector2:
	var cam: Camera3D = local.jog.cam
	if cam.is_position_behind(p):
		return mira.size * 0.5
	return cam.unproject_position(p)


## Prova fechada: "-NN" sobe do lugar, o pedido diminui com tique, 3–8 moedas voam em arco até a bolsa.
func ganho(pos: Vector3, valor: int, novo_pedido: int, nova_bolsa: int, cor_txt := Color(1.0, 0.45, 0.4), prefixo := "-") -> void:
	if Jogo.lab.has("dbg-sem-hud"):
		return
	var p := tela(pos)
	texto(p, "%s%d" % [prefixo, valor], cor_txt)
	_tween_pedido(novo_pedido)
	var n := clampi(3 + valor / 8, 3, 8)
	_bolsa_alvo = nova_bolsa
	var destino: Control = _bolsa_box if _expandida else _tarefas_numero
	var fim := destino.get_global_rect().get_center()
	var origem := p
	if prefixo == "-":
		origem = pedido.get_global_rect().get_center()  # o valor sai do pedido e vai para a sua parte
	for k in n:
		var m := UI.img("moeda16")
		m.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var ini := origem + Vector2(randf_range(-10, 10), randf_range(-6, 6))
		m.position = ini
		_efeitos.add_child(m)
		var ctrl := (ini + fim) * 0.5 + Vector2(randf_range(-40, 40), 70.0 if prefixo == "-" else -90.0)
		var tw := create_tween()
		tw.tween_interval(k * Feel.f("moedas_escalona"))
		tw.tween_method(_arco.bind(m, ini, ctrl, fim), 0.0, 1.0, Feel.f("moedas_voo")).set_ease(Tween.EASE_IN)
		tw.tween_callback(_moeda_chegou.bind(m))


func _arco(t: float, m: Control, ini: Vector2, ctrl: Vector2, fim: Vector2) -> void:
	m.position = ini.lerp(ctrl, t).lerp(ctrl.lerp(fim, t), t)


func _set_bolsa(v: float) -> void:
	_bolsa_mostra = v
	bolsa.text = str(maxi(0, int(round(v))))  # a sua parte nunca mostra negativo


func _set_pedido(v: float) -> void:
	_pedido_mostra = v
	pedido.text = str(maxi(0, int(round(v))) * Jogo.EMPRESA_X)


func _moeda_chegou(m: Control) -> void:
	m.queue_free()
	Som.moeda()
	if not _primeira_moeda:
		_primeira_moeda = true
		print("LAB primeira_moeda_na_bolsa t=%.2f" % local.t_local)
	var s := Feel.f("bolsa_pulo")
	var tw := create_tween()
	tw.tween_property(_bolsa_box, "scale", Vector2(s, s), Feel.f("bolsa_pulo_t") * 0.3)
	tw.tween_property(_bolsa_box, "scale", Vector2.ONE, Feel.f("bolsa_pulo_t") * 0.7)
	var tb := create_tween()
	tb.tween_method(_set_bolsa, _bolsa_mostra, float(_bolsa_alvo), Feel.f("bolsa_conta"))


## O segurado aumentou o pedido (prova que cresce) e a bolsa encolhe.
func perda(pos: Vector3, valor: int, novo_pedido: int, nova_bolsa: int) -> void:
	texto(tela(pos), "+%d" % valor, Color(1.0, 0.2, 0.2))
	_tween_pedido(novo_pedido)
	_bolsa_alvo = nova_bolsa
	var tb := create_tween()
	tb.tween_method(_set_bolsa, _bolsa_mostra, float(nova_bolsa), Feel.f("bolsa_conta"))
	bolsa.add_theme_color_override("font_color", UI.cor("cera_2"))
	var tc := create_tween()
	tc.tween_interval(0.4)
	tc.tween_callback(bolsa.remove_theme_color_override.bind("font_color"))


func _tween_pedido(alvo: int) -> void:
	Som.tocar("tique_pedido")
	var tw := create_tween()
	tw.tween_method(_set_pedido, _pedido_mostra, float(alvo), 0.3)


func texto(p: Vector2, s: String, cor: Color, tam := 16) -> void:
	# número que voa: display com contorno de 1 px (HUD.html .voa)
	var l := UI.txt(s, "Voa20Cera" if tam >= 16 else "Voa16Claro")
	l.add_theme_font_override("font", Folha.TITULO)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_color_override("font_color", cor)
	l.size = Vector2(80, 20)
	l.position = p - Vector2(40, 10)
	_efeitos.add_child(l)
	var tw := create_tween()
	tw.tween_property(l, "position:y", l.position.y - 34.0, 0.8).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(l, "modulate:a", 0.0, 0.8).set_delay(0.35)
	tw.tween_callback(l.queue_free)


func texto_mundo(pos: Vector3, s: String, cor: Color) -> void:
	texto(tela(pos), s, cor, 14)


func avisar(s: String, cor := UI.OURO, dur := 1.2) -> void:
	aviso.text = s
	aviso.add_theme_color_override("font_color", cor)
	aviso.modulate.a = 1.0
	var tw := create_tween()
	tw.tween_interval(dur)
	tw.tween_property(aviso, "modulate:a", 0.0, 0.3)


# ---------- pausa ----------

func _montar_pausa() -> void:
	pausa = ColorRect.new()
	(pausa as ColorRect).color = Color(0.02, 0.03, 0.06, 0.85)
	pausa.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	pausa.hide()
	add_child(pausa)


func _pagina_pausa() -> void:
	if is_instance_valid(_painel_pausa):
		_painel_pausa.hide()
		_painel_pausa.queue_free()
	_painel_pausa = UI.palco(pausa)
	var papel := Mesa.folha(_painel_pausa, Rect2(151, 33, 338, 294))
	Mesa.texto(papel, Txt.t("pausa"), Rect2(17, 12, 307, 31), 24, UI.cor("tinta"))
	Mesa.bloco(papel, Rect2(17, 52, 304, 1), UI.cor("tinta"))
	if _acao_pausa.is_empty():
		Mesa.texto(papel, Txt.t("local_"+str(local.c["cenario"])) + " / "+UI.mmss(local.tempo), Rect2(17, 56, 304, 23), 8, UI.cor("tinta_fraca"))
		var continuar := Mesa.botao(papel, Txt.t("continuar"), Rect2(16, 88, 306, 34), _despausar, true)
		Mesa.botao(papel, Txt.t("nav_ajustes"), Rect2(16, 129, 306, 32), _abrir_ajustes)
		Mesa.botao(papel, Txt.t("nav_reiniciar"), Rect2(16, 169, 306, 32), _confirmar.bind("reiniciar"))
		Mesa.botao(papel, Txt.t("nav_titulo"), Rect2(16, 227, 306, 32), _confirmar.bind("titulo"))
		continuar.grab_focus()
	else:
		Mesa.texto(papel, Txt.t("nav_reinicio_aviso" if _acao_pausa == "reiniciar" else "nav_saida_aviso"), Rect2(17, 70, 304, 79), 8, UI.cor("tinta"), true)
		var cancelar := Mesa.botao(papel, Txt.t("nav_cancelar"), Rect2(16, 170, 306, 34), _confirmar.bind(""))
		Mesa.botao(papel, Txt.t("nav_concluir"), Rect2(16, 214, 306, 34), _executar, true)
		cancelar.grab_focus()


func _confirmar(acao: String) -> void:
	_acao_pausa = acao
	_pagina_pausa()


func _executar() -> void:
	if _acao_pausa == "titulo":
		Jogo.salvar()
		Jogo.ir("titulo")
	else:
		Jogo.ir("local")


func _abrir_ajustes() -> void:
	if is_instance_valid(_ajustes):
		return
	_painel_pausa.hide()
	_ajustes = load("res://scripts/telas/configuracoes.gd").new()
	_ajustes.connect("fechada", _fechar_ajustes)
	pausa.add_child(_ajustes)


func _fechar_ajustes() -> void:
	if is_instance_valid(_ajustes) and not _ajustes.is_queued_for_deletion():
		_ajustes.queue_free()
	_ajustes = null
	local.jog.cam.fov = Jogo.fov
	local.dicas = Jogo.modo_ajuda or Jogo.run_contratos == 0
	_tit_sino.text = Txt.t("sino_curto")
	atualizar_pistas()
	_pagina_pausa()

func pausar(motivo: String = "?") -> void:
	if local.acabou:
		return
	_expandida = false
	_atualizar_tarefas()
	pausa.visible = true
	_acao_pausa = ""
	_pagina_pausa()
	_tinha_captura = false
	_captura_t = 0.0
	_sem_mouse = 0.0
	get_tree().paused = true
	print("PAUSA on t=%.2f motivo=%s cap=%.2f" % [local.t_local, motivo, _captura_t])
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	Som.chiado(0.0)


func _despausar() -> void:
	pausa.visible = false
	get_tree().paused = false
	print("PAUSA off t=%.2f" % local.t_local)
	Jogo.salvar()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _input(event: InputEvent) -> void:
	if local == null or local.acabou or is_instance_valid(_ajustes):
		return
	if not local.iniciado:
		if event is InputEventMouseButton and (event as InputEventMouseButton).pressed:
			# o pointer lock do navegador exige um gesto: o clique captura e o relógio começa
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			_inicio.visible = false
			local.comecar()
			get_viewport().set_input_as_handled()
		return
	if not pausa.visible and event.is_action_pressed("tarefas"):
		_expandida = not _expandida
		_atualizar_tarefas()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("pausa"):
		if pausa.visible and not _acao_pausa.is_empty():
			_confirmar("")
		elif pausa.visible:
			_despausar()
		else:
			pausar("tecla")
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("restart"):
		get_viewport().set_input_as_handled()
		if not pausa.visible:
			pausar("reiniciar")
		_confirmar("reiniciar")
	elif not pausa.visible and event is InputEventMouseButton and (event as InputEventMouseButton).pressed \
			and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED and Jogo.lab.is_empty():
		# clique recaptura o mouse (a 1ª entrada no navegador precisa de um gesto)
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		get_viewport().set_input_as_handled()
