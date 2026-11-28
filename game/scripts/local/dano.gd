class_name Dano
extends StaticBody3D
## Prova "dano" (consertar) — r3: ANEL DE PRECISÃO (conceito-r3-acoes.md §1 e §6).
## Cada dano tem 3–5 pregos. Mirando o dano, um anel fecha sobre o prego da vez em Feel.anel_t (0,8 s).
## Clique com o anel fechado: ±anel_perfeito = perfeito (bônus), ±anel_bom = bom. Fora disso o prego
## ENTORTA: custa +1 clique para endireitar (erro custa tempo, nunca cria prova nova).
## Martelo Leve (cláusula) dobra as janelas. A peça se endireita a cada prego batido.
## A goteira (slime) é um dano no teto com 2 pregos; enquanto aberta, pinga uma poça a cada 20 s.

var d: Dictionary
var local: Node
var valor := 0
var tipo := "dano"
var fechada := false
var t_inicio := -1.0
var anel_t := 0.0                 # s desde que o anel começou a fechar sobre o prego da vez
var perfeitos := 0
var tortos := 0                   # erros (pregos entortados) neste dano
var _pregos: Array = []           # [{"no": Node3D, "feito": bool, "torto": bool}]
var _atual := 0
var _torto := Vector3.ZERO
var _amasso := 1.0
var _base_rot := Vector3.ZERO
var _mesh: MeshInstance3D
var _mat: StandardMaterial3D
var _mat_prego: StandardMaterial3D
var _destaque := false
var _brilho := false
var _t := 0.0


func setup(dados: Dictionary, loc: Node, cor: Color) -> void:
	d = dados
	local = loc
	valor = int(d["valor"])
	tipo = str(d["tipo"])
	position = d["pos"]
	var tam: Vector3 = d["tam"]
	var n: Vector3 = d.get("normal", Vector3.UP)
	collision_layer = 1 | 2 if tipo == "dano" else 2
	collision_mask = 0
	match str(d.get("nome_base", d["nome"])):   # r32: o dano trocado (estrado, banca...) mantém o jeito do de origem
		"p_dano_prateleira":
			_base_rot = Vector3(0, rad_to_deg(atan2(n.x, n.z)), 0)
			_torto = Vector3(0, 0, 28)
		"p_dano_viga":
			_torto = Vector3(0, 0, 18)
		"p_dano_mesa":
			_torto = Vector3(14, 0, -10)
			_amasso = 0.45
		"p_dano_porta":
			_base_rot = Vector3(0, rad_to_deg(atan2(n.x, n.z)), 0)
			_torto = Vector3(0, 0, -14)
		"p_dano_gaveta":
			_torto = Vector3(0, 0, 12)
			_amasso = 0.7
		"p_dano_cofre":
			_torto = Vector3(-10, 0, 8)
		"p_goteira":
			_torto = Vector3.ZERO
		"p_dano_engrenagem":
			_base_rot = Vector3(0, rad_to_deg(atan2(n.x, n.z)), 0)
			_torto = Vector3(0, 0, 22)
		"p_dano_pa":
			_torto = Vector3(0, 18, 10)
		"p_dano_cadeira":
			_torto = Vector3(16, 0, -12)
		"p_dano_tocha", "p_dano_quadro", "p_dano_aparador", "p_dano_relogio", "p_dano_retrato":   # r31b: os da Mansão também olham para fora da parede
			_base_rot = Vector3(0, rad_to_deg(atan2(n.x, n.z)), 0)   # r24: consertos vivos; o estado estragado vem da arte
		"p_dano_armario":
			pass
	if str(d.get("sup", "chao")) not in ["chao", "teto"] and _base_rot == Vector3.ZERO and n.length() > 0.5 and absf(n.y) < 0.5:
		_base_rot = Vector3(0, rad_to_deg(atan2(n.x, n.z)), 0)   # r32 (D073): todo dano de parede olha para fora dela (a lanterna saía torta)
	if d.has("rot_y"):
		_base_rot.y = float(d["rot_y"])   # r23 (D046): o dano encostado olha para fora do suporte
	_mesh = MeshInstance3D.new()
	var cs := CollisionShape3D.new()
	if tipo == "goteira":
		var cm := CylinderMesh.new()
		cm.top_radius = tam.x * 0.5
		cm.bottom_radius = tam.x * 0.5
		cm.height = 0.04
		_mesh.mesh = cm
		var sh := CylinderShape3D.new()
		sh.radius = tam.x * 0.5
		sh.height = 0.3
		cs.shape = sh
	else:
		var bm := BoxMesh.new()
		bm.size = tam
		_mesh.mesh = bm
		var bs := BoxShape3D.new()
		bs.size = tam
		cs.shape = bs
	add_child(cs)
	_mat = StandardMaterial3D.new()
	_mat.albedo_color = cor
	_mat.emission_enabled = true
	_mat.emission = cor
	_mat.emission_energy_multiplier = 0.25
	_mesh.material_override = _mat
	add_child(_mesh)
	set_meta("prova", self)
	if d.has("modelo") and ResourceLoader.exists(str(d["modelo"])):
		_modelo(str(d["modelo"]), tam)
	else:
		_criar_pregos(int(d.get("pregos", 3)), str(d.get("face", "topo")), tam)
	_esconder_pregos()
	_aplicar(0.0)


## r37 (D075): "remova os pregos dos objetos para consertar". O anel continua: cada prego vira só um ponto
## (nó invisível) onde o anel fecha; a malha do prego (nossa e a da arte, prego_N e prego_N_c) não aparece.
func _esconder_pregos() -> void:
	for pr: Dictionary in _pregos:
		var no := pr["no"] as Node3D
		if no is MeshInstance3D:
			(no as MeshInstance3D).mesh = null
		for mi: Node in no.find_children("*", "MeshInstance3D", true, false):
			(mi as MeshInstance3D).visible = false
	for n: Node in find_children("prego_*", "Node3D", true, false):
		for mi2: Node in n.find_children("*", "MeshInstance3D", true, false):
			(mi2 as MeshInstance3D).visible = false
		if n is MeshInstance3D:
			(n as MeshInstance3D).visible = false


## r10 (lote 1 da Noct): a peça vira o GLB (pivô no centro da base; goteira: no topo) e os pregos saem
## dos nós prego_0..N. A quantidade de pregos continua a do Feel (pinada); faltando nós, os extras vão
## entre dois nós vizinhos; sobrando, os últimos ficam só de enfeite.
var _mats_modelo: Array = []


func _modelo(cam: String, tam: Vector3) -> void:
	_mesh.mesh = null
	var inst: Node3D = (load(cam) as PackedScene).instantiate()
	_mesh.add_child(inst)
	inst.position = Vector3(0, tam.y * 0.5 if tipo == "goteira" else -tam.y * 0.5, 0)
	# r32 (arte r4 do Porto): um GLB com os 2 estados como nós irmãos (estado_estragado / estado_consertado).
	# O estrago já está desenhado: a peça não entorta nem amassa; consertada, troca de estado (sem *_ok.glb)
	_estados = inst if inst.find_child("estado_estragado", true, false) != null else null
	if bool(d.get("vao", false)):
		# r39: no vão de verdade o batente e a padieira são os da parede da arte (o da peça brigava com eles)
		for nm_b: String in ["batente_0", "batente_1", "padieira", "fundo"]:
			var nb := inst.find_child(nm_b, true, false) as Node3D
			if nb:
				nb.visible = false
	# r37 (D075, "porta com z-fighting dentro da moldura"): a folha despencada da portinhola gira 13° no plano da
	# moldura e atravessava o batente; vai 6 cm para a frente, solta da moldura
	var ge := inst.find_child("giro_est", true, false) as Node3D
	if ge:
		ge.position.z += 0.9
	if _estados:
		_mostrar_estado(false)
		_torto = Vector3.ZERO
		_amasso = 1.0
	for c: Node in inst.find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		for i in mi.mesh.get_surface_count():
			var m0 := mi.mesh.surface_get_material(i)
			var m: StandardMaterial3D = (m0.duplicate() as StandardMaterial3D) if m0 is StandardMaterial3D else StandardMaterial3D.new()
			m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
			m.emission_enabled = true
			m.emission = Color(1.0, 0.6, 0.35)
			m.emission_energy_multiplier = 0.0
			mi.set_surface_override_material(i, m)
			_mats_modelo.append(m)
	_mat_prego = StandardMaterial3D.new()
	_mat_prego.albedo_color = Color(0.75, 0.75, 0.8)
	_mat_prego.metallic = 0.6
	_mat_prego.emission_enabled = true
	_mat_prego.emission = Color(1.0, 0.9, 0.5)
	_mat_prego.emission_energy_multiplier = 0.0
	var nos: Array = inst.find_children("prego_*", "Node3D", true, false).filter(func(n: Node) -> bool: return not str(n.name).contains("_c"))
	nos.sort_custom(func(a: Node, b: Node) -> bool: return str(a.name).naturalnocasecmp_to(str(b.name)) < 0)
	var n_quer := int(d.get("pregos", 3))
	for k in mini(n_quer, nos.size()):
		var no: Node3D = nos[k]
		for mi2: Node in no.find_children("*", "MeshInstance3D", true, false):
			(mi2 as MeshInstance3D).material_override = _mat_prego
			mi2.set_meta("sem_casca", true)   # r31: prego da arte (nó prego_N): sem contorno
		_pregos.append({"no": no, "feito": false, "torto": false, "pos0": no.position, "modelo": true})
	# extras: pregos nossos entre dois nós vizinhos (posição no espaço da peça)
	var malha := CylinderMesh.new()
	malha.top_radius = 0.022
	malha.bottom_radius = 0.01
	malha.height = 0.06
	var k3 := 0
	while _pregos.size() < n_quer and nos.size() >= 2:
		var a: Vector3 = inst.transform * _rel(nos[k3 % (nos.size() - 1)], inst).origin
		var b: Vector3 = inst.transform * _rel(nos[k3 % (nos.size() - 1) + 1], inst).origin
		var p := MeshInstance3D.new()
		p.mesh = malha
		p.material_override = _mat_prego
		p.set_meta("sem_casca", true)   # r31: o contorno é da peça, não dos pregos
		p.position = a.lerp(b, 0.5)
		p.rotation_degrees = Vector3(90, 0, 0) if str(d.get("face", "topo")) == "frente" else Vector3.ZERO
		_mesh.add_child(p)
		_pregos.append({"no": p, "feito": false, "torto": false, "pos0": p.position})
		k3 += 1
	if _pregos.is_empty():
		_criar_pregos(n_quer, str(d.get("face", "topo")), tam)


var _estados: Node3D = null   # r32: o GLB de 2 estados (arte r4 do Porto), se o modelo for assim


func _mostrar_estado(consertado: bool) -> void:
	var e := _estados.find_child("estado_estragado", true, false) as Node3D
	var c := _estados.find_child("estado_consertado", true, false) as Node3D
	if e:
		e.visible = not consertado
	if c:
		c.visible = consertado


## D035: consertado, a peça quebrada vira a versão inteira (*_ok.glb, mesmo pivô) com um "puf".
func _trocar_por_ok() -> void:
	if _estados:
		_mostrar_estado(true)
		rotation_degrees = _base_rot
		_mesh.scale = Vector3.ONE
		if local != null and local.has_method("puf_em"):
			local.puf_em(global_position)
		Jogo.log_lab("LAB consertado %s -> estado_consertado" % str(d.get("modelo", "")).get_file())
		if em_vao() and local != null and "portas_vao" in local:
			vento = true   # r39 (CR-10): consertada no vão, ela entra no sorteio do vento
			nome_porta = str(d.get("nome", "porta"))
			t_vento = float(local.get("t_local")) + randf_range(25.0, 40.0)
			(local.get("portas_vao") as Array).append(self)
		return
	var cam := str(d.get("modelo", ""))
	if cam == "" or not cam.ends_with(".glb"):
		return
	# prateleira_derretida.glb -> prateleira_ok.glb (a 1ª palavra do nome + _ok)
	var base := cam.get_file().get_basename()
	var ok := cam.get_base_dir().path_join(base.split("_")[0] + "_ok.glb")
	if not ResourceLoader.exists(ok):
		return
	for c: Node in _mesh.get_children():
		c.queue_free()
	_mats_modelo.clear()
	var inst: Node3D = (load(ok) as PackedScene).instantiate()
	_mesh.add_child(inst)
	var tam: Vector3 = d["tam"]
	inst.position = Vector3(0, tam.y * 0.5 if tipo == "goteira" else -tam.y * 0.5, 0)
	_mesh.scale = Vector3.ONE
	rotation_degrees = _base_rot
	# colisão do inteiro: a caixa do contorno do modelo consertado
	var ab := AABB()
	var primeiro := true
	for mi: Node in inst.find_children("*", "MeshInstance3D", true, false):
		var a := _rel(mi, self) * (mi as MeshInstance3D).get_aabb()
		ab = a if primeiro else ab.merge(a)
		primeiro = false
	for cs: Node in get_children():
		if cs is CollisionShape3D and (cs as CollisionShape3D).shape is BoxShape3D and not primeiro:
			((cs as CollisionShape3D).shape as BoxShape3D).size = ab.size
			(cs as CollisionShape3D).position = ab.get_center()
	if local != null and local.has_method("puf_em"):
		local.puf_em(global_position)
	Jogo.log_lab("LAB consertado %s -> %s" % [base, ok.get_file()])


func _rel(n: Node, ate: Node) -> Transform3D:
	var t := (n as Node3D).transform
	var p := n.get_parent()
	while p != null and p != ate:
		if p is Node3D:
			t = (p as Node3D).transform * t
		p = p.get_parent()
	return t


## Pregos: pinos escuros saindo da face, espalhados no comprimento da peça.
func _criar_pregos(n: int, face: String, tam: Vector3) -> void:
	_mat_prego = StandardMaterial3D.new()
	_mat_prego.albedo_color = Color(0.75, 0.75, 0.8)
	_mat_prego.metallic = 0.6
	_mat_prego.emission_enabled = true
	_mat_prego.emission = Color(1.0, 0.9, 0.5)
	_mat_prego.emission_energy_multiplier = 0.0
	var malha := CylinderMesh.new()
	malha.top_radius = 0.022
	malha.bottom_radius = 0.01
	malha.height = 0.09
	for k in n:
		var f := 0.5 if n == 1 else float(k) / (n - 1)
		var x := lerpf(-0.38, 0.38, f) * tam.x
		var p := MeshInstance3D.new()
		p.mesh = malha
		p.material_override = _mat_prego
		p.set_meta("sem_casca", true)   # r31: o contorno é da peça, não dos pregos
		match face:
			"frente":
				p.position = Vector3(x, lerpf(-0.3, 0.3, fmod(f * 1.7, 1.0)) * tam.y, tam.z * 0.5 + 0.03)
				p.rotation_degrees = Vector3(90, 0, 0)
			"baixo":
				p.position = Vector3(x, -tam.y * 0.5 - 0.03, lerpf(-0.25, 0.25, fmod(f * 1.3, 1.0)) * tam.z)
				p.rotation_degrees = Vector3(180, 0, 0)
			_:
				p.position = Vector3(x, tam.y * 0.5 + 0.03, lerpf(-0.25, 0.25, fmod(f * 1.3, 1.0)) * tam.z)
		_mesh.add_child(p)
		_pregos.append({"no": p, "feito": false, "torto": false, "pos0": p.position})


func verbo() -> String:
	if _atual < _pregos.size() and bool(_pregos[_atual]["torto"]):
		return "v_endireitar"
	return "v_martelar"


func pos_mundo() -> Vector3:
	return global_position


func sup() -> String:
	return str(d.get("sup", "chao"))


func destacar(on: bool) -> void:
	_destaque = on


func brilhar(on: bool) -> void:
	_brilho = on


## Ponto do prego da vez no mundo (o HUD desenha o anel aqui).
func prego_mundo() -> Vector3:
	if _atual < _pregos.size():
		return (_pregos[_atual]["no"] as Node3D).global_position
	return global_position


func prego_torto() -> bool:
	return _atual < _pregos.size() and bool(_pregos[_atual]["torto"])


func pregos_txt() -> String:
	return "%d/%d" % [_atual, _pregos.size()]


var _contorno_ant := -1
var _cascas: Array = []


func _process(delta: float) -> void:
	_t += delta
	var ct := 1 if (_destaque and not fechada) else 0   # r41 (D099): consertado, o contorno de prova some (mesmo mirado)
	if ct != _contorno_ant:
		_contorno_ant = ct
		if _cascas.is_empty():
			_cascas = Contorno.cascas(self)
		Contorno.mostrar(_cascas, _destaque)   # r30: borda dupla na peça mirada
	var e := 0.25
	if (_destaque or _brilho) and not fechada:
		e = 0.25 + 1.0 * (0.5 + 0.5 * sin(_t * TAU * Feel.f("pulso_hz")))
	if tipo == "goteira":
		e += 0.3 * sin(_t * 4.0)
	_mat.emission_energy_multiplier = e
	for m: StandardMaterial3D in _mats_modelo:
		m.emission_energy_multiplier = maxf(0.0, e - 0.25) * 0.3
	# o anel só corre enquanto o jogador mira esta peça; passou da janela boa, recomeça
	if not fechada and local.jog != null and local.jog.alvo == self:
		anel_t += delta
		if anel_t > Feel.f("anel_t") + _janela("anel_bom") + 0.1:
			anel_t = 0.0
		_mat_prego.emission_energy_multiplier = 1.2 if absf(anel_t - Feel.f("anel_t")) <= _janela("anel_bom") else 0.15
	else:
		anel_t = 0.0
		_mat_prego.emission_energy_multiplier = 0.0


func _janela(chave: String) -> float:
	return Feel.f(chave) * (Feel.f("martelo_leve_mult") if local.tem_clausula("martelo_leve") else 1.0)


func _aplicar(frac: float) -> void:
	rotation_degrees = _base_rot + _torto * (1.0 - frac)
	var sy := lerpf(_amasso, 1.0, frac)
	_mesh.scale = Vector3(1.0, sy, 1.0)
	if tipo == "goteira":
		_mesh.scale = Vector3.ONE * (1.0 - 0.6 * frac)


## Um clique de martelo no prego da vez, avaliado no instante do clique.
## Retorna {"r": "perfeito"|"bom"|"torto"|"endireitou", "fim": bool, "pos": Vector3}.
func bater(agora: float) -> Dictionary:
	if fechada or _atual >= _pregos.size():
		return {}
	if t_inicio < 0.0:
		t_inicio = agora
	var pr: Dictionary = _pregos[_atual]
	var no: Node3D = pr["no"]
	var pos := no.global_position
	if bool(pr["torto"]):
		# o +1 clique do erro: endireita, e o anel recomeça
		pr["torto"] = false
		no.rotation_degrees.z = float(pr.get("rz0", 0.0))
		anel_t = 0.0
		return {"r": "endireitou", "fim": false, "pos": pos}
	var dt := absf(anel_t - Feel.f("anel_t"))
	anel_t = 0.0
	if dt > _janela("anel_bom"):
		pr["torto"] = true
		tortos += 1
		pr["rz0"] = no.rotation_degrees.z
		no.rotation_degrees.z = float(pr["rz0"]) + 55.0
		return {"r": "torto", "fim": false, "pos": pos, "dt": dt}
	var r := "perfeito" if dt <= _janela("anel_perfeito") else "bom"
	if r == "perfeito":
		perfeitos += 1
	# r12 (Martelo Pesado) -> r25 (loja): martelo nível 1 prega 2 na martelada perfeita; nível 2, também na boa
	var desde := str(local.nv("martelo_nv", "martelo"))
	if (desde == "perfeito" and r == "perfeito") or desde == "bom":
		if _atual + 1 < _pregos.size():
			var pr2: Dictionary = _pregos[_atual + 1]
			pr2["feito"] = true
			if pr2.get("modelo", false):
				(pr2["no"] as Node3D).scale = Vector3(1, 0.45, 1)
			else:
				(pr2["no"] as Node3D).position = (pr2["pos0"] as Vector3) * Vector3(1, 0.86, 1)
			_atual += 1
	pr["feito"] = true
	var tw := create_tween()
	if pr.get("modelo", false):
		tw.tween_property(no, "scale", Vector3(1, 0.45, 1), 0.05)   # prego do modelo: afunda
	else:
		tw.tween_property(no, "position", (pr["pos0"] as Vector3) * Vector3(1, 0.86, 1), 0.05)
	_atual += 1
	var frac := float(_atual) / _pregos.size()
	var tw2 := create_tween()
	tw2.tween_method(_aplicar, float(_atual - 1) / _pregos.size(), frac, 0.06)
	return {"r": r, "fim": _atual >= _pregos.size(), "pos": pos, "dt": dt}


## r7 (bônus prego_inicial): o 1º prego já vem pregado.
func pre_pregar() -> void:
	if _pregos.size() < 2 or _atual > 0:
		return
	var pr: Dictionary = _pregos[0]
	pr["feito"] = true
	if pr.get("modelo", false):
		(pr["no"] as Node3D).scale = Vector3(1, 0.45, 1)
	else:
		(pr["no"] as Node3D).position = (pr["pos0"] as Vector3) * Vector3(1, 0.86, 1)
	_atual = 1
	_aplicar(1.0 / _pregos.size())


func n_pregos() -> int:
	return _pregos.size()


## r37 (D076): consertada, a porta da arte (nó giro_con, dobradiça à esquerda) abre e fecha no clique.
var _porta_aberta := false
var _porta_tw: Tween


func porta_operavel() -> bool:
	return fechada and _estados != null and _estados.find_child("giro_con", true, false) != null


## r39 (D082 item 4, CR-10): a porta quebrada num vão de verdade (a Mansão: cozinha → serviço). Quebrada, ela
## fica fechada no vão e tranca a passagem; consertada, abre e fecha no clique (a colisão sai com ela aberta) e
## entra na lista do vento (local.portas_vao).
var vento := false
var aberta := false
var nome_porta := ""
var t_passou := -99.0
var t_vento := 0.0


func em_vao() -> bool:
	return bool(d.get("vao", false))


func centro() -> Vector3:
	return global_position


func vento_fecha() -> void:
	if not aberta:
		return
	Som.tocar("pegar", 0.35, -12.0)
	get_tree().create_timer(0.6).timeout.connect(func() -> void:
		if aberta:
			alternar_porta()
			Som.tocar("martelo", 0.55, -4.0)
			if local != null and local.has_method("puf_em"):
				local.puf_em(global_position + Vector3(0, -0.75, 0)))


func alternar_porta() -> void:
	var g := _estados.find_child("giro_con", true, false) as Node3D if _estados else null
	if g == null:
		return
	_porta_aberta = not _porta_aberta
	aberta = _porta_aberta
	if em_vao():
		collision_layer = 0 if aberta else 1   # aberta, a passagem fica livre (a folha vai rente à parede)
	if _porta_tw and _porta_tw.is_valid():
		_porta_tw.kill()
	_porta_tw = create_tween()
	_porta_tw.tween_property(g, "rotation_degrees:y", -100.0 if _porta_aberta else 0.0, 0.45).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	Som.tocar("pegar", 0.6 if _porta_aberta else 0.5, -8.0)
	Jogo.log_lab("LAB porta %s %s" % [str(d.get("nome", "")), "abriu" if _porta_aberta else "fechou"])


func sumir() -> void:
	fechada = true
	_trocar_por_ok()
	collision_layer = 1 if tipo == "dano" else 0
	_mat.albedo_color = Color(0.35, 0.30, 0.27)
	_mat.emission_energy_multiplier = 0.0
	for m: StandardMaterial3D in _mats_modelo:
		m.emission_energy_multiplier = 0.0
	_mat_prego.emission_energy_multiplier = 0.0
	set_process(false)
	if tipo == "goteira":
		var tw := create_tween()
		tw.tween_property(_mesh, "scale", Vector3(0.01, 1, 0.01), 0.2)
