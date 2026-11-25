class_name Resto
extends RigidBody3D
## Prova "resto" (jogar fora), o artefato (pesado, vai para a carroça) e o tapete (nó Tapete Enrolável).
## Física de verdade; a mão segue um ponto com mola criticamente amortecida (Feel.pegar_t, segurar_dist).

var d: Dictionary
var local: Node
var valor := 0
var tipo := "resto"        # resto | artefato | tapete | guardar | queimar | caco
var classe := ""           # guardar: livro | ferramenta | panela | pote
var no_fogo := false       # queimar: está na boca da fornalha
var queima := 0.0          # queimar: barra 0..1 (fica guardada se a prova cai do fogo)
var _vel_ant := Vector3.ZERO
var _vn := 0.0   # r20: componente normal do último impacto (a quebra do artefato usa só ela)
var _t_pegou := -10.0
var fechada := false
var t_inicio := -1.0
var segurado := false
var voando := 0.0          # janela da ajuda de mira depois de um arremesso
var parado_t := 0.0
var engolido := false
var usado := false         # tapete já escondeu algo

var _mesh: MeshInstance3D
var _mat: StandardMaterial3D
var _mats: Array = []      # materiais com emissão (destaque)
var _destaque := false
var _brilho := false
var _t := 0.0


func setup(dados: Dictionary, loc: Node, cor: Color, tp := "resto") -> void:
	d = dados
	local = loc
	tipo = tp
	valor = int(d.get("valor", 0))
	position = d["pos"]
	rotation.y = float(d.get("rot", 0.0))
	collision_layer = 4
	collision_mask = 1 | 4 | 32   # r18: 32 = a rampa da escada do moinho
	continuous_cd = true
	contact_monitor = tp == "artefato"
	max_contacts_reported = 4
	classe = str(d.get("classe", ""))
	can_sleep = true
	var tam: Vector3 = d["tam"]
	var forma: String = d.get("forma", "caixa")
	var cs := CollisionShape3D.new()
	_mesh = MeshInstance3D.new()
	match forma:
		"capsula":
			var sh := CapsuleShape3D.new()
			sh.radius = tam.x * 0.5
			sh.height = maxf(tam.y, tam.x)
			cs.shape = sh
			var m := CapsuleMesh.new()
			m.radius = sh.radius
			m.height = sh.height
			_mesh.mesh = m
		"bolha":
			var sh2 := SphereShape3D.new()
			sh2.radius = tam.x * 0.5
			cs.shape = sh2
			var m2 := SphereMesh.new()
			m2.radius = tam.x * 0.5
			m2.height = tam.y
			_mesh.mesh = m2
		"cilindro":
			var shc := CylinderShape3D.new()
			shc.radius = tam.x * 0.5
			shc.height = tam.y
			cs.shape = shc
			var mc := CylinderMesh.new()
			mc.top_radius = tam.x * 0.5
			mc.bottom_radius = tam.x * 0.45
			mc.height = tam.y
			_mesh.mesh = mc
		"modelo", "gosma":
			var sh4 := BoxShape3D.new()
			sh4.size = tam
			cs.shape = sh4
		_:
			var sh3 := BoxShape3D.new()
			sh3.size = tam
			cs.shape = sh3
			var m3 := BoxMesh.new()
			m3.size = tam
			_mesh.mesh = m3
	if forma == "capsula" and tipo == "artefato":
		_mesh.rotation_degrees.z = 90
		cs.rotation_degrees.z = 90
	add_child(cs)
	_mat = StandardMaterial3D.new()
	_mat.albedo_color = cor
	_mat.emission_enabled = true
	_mat.emission = cor
	_mat.emission_energy_multiplier = 0.25
	_mat.roughness = 0.8
	if tipo == "artefato":
		_mat.metallic = 0.6
		_mat.roughness = 0.35
	if forma == "gosma":
		_mesh.free()  # nó órfão: a arte r05 substitui a malha
		_mesh = null
		_mats = _visual_glb("res://assets/modelos/gosma_pedaco.glb", cor, tam)
	elif forma == "modelo":
		# r9: objeto de guardar da Noct (pivô no centro da base; a caixa de colisão tem o tamanho real)
		_mesh.free()
		_mesh = null
		var cam := str(d["modelo"])
		if not cam.begins_with("res://"):
			cam = "res://assets/modelos/guardar/%s.glb" % cam
		_mats = _visual_glb(cam, Color(0.35, 0.35, 0.35), tam)
	else:
		_mesh.material_override = _mat
		add_child(_mesh)
		_mats = [_mat]
	mass = 1.0
	if tipo == "artefato":
		mass = 8.0
	elif tam.x > 0.6:
		mass = 2.0
	angular_damp = 1.0
	set_meta("prova", self)
	if tipo == "artefato":
		body_entered.connect(_bateu)


func verbo() -> String:
	if no_fogo:
		return "v_bombear"
	if tipo == "artefato":
		return "v_carregar"
	if tipo == "guardar":
		return "v_guardar"
	if tipo == "pista":
		return "v_bolso"
	if tipo == "queimar":
		return "v_queimar"
	if tipo == "tapete":
		return "v_esconder"
	return "v_pegar"


func pos_mundo() -> Vector3:
	return global_position


func sup() -> String:
	return "chao"


func destacar(on: bool) -> void:
	_destaque = on


func brilhar(on: bool) -> void:
	_brilho = on


func _process(delta: float) -> void:
	_t += delta
	var e := 0.25
	if _destaque or _brilho or segurado:
		e = 0.25 + 1.0 * (0.5 + 0.5 * sin(_t * TAU * Feel.f("pulso_hz")))
	for m: StandardMaterial3D in _mats:
		m.emission_energy_multiplier = e


## Visual de arte (GLB importado) centrado no corpo; devolve os materiais com emissão para o destaque.
func _visual_glb(caminho: String, cor: Color, tam: Vector3) -> Array:
	var mats: Array = []
	var ps: PackedScene = load(caminho)
	if ps == null:
		push_error("ASSET faltando: " + caminho)
		return mats
	var inst: Node3D = ps.instantiate()
	add_child(inst)
	inst.position = Vector3(0, -tam.y * 0.5, 0)
	for c: Node in inst.find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		for i in mi.mesh.get_surface_count():
			var m0 := mi.mesh.surface_get_material(i)
			var m: StandardMaterial3D = (m0.duplicate() as StandardMaterial3D) if m0 is StandardMaterial3D else StandardMaterial3D.new()
			m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
			m.emission_enabled = true
			m.emission = cor
			m.emission_energy_multiplier = 0.25
			mi.set_surface_override_material(i, m)
			mats.append(m)
	return mats


func pegar() -> void:
	freeze = false
	_t_pegou = local.t_local
	segurado = true
	gravity_scale = 0.0
	linear_damp = 0.0
	angular_damp = 8.0
	sleeping = false
	parado_t = 0.0
	if t_inicio < 0.0:
		t_inicio = local.t_local


func soltar(vel: Vector3) -> void:
	segurado = false
	gravity_scale = 1.0
	angular_damp = 1.0
	linear_velocity = vel
	if vel.length() > 2.0:
		voando = 1.5


## Mola criticamente amortecida até o ponto da mão (chamado pelo jogador a cada passo de física).
func seguir(alvo: Vector3, delta: float) -> void:
	var k := 3.0 / maxf(Feel.f("pegar_t"), 0.01)
	var teto := 25.0
	if tipo == "artefato":
		# pesado: segue mais devagar; girar rápido perto da parede ainda bate acima de 3,5 m/s
		k = 3.0 / maxf(Feel.f("artefato_seguir_t"), 0.01)
		teto = Feel.f("artefato_seguir_max")
	var v := (alvo - global_position) * k
	if v.length() > teto:
		v = v.normalized() * teto
	linear_velocity = v
	angular_velocity = angular_velocity.lerp(Vector3.ZERO, minf(1.0, delta * 10.0))


## Artefato: bater ou cair acima de Feel.artefato_quebra quebra (vira cacos, metade do valor).
func _bateu(_corpo: Node) -> void:
	if engolido or fechada:
		return
	if _corpo != null and _corpo.is_in_group("carroca"):
		return   # r9: encostar na carroça (o destino) não quebra
	if local.t_local - _t_pegou < Feel.f("artefato_carencia"):
		return   # acabou de pegar: o tranco de tirar do lugar não conta
	var v := _vn if (_vn > 0.0 or segurado) else _vel_ant.length()   # r20: raspar na parede curva não quebra; bater de frente, sim (r21d: segurado, só a velocidade do jogador)
	var limite := Feel.f("artefato_quebra") * (Feel.f("carrinho_quebra_mult") if local.tem_no("carrinho") else 1.0)
	if v > limite:
		if local.luva > 0:
			# r7 (bônus luva_1): a primeira batida forte não quebra
			local.luva -= 1
			Som.tocar("martelo", 0.7, -6.0)
			Jogo.log_lab("LAB luva segurou v=%.2f restam=%d" % [v, local.luva])
			return
		Jogo.log_lab("LAB quebra detalhe pos=%s vel_ant=%s vn=%.2f corpo=%s camada=%s segurado=%s jog_v=%s" % [global_position, _vel_ant, _vn,
			_corpo.name if _corpo else "-", (_corpo as CollisionObject3D).collision_layer if _corpo is CollisionObject3D else -1, segurado,
			local.jog.velocity if local.jog else Vector3.ZERO])
		local.quebrar_artefato(self, v)


## r20 (teste de laboratório): zera a carência de "acabou de pegar".
func t_pegou_zero() -> void:
	_t_pegou = -99.0


func _integrate_forces(st: PhysicsDirectBodyState3D) -> void:
	if tipo != "artefato" or st.get_contact_count() == 0:
		return
	var vn := 0.0
	if segurado:
		# r21d (regra nova da quebra): segurado, conta só a velocidade do JOGADOR na direção do contato;
		# o empurrão da mola não conta, e a mola não empurra mais o artefato para dentro do que ele toca
		var vj: Vector3 = local.jog.velocity if local and local.jog else Vector3.ZERO
		var v := st.linear_velocity
		for i in st.get_contact_count():
			var u := st.get_contact_local_position(i) - st.transform.origin
			if u.length() < 0.001:
				continue
			u = u.normalized()
			vn = maxf(vn, vj.dot(u))
			var d := v.dot(u)
			if d > 0.0:
				v -= u * d
		st.linear_velocity = v
	else:
		for i in st.get_contact_count():
			vn = maxf(vn, absf(_vel_ant.dot(st.get_contact_local_normal(i))))
	_vn = vn


func _physics_process(delta: float) -> void:
	_vel_ant = linear_velocity
	if engolido or no_fogo:
		return
	if voando > 0.0:
		voando -= delta
	if segurado:
		parado_t = 0.0
		return
	if linear_velocity.length() < 0.08:
		parado_t += delta
	else:
		parado_t = 0.0
	if tipo != "pista" and parado_t > Feel.f("entalar_t") and not lugar_valido():
		local.puf(self)
		parado_t = 0.0


## No chão (dentro, ou do lado de fora perto da carroça).
func lugar_valido() -> bool:
	var p := global_position
	if tipo == "artefato" and bool(d.get("no_barril", false)):
		var b: Vector3 = Sala.MODELOS["barril"][0]
		if Vector2(p.x - b.x, p.z - b.z).length() < 0.6:
			return true   # o "tesouro roubado" mora em cima do barril
	if not (Cenario.atual.get("pocos", []) as Array).is_empty():
		# r20 (Torre): vale no piso de um andar (térreo nas salas de baixo; os outros nos retângulos do andar)
		for an: Dictionary in Cenario.atual.get("andares", []):
			var fy := float(an["y"])
			if p.y < fy - 0.15 or p.y > fy + 0.45:
				continue
			if fy < 0.1:
				for sid: String in Cenario.atual["ordem"]:
					var sl: Dictionary = Cenario.atual["salas"][sid]
					if not sl.has("virtual_dx") and (sl["rect"] as Rect2).grow(0.3).has_point(Vector2(p.x, p.z)):
						return true
			else:
				for q: Array in an.get("ret", []):
					if Rect2(float(q[0]), float(q[1]), float(q[2]) - float(q[0]), float(q[3]) - float(q[1])).grow(0.3).has_point(Vector2(p.x, p.z)):
						return true
		return false
	if p.y > 0.45 or p.y < -0.5:
		# r18: em cima do mezanino do moinho também vale
		var mz: Dictionary = (Cenario.atual.get("salas", {}).get("moenda", {}) as Dictionary).get("mezanino", {})
		if mz.is_empty() or p.y > float(mz["y"]) + 0.45 or p.y < float(mz["y"]) - 0.1:
			return false
	if Cenario.atual.has("ordem"):
		# r18/r18b: qualquer sala do contrato (depósito, quintal, celeiro, terreiro...), não só a oficina da Forja
		for sid: String in Cenario.atual["ordem"]:
			if (Cenario.atual["salas"][sid]["rect"] as Rect2).grow(0.3).has_point(Vector2(p.x, p.z)):
				return true
		return false
	if absf(p.x) > 3.0 and p.z < 3.0:
		return false
	return p.z > -3.0 and p.z < 7.2 and absf(p.x) < 3.0
