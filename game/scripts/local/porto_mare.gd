class_name PortoMare
extends Node
## r28 (CR-07, conceito/porto-r2.md §3–§4): a maré e o "devolvido ao remetente".
## Ciclo fixo de 40 s (Feel.mare_ciclo), 20 de cheia e 20 de baixa, começando na cheia. A regra é booleana
## (vira no instante em que o nível cruza o patamar); a imagem é contínua (o nível nunca para).
## Cheia: qualquer borda leva o resto. Baixa: só o canal e a vala levam; o resto na lama volta ao remetente na virada.
## O mar só leva restos: o resto devolve em 3 s ao ponto de devolução mais perto de onde saiu da mão (molhado).

var local: Node
var sala: Node3D
var _cheia_ant := true
var _aviso_feito := -1
var lama: Array = []            # restos parados na lama (voltam na virada para a cheia)
var devolvendo: Array = []      # objetos a caminho do ponto de devolução
var _ocupacao := {}             # ponto (índice) -> quantos lugares ocupados
var grade_aberta := true        # M: a grade da varanda nasce emperrada (dano); consertada, abre
var stats := {"levou": 0, "lama": 0, "devolveu": 0, "virou": 0}


func _ready() -> void:
	sala = local.sala
	for p: Node in local.provas:
		if p is Dano and str(p.d["nome"]) == "p_dano_grade_varanda":
			grade_aberta = false


# ---------- o relógio da maré ----------
var t_forcado := -1.0   # lab: relógio da maré fixo (testes de virada)


func t() -> float:
	if t_forcado >= 0.0:
		return t_forcado
	return float(local.t_local) + float(Jogo.lab.get("mare-t0", "0"))


func ciclo() -> float:
	return Feel.f("mare_ciclo")


func cheia(tt := -1.0) -> bool:
	var x := t() if tt < 0.0 else tt
	return fposmod(x, ciclo()) < ciclo() * 0.5


## Fração da fase atual (0 no começo, 1 na virada).
func frac_fase() -> float:
	var meia := ciclo() * 0.5
	return fposmod(t(), meia) / meia


func para_virada() -> float:
	return ciclo() * 0.5 * (1.0 - frac_fase())


## Nível da água: cheia de −1,0 a −0,3 e volta; baixa de −1,0 a −1,9 e volta (o patamar é −1,0).
func nivel() -> float:
	var pat := Feel.f("mare_y_patamar")
	var s := sin(PI * frac_fase())
	return pat + (Feel.f("mare_y_cheia") - pat) * s if cheia() else pat - (pat - Feel.f("mare_y_baixa")) * s


func _process(_d: float) -> void:
	if sala.porto == null:
		return
	var ch := cheia()
	sala.porto.passo(t(), nivel(), ch, frac_fase())
	# aviso de 3 s: o sino da boia (2 curtas = vai encher; 1 longa = vai vazar)
	var n_fase := int(floor(t() / (ciclo() * 0.5)))
	if para_virada() <= Feel.f("mare_aviso") and _aviso_feito != n_fase and local.iniciado:
		_aviso_feito = n_fase
		if ch:
			Som.tocar("sino", 0.7)
		else:
			Som.tocar("sino", 1.3)
			get_tree().create_timer(0.35).timeout.connect(func() -> void: Som.tocar("sino", 1.3))
		Jogo.log_lab("LAB mare aviso %s em %.1f s t=%.2f" % ["vaza" if ch else "enche", para_virada(), local.t_local])
	if ch != _cheia_ant:
		_cheia_ant = ch
		stats["virou"] += 1
		Jogo.log_lab("LAB mare virou %s t=%.2f nivel=%.2f" % ["cheia" if ch else "baixa", local.t_local, nivel()])
		if ch:
			# a enchente varre para o remetente o que ficou na lama
			for r: Resto in lama.duplicate():
				lama.erase(r)
				if is_instance_valid(r):
					r.remove_meta("lama")
					devolver(r, false)


# ---------- onde caiu ----------
func cen() -> Dictionary:
	return sala.cen


## Está na água ou na lama (abaixo do piso, além da linha da costa)?
func no_mar(p: Vector3) -> bool:
	var m: Dictionary = cen().get("mare", {})
	return p.z < float(m.get("borda_z", -3.0)) + 0.05 and p.y < Cenario.chao_y(cen(), p.x, p.z) - 0.4


## No canal ou na vala (sempre com água)?
func no_fundo(p: Vector3) -> bool:
	var m: Dictionary = cen().get("mare", {})
	if p.z < float(m.get("canal_z", -10.5)):
		return true
	var v: Array = m.get("vala", [-0.6, -10.5, 0.6, -7.0])
	return p.x > float(v[0]) and p.x < float(v[2]) and p.z > float(v[1]) and p.z < float(v[3])


## Chamado pelo local para cada objeto solto que está no mar. true = tratou (o local pula o resto do passo).
func caiu(r: Resto) -> bool:
	if r.segurado or r.no_fogo or r.engolido or devolvendo.has(r) or r.has_meta("lama"):
		return r.has_meta("lama") or devolvendo.has(r)
	var p := r.global_position
	if not no_mar(p):
		return false
	var lixo := r.tipo == "resto" or r.tipo == "caco" or r.tipo == "tapete"
	if not lixo:
		if r.tipo == "artefato":
			_artefato_ao_mar(r)
		else:
			devolver(r, r.tipo == "queimar")
		return true
	var fundo := no_fundo(p) or p.y < Feel.f("mare_y_patamar") - 0.25
	if fundo or (cheia() and p.y < nivel() + 0.15):
		_levar(r)
		return true
	if not cheia() and (r.parado_t > 0.15 or p.y < Feel.f("mare_y_patamar") + 0.2):
		# baixa: o resto fica na lama, à vista; volta ao remetente na virada
		r.set_meta("lama", true)
		r.freeze = true
		r.linear_velocity = Vector3.ZERO
		lama.append(r)
		stats["lama"] += 1
		Som.tocar("puf", 0.6, -8.0)
		Jogo.log_lab("LAB mare lama %s t=%.2f fase=baixa" % [r.d["nome"], local.t_local])
		return true
	return true   # ainda caindo sobre o baixio: decide no toque


func _levar(r: Resto) -> void:
	r.engolido = true
	r.freeze = true
	r.collision_layer = 0
	r.collision_mask = 0
	local.restos_vivos.erase(r)
	stats["levou"] += 1
	local._particulas(r.global_position + Vector3(0, 0.1, 0), Color(0.85, 0.9, 0.9), 10, 1.8)
	Som.tocar("arroto", local._rng.randf_range(0.8, 1.0))
	local._fez["fornalha"] = true
	var tw := create_tween()
	tw.tween_property(r, "global_position", r.global_position + Vector3(0, -0.8, 0), 0.6)
	tw.tween_callback(func() -> void: r.visible = false)
	Jogo.log_lab("LAB mare levou %s t=%.2f fase=%s" % [r.d["nome"], local.t_local, "cheia" if cheia() else "baixa"])
	local.fechar(r, "ralo")


# ---------- devolvido ao remetente ----------
## Ponto de devolução mais perto de onde o objeto saiu da mão.
func ponto_de(r: Resto) -> int:
	var de: Vector3 = r.get_meta("saiu_de", r.global_position)
	var pts: Array = cen().get("devolucao", [])
	var melhor := 0
	var md := INF
	for i in pts.size():
		var d := Vector2(float(pts[i][0]) - de.x, float(pts[i][1]) - de.z).length()
		if d < md:
			md = d
			melhor = i
	return melhor


func pos_ponto(i: int, lugar: int) -> Vector3:
	var pt: Array = (cen().get("devolucao", []) as Array)[i]
	var x := float(pt[0]) + (-0.3 if lugar % 2 == 0 else 0.3)
	var z := float(pt[1]) + (-0.3 if lugar < 2 else 0.3)
	return Vector3(x, Cenario.chao_y(cen(), x, z) + 0.35, z)


func devolver(r: Resto, molhar: bool) -> void:
	devolvendo.append(r)
	r.set_meta("devolvendo", true)
	r.freeze = true
	r.collision_layer = 0
	r.visible = false
	local._particulas(r.global_position + Vector3(0, 0.1, 0), Color(0.85, 0.9, 0.9), 8, 1.5)
	Som.tocar("puf", 0.7, -6.0)
	var i := ponto_de(r)
	Jogo.log_lab("LAB mare devolve %s tipo=%s ponto=%d molhado=%s t=%.2f" % [r.d["nome"], r.tipo, i, molhar, local.t_local])
	get_tree().create_timer(Feel.f("devolucao_t"), false).timeout.connect(func() -> void:
		if not is_instance_valid(r):
			return
		var lug := int(_ocupacao.get(i, 0)) % 4
		_ocupacao[i] = int(_ocupacao.get(i, 0)) + 1
		r.global_position = pos_ponto(i, lug)
		r.linear_velocity = Vector3.ZERO
		r.visible = true
		r.collision_layer = 4
		r.collision_mask = 1 | 4 | 32
		r.freeze = false
		r.engolido = false
		r.sleeping = false
		if molhar:
			r.set_meta("molhado", true)   # fogo molhado pede o dobro de bombadas
			r.molhar()   # r32: a versão molhada da arte (ou pingos)
			local.hud.texto_mundo(r.global_position + Vector3(0, 0.4, 0), Txt.t("molhado"), Color(0.7, 0.85, 1.0))
		devolvendo.erase(r)
		r.remove_meta("devolvendo")
		stats["devolveu"] += 1
		local.hud.texto_mundo(r.global_position + Vector3(0, 0.7, 0), Txt.t("devolvido"), Color(1.0, 0.6, 0.5))
		Jogo.log_lab("LAB mare devolveu %s em %s t=%.2f" % [r.d["nome"], r.global_position, local.t_local]))


## O salvado na água quebra (metade do valor) e os cacos voltam ao mesmo ponto de onde saiu.
func _artefato_ao_mar(r: Resto) -> void:
	var i := ponto_de(r)
	r.global_position = pos_ponto(i, 0)
	Jogo.log_lab("LAB mare salvado quebrou e voltou ao ponto %d t=%.2f" % [i, local.t_local])
	var antes: Array = local.restos_vivos.duplicate()
	local.quebrar_artefato(r, 9.9)
	for c: Node in local.restos_vivos:
		if not antes.has(c) and c is Resto:
			(c as Resto).linear_velocity = Vector3.ZERO   # os cacos ficam no ponto (não espirram de volta para o mar)
			(c as Resto).set_meta("saiu_de", r.get_meta("saiu_de", r.global_position))


## Multiplicador de bombadas do breu: na cheia o dobro (pés na água); molhado, o dobro.
func mult_fogo(r: Resto) -> float:
	var m := 1.0
	if cheia():
		m *= Feel.f("submerso_mult")
	if r != null and r.has_meta("molhado"):
		m *= Feel.f("molhado_mult")
	return m


## A maresia (abaixo da linha da cheia) sai na metade da velocidade na cheia.
func mult_esfregar(pos: Vector3) -> float:
	if not cheia():
		return 1.0
	for q: Array in (cen().get("mare", {}) as Dictionary).get("submerso", []):
		if pos.x >= float(q[0]) and pos.x <= float(q[2]) and pos.z >= float(q[1]) and pos.z <= float(q[3]):
			return 1.0 / Feel.f("submerso_mult")
	return 1.0


func abrir_grade(dn: Node3D) -> void:
	grade_aberta = true
	sala.porto.abrir_grade(dn)
	Jogo.log_lab("LAB porto grade aberta t=%.2f" % local.t_local)


# ---------- robô ----------
## Onde jogar o resto que está na mão (lab_point "fornalha" no Porto): {pe: Vector3, mira: Vector3}.
func alvo_robo(de: Vector3) -> Dictionary:
	var cands: Array = []
	if cheia():
		cands.append({"pe": Vector3(clampf(de.x, -8.0, -4.1), 0, -4.45), "dir": Vector3(0, 0, -1), "ok": grade_aberta})
		cands.append({"pe": Vector3(0, -0.55, -6.2), "dir": Vector3(0, 0, -1), "ok": true})
		if (cen()["salas"] as Dictionary).has("cais"):
			cands.append({"pe": Vector3(clampf(de.x, 2.6, 17.4), 0, -2.45), "dir": Vector3(0, 0, -1), "ok": true})
	else:
		cands.append({"pe": Vector3(clampf(de.x, -8.0, -4.1), 0, -4.45), "dir": Vector3(0, 0, -1), "ok": grade_aberta})
		cands.append({"pe": Vector3(0, -0.55, -6.2), "dir": Vector3(0, 0, -1), "ok": true})
	var melhor: Dictionary = {}
	var md := INF
	for c: Dictionary in cands:
		if not bool(c["ok"]):
			continue
		var d := Vector2((c["pe"] as Vector3).x - de.x, (c["pe"] as Vector3).z - de.z).length()
		if d < md:
			md = d
			melhor = c
	var pe: Vector3 = melhor["pe"]
	# mira um pouco acima do horizonte: o arremesso reto (9 m/s) cai a ~6,5 m
	var mira := pe + (melhor["dir"] as Vector3) * 5.0 + Vector3(0, 2.1, 0)
	return {"pe": pe, "mira": mira}
