class_name MansaoOnda
extends Node
## r29 (CR-08, mansao-r2 §3–§4): a casa e as ondas da Mansão.
## - Ralos: a lareira (o fogo; a fornalha de sempre, `sala.boca`), a pia corrida (linha na bancada) e, no M, a boca do
##   monta-pratos no escritório (só restos; cai na pia). O que não é resto volta "à beira de quem jogou" em ≤ 2 s.
## - Onda (M): o andar de cima abre quando o térreo fica sem prova, ou no teto (85 s). Aviso de 3 s: sineta, lâmpada
##   da porta piscando, linha na tela; a porta de correr abre. Sem cordão, sem verbo na porta.
## - "Nesta ala: faltam N" ao lado do pedido e na plaquinha do quadro de campainhas.

var local: Node
var sala: Node3D
var ondas: Array = []       # [{alas: [...], teto: s}]
var onda := 1               # a onda aberta mais alta
var _aviso_t := -1.0        # quando começou o aviso (−1: sem aviso)
var _label: Label
var pia: Dictionary = {}
var monta: Dictionary = {}
var _devolvendo: Array = []
var stats := {"pia": 0, "boca": 0, "devolveu": 0, "teto": false, "abriu_t": -1.0, "cruzou": 0}


func _ready() -> void:
	sala = local.sala
	var b := Cenario._bruto("mansao")
	ondas = Cenario.atual.get("ondas", [])
	pia = b.get("pia", {})
	monta = b.get("monta_pratos", {})



func _criar_label() -> void:
	_label = Label.new()
	_label.position = Vector2(8, 46)
	_label.add_theme_font_size_override("font_size", 8)
	_label.add_theme_color_override("font_color", Color(1.0, 0.9, 0.6))
	_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.04))
	_label.add_theme_constant_override("outline_size", 4)
	local.hud.add_child(_label)
	_label.visible = not ondas.is_empty()


# ---------- alas ----------
## A ala de uma prova (as do andar de cima vêm marcadas pelo gerador com "andar").
func ala_de(p: Node) -> String:
	var d: Dictionary = p.get("d") if p.get("d") is Dictionary else {}
	if d.has("andar"):
		return str(d["andar"])
	var pm: Vector3 = p.pos_mundo() if p.has_method("pos_mundo") else (p as Node3D).global_position
	if pm.y > 2.5:
		return "galeria" if pm.x > -7.5 else "escritorio"
	return Cenario.sala_de(Cenario.atual, Vector2(pm.x, pm.z))


func onda_de_ala(ala: String) -> int:
	for i in ondas.size():
		if ((ondas[i] as Dictionary)["alas"] as Array).has(ala):
			return i + 1
	return 1


func aberta(n: int) -> bool:
	return ondas.is_empty() or onda >= n


func ala_aberta(ala: String) -> bool:
	return aberta(onda_de_ala(ala))


func faltam_abertas() -> int:
	var n := 0
	for p: Node in local.provas:
		if ala_aberta(ala_de(p)):
			n += 1
	return n


func _process(_d: float) -> void:
	if _label == null and local.hud != null:
		_criar_label()
	if not local.iniciado:
		return
	if not ondas.is_empty():
		_label.text = Txt.t("mansao_faltam", faltam_abertas())
		if sala.mansao.placa_faltam:
			sala.mansao.placa_faltam.text = str(faltam_abertas())
	if ondas.size() <= onda:
		return
	var teto := float((ondas[onda - 1] as Dictionary).get("teto", 9999.0))
	if _aviso_t < 0.0:
		var pronto := faltam_abertas() == 0
		if pronto or local.t_local >= teto:
			_aviso_t = local.t_local
			stats["teto"] = not pronto
			Som.tocar("sino", 1.6, -6.0)   # sineta sem posição, ouvida de qualquer ala
			local.hud.avisar(Txt.t("mansao_ala_liberada", Txt.t("l_sala_" + str(((ondas[onda] as Dictionary)["alas"] as Array)[0]))), Color(1.0, 0.85, 0.5), 3.0)
			Jogo.log_lab("LAB onda aviso %d motivo=%s t=%.2f faltam=%d" % [onda + 1, "teto" if not pronto else "progresso", local.t_local, faltam_abertas()])
	else:
		var k: float = local.t_local - _aviso_t
		if sala.mansao.lampada_mat:
			sala.mansao.lampada_mat.emission_energy_multiplier = 3.0 if int(k * 4.0) % 2 == 0 else 0.2
		if k >= Feel.f("relogio_aviso"):
			onda += 1
			_aviso_t = -1.0
			stats["abriu_t"] = local.t_local
			sala.mansao.abrir_porta()
			Som.tocar("clique", 0.8)
			Jogo.log_lab("LAB onda abriu %d t=%.2f" % [onda, local.t_local])


func todas_abertas() -> bool:
	return onda >= ondas.size()


# ---------- ralos ----------
## Chamado pelo local para cada objeto solto. true = tratou.
func caiu(r: Resto) -> bool:
	if r.segurado or r.no_fogo or r.engolido or _devolvendo.has(r):
		return _devolvendo.has(r)
	var p := r.global_position
	# a pia corrida: o objeto que para (ou cai) na água da bancada
	for q: Array in pia.get("rets", []):
		if p.x > float(q[0]) and p.x < float(q[2]) and p.z > float(q[1]) and p.z < float(q[3]) and p.y < float(pia.get("y", 0.86)) + 0.35 and p.y > 0.5:
			_ralo(r, "pia")
			return true
	if not monta.is_empty() and (Cenario.atual["salas"] as Dictionary).has("escritorio"):
		var bc := Cenario.v3(monta["boca_cima"])
		if p.distance_to(bc) < 0.55:
			_ralo(r, "boca")
			return true
	return false


func _ralo(r: Resto, qual: String) -> void:
	if r.tipo == "artefato":
		local.quebrar_artefato(r, 9.9)
		return
	if r.tipo != "resto" and r.tipo != "caco" and r.tipo != "tapete":
		_devolver(r)
		return
	r.engolido = true
	r.freeze = true
	r.collision_layer = 0
	r.collision_mask = 0
	local.restos_vivos.erase(r)
	stats[qual] += 1
	var saida := Cenario.v3(pia.get("saida", [-6.1, 0.95, 0.25]))
	var tw := create_tween()
	if qual == "boca":
		# cai pelo duto e sai na ponta da pia, lá embaixo
		tw.tween_property(r, "global_position", Cenario.v3(monta["boca_baixo"]), 0.6)
	tw.tween_property(r, "global_position", saida, 0.5)
	tw.tween_callback(func() -> void: r.visible = false)
	Som.tocar("arroto", local._rng.randf_range(0.9, 1.1))
	local._fez["fornalha"] = true
	Jogo.log_lab("LAB mansao %s levou %s t=%.2f" % [qual, r.d["nome"], local.t_local])
	local.fechar(r, "ralo")


## O que não é resto volta à beira de quem jogou (molhado, se for de fogo), em ≤ 2 s.
func _devolver(r: Resto) -> void:
	_devolvendo.append(r)
	r.set_meta("devolvendo", true)
	r.freeze = true
	r.visible = false
	var de: Vector3 = r.get_meta("saiu_de", r.global_position)
	get_tree().create_timer(1.2, false).timeout.connect(func() -> void:
		if not is_instance_valid(r):
			return
		r.global_position = Vector3(de.x, de.y + 0.6, de.z)
		r.visible = true
		if r.tipo == "queimar":
			r.molhar()   # r32: pingos (arte r4) no objeto de fogo que volta molhado
		r.freeze = false
		r.linear_velocity = Vector3.ZERO
		r.remove_meta("devolvendo")
		_devolvendo.erase(r)
		stats["devolveu"] += 1
		local.hud.texto_mundo(r.global_position, Txt.t("puf"), Color(0.9, 0.9, 0.9))
		Jogo.log_lab("LAB mansao devolveu %s t=%.2f" % [r.d["nome"], local.t_local]))


# ---------- robô ----------
## Onde jogar o resto na mão: a lareira, a pia ou (no andar de cima) a boca. {pe, mira}
func alvo_robo(de: Vector3) -> Dictionary:
	if de.y > 2.0 and not monta.is_empty():
		var bc := Cenario.v3(monta["boca_cima"])
		return {"pe": Vector3(bc.x + 1.0, 3.0, bc.z - 0.6), "mira": bc}
	var cands: Array = [
		{"pe": sala.boca + Vector3(0, -sala.boca.y, 1.1), "mira": sala.boca},
		{"pe": Vector3(clampf(de.x, -10.4, -8.9), 0, 1.3), "mira": Vector3(clampf(de.x, -10.4, -8.9), 0.9, 0.25)},
		{"pe": Vector3(clampf(de.x, -7.3, -6.3), 0, 1.3), "mira": Vector3(clampf(de.x, -7.3, -6.3), 0.9, 0.25)},
		{"pe": Vector3(clampf(de.x, -10.4, -8.9), 0, -0.8), "mira": Vector3(clampf(de.x, -10.4, -8.9), 0.9, 0.25)},
	]
	var melhor: Dictionary = cands[0]
	var md := INF
	for c: Dictionary in cands:
		var d := Vector2((c["pe"] as Vector3).x - de.x, (c["pe"] as Vector3).z - de.z).length()
		if de.x > -4.25 and (c["pe"] as Vector3).x < -4.25:
			d += 2.0   # atravessar a porta custa
		if d < md:
			md = d
			melhor = c
	return melhor
