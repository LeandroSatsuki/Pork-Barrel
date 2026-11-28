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
var _vel_ant2 := Vector3.ZERO   # r23b: velocidade de dois passos atrás (antes da batida)
var _vn := 0.0   # r20: componente normal do último impacto (a quebra do artefato usa só ela)
var _t_pegou := -10.0
var fechada := false
var t_inicio := -1.0
var segurado := false
var voando := 0.0          # janela da ajuda de mira depois de um arremesso
var parado_t := 0.0
var engolido := false
var usado := false         # tapete já escondeu algo
const ESP_MIN := 0.03          # r37 (teste assentar, fase "cai"): a colisão nunca é mais fina que 3 cm (a malha de 2 cm fica 5 mm acima do chão)
var grudado := false       # r30 (CR-06): preso numa poça de grude (esfregar a poça ou arrancar)
var poca: Node = null      # a Mancha da poça
var _grude_base := Vector3.ZERO
var _grude_rot := Vector3.ZERO
var _fios: Array = []      # MeshInstance3D dos fios verdes
var _grude_tw: Tween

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
			sh2.radius = maxf(tam.x * 0.5, ESP_MIN * 0.5)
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
			sh4.size = tam.max(Vector3.ONE * ESP_MIN)   # r37: caco/escama fina atravessava parede no arremesso
			cs.shape = sh4
		_:
			var sh3 := BoxShape3D.new()
			sh3.size = tam.max(Vector3.ONE * ESP_MIN)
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
	elif forma == "bolha" and d.has("modelo"):
		# r38 (D084): a bola de sinuca: esfera de colisão (rola) com a peça da arte por cima
		_mesh.free()
		_mesh = null
		_mats = _visual_glb(str(d["modelo"]), Color(0.35, 0.35, 0.35), tam)
		angular_damp = 0.4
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
	if forma == "bolha" and d.has("modelo"):
		linear_damp = 1.2   # r38 (D084): a bola rola, mas para em ~1 m (no pano de sinuca, não atravessa o salão)
		angular_damp = 2.0
		# r38z: a bola tem 5,7 cm; a mira ganha uma esfera de 13 cm (só a mira enxerga áreas), senão o clique passava ao lado
		var pick := Area3D.new()
		pick.name = "mira_bola"
		pick.collision_layer = 4
		pick.collision_mask = 0
		pick.monitoring = false
		pick.set_meta("prova", self)
		var pcs := CollisionShape3D.new()
		var psh := SphereShape3D.new()
		psh.radius = 0.13
		pcs.shape = psh
		pick.add_child(pcs)
		add_child(pick)
	set_meta("prova", self)
	if tipo == "artefato":
		body_entered.connect(_bateu)


func verbo() -> String:
	if grudado:
		return "v_grudado"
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


var _contorno_ant := -1
var _cascas: Array = []


func _process(delta: float) -> void:
	_t += delta
	# r30: contorno de borda dupla quando mirado (lê no sol); a ferramenta de guardar tem borda escura sempre
	var ct := 1 if _destaque else 0
	if ct != _contorno_ant:
		_contorno_ant = ct
		if _cascas.is_empty():
			# r31: prova rasa (até 8 cm) sobe a casca inteira (a borda clara de 4,5 cm ficava enterrada no chão)
			# r37b (auditoria D075, print 05): subir 5 cm punha o fundo da casca escura ACIMA do serrote de 2,4 cm e ele
			# virava uma silhueta preta. Sobe 1,5 cm (menos que os 2,2 cm da borda escura): a peça continua na frente
			_cascas = Contorno.cascas(self, 0.015 if float((d["tam"] as Vector3).y) < 0.08 else 0.02)
		Contorno.mostrar(_cascas, _destaque, tipo == "guardar" and classe == "ferramenta")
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
	_inst_glb = inst
	inst.position = Vector3(0, -tam.y * 0.5, 0)
	if bool(d.get("deitado", false)) and not has_meta("em_pe"):
		# r34 (F3): deitado de lado (a altura do modelo vira o comprimento em X)
		inst.rotation_degrees.z = 90.0
		inst.position = Vector3(tam.x * 0.5, 0, 0)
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


var _inst_glb: Node3D = null


## r34: o livro deitado fica em pé ao encaixar na estante (o lugar foi feito para ele em pé).
func endireitar() -> void:
	if _inst_glb == null or not bool(d.get("deitado", false)):
		return
	set_meta("em_pe", true)
	var tp: Vector3 = d.get("tam_pe", d["tam"])
	_inst_glb.rotation_degrees.z = 0.0
	_inst_glb.position = Vector3(0, -tp.y * 0.5, 0)


## r32 (arte r4 do Porto): devolvido pelo mar, o objeto de fogo fica molhado. Com a versão molhada da arte
## (<modelo>_molhada.glb / _molhado.glb), troca a malha; sem ela, pingos caindo por cima (provas/pingos_0..3).
func molhar() -> void:
	if has_meta("visual_molhado"):
		return
	set_meta("visual_molhado", true)
	var cam := str(d.get("modelo", ""))
	if cam.ends_with(".glb") and _inst_glb != null:
		for suf: String in ["_molhada.glb", "_molhado.glb"]:
			var cm := cam.get_basename() + suf
			if ResourceLoader.exists(cm):
				_inst_glb.queue_free()
				_inst_glb = null
				_cascas = []
				_contorno_ant = -1
				var cor_e: Color = (_mats[0] as StandardMaterial3D).emission if not _mats.is_empty() else Color(0.35, 0.35, 0.35)
				_mats = _visual_glb(cm, cor_e, d["tam"])
				return
	var quadros: Array = []
	for k in 4:
		var cp := "res://assets/modelos/porto/provas/pingos_%d.png" % k
		if ResourceLoader.exists(cp):
			quadros.append(load(cp))
	if quadros.size() < 4:
		return
	var sp := AnimatedSprite3D.new()
	var sf := SpriteFrames.new()
	sf.set_animation_speed("default", 8.0)
	for tx: Texture2D in quadros:
		sf.add_frame("default", tx)
	sp.sprite_frames = sf
	sp.pixel_size = 1.0 / 64.0
	sp.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	sp.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sp.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	sp.set_meta("sem_casca", true)
	sp.position = Vector3(0, float((d["tam"] as Vector3).y) * 0.5 + 0.12, 0)
	sp.name = "pingos"
	add_child(sp)
	sp.play()


# ---------- r30 (CR-06): Grudado ----------
const COR_FIO := Color(0.55, 0.92, 0.12)


## Prende na poça: inclinado, afundado 1/4, com 4 fios até o chão. Congelado até soltar.
func grudar(m: Node) -> void:
	grudado = true
	poca = m
	m.set_meta("grude_obj", self)
	freeze = true
	var tam: Vector3 = d["tam"]
	var chao_y: float = float((d["pos"] as Vector3).y) - 0.3
	position = Vector3(position.x, chao_y + tam.y * 0.25, position.z)
	rotation = Vector3(deg_to_rad(14.0), rotation.y, deg_to_rad(-6.0))
	_grude_base = position
	_grude_rot = rotation
	var mat := StandardMaterial3D.new()
	mat.albedo_color = COR_FIO
	mat.emission_enabled = true
	mat.emission = COR_FIO
	mat.emission_energy_multiplier = 0.35
	for k in 4:
		var a := TAU * k / 4.0 + 0.4
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.018, 1.0, 0.018)
		mi.mesh = bm
		mi.material_override = mat
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.set_meta("sem_casca", true)   # o fio some quando solta: sem casca de contorno
		add_child(mi)
		_fios.append({"no": mi, "topo": Vector3(cos(a) * tam.x * 0.42, 0.0, sin(a) * tam.z * 0.42),
			"pe": Vector3(cos(a) * (tam.x * 0.5 + 0.09), 0.0, sin(a) * (tam.z * 0.5 + 0.09))})
	_fios_passo(0.0)


## Fios do topo (no objeto) ao pé (no chão, no mundo): seguem o objeto quando ele estica; afinam com "fino" (0..1).
func _fios_passo(fino: float) -> void:
	var chao_y: float = float((d["pos"] as Vector3).y) - 0.3 + 0.005
	for f: Dictionary in _fios:
		var mi: MeshInstance3D = f["no"]
		var a: Vector3 = to_global(f["topo"])
		var b: Vector3 = global_position + Vector3((f["pe"] as Vector3).x, 0, (f["pe"] as Vector3).z)
		b.y = chao_y
		var meio := (a + b) * 0.5
		var dir := a - b
		var comp := maxf(dir.length(), 0.01)
		var up := dir / comp
		var x := up.cross(Vector3.FORWARD if absf(up.z) < 0.9 else Vector3.RIGHT).normalized()
		var z := x.cross(up).normalized()
		var esp := lerpf(1.0, 0.3, fino)
		mi.global_transform = Transform3D(Basis(x * esp, up * comp, z * esp), meio)


## Segurando: estica até grude_estica (k 0..1) e os fios afinam com o progresso do arrancar (fr 0..1).
func esticar(k: float, fr: float) -> void:
	if _grude_tw != null:
		_grude_tw.kill()
	position = _grude_base + Vector3(0, Feel.f("grude_estica") * k, 0)
	_fios_passo(clampf(fr, 0.0, 1.0))


## Soltou antes de arrancar: volta para a poça (clique curto: o estica-e-volta ensina).
func voltar_grude(t_segurou: float) -> void:
	if not grudado:
		return
	if t_segurou < 0.12:
		esticar(1.0, 0.0)   # clique curto: o objeto estica inteiro e volta (FEEL: 0,25 m em 0,3 s)
	_grude_tw = create_tween()
	_grude_tw.tween_property(self, "position", _grude_base, Feel.f("grude_volta_t") if t_segurou >= 0.12 else Feel.f("grude_estica_t")).set_ease(Tween.EASE_OUT)
	_grude_tw.tween_callback(func() -> void: _fios_passo(0.0))


## A poça fechou ou o objeto foi arrancado: solta (os fios somem), endireita e cai como objeto comum.
func soltar_grude() -> void:
	if not grudado:
		return
	grudado = false
	if _grude_tw != null:
		_grude_tw.kill()
	for f: Dictionary in _fios:
		(f["no"] as Node).queue_free()
	_fios.clear()
	rotation = Vector3(0, rotation.y, 0)
	position = _grude_base + Vector3(0, 0.08, 0)
	freeze = false
	sleeping = false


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
	if local != null and local.jog != null:
		set_meta("saiu_de", local.jog.global_position)   # r28: o mar devolve ao ponto mais perto de onde saiu da mão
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
	var limite := Feel.f("artefato_quebra") * (float(local.nv("carrinho_quebra_nv", "carrinho")) if local.tem_no("carrinho") else 1.0)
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
	if tipo != "artefato":
		return
	if st.get_contact_count() == 0:
		_vn = 0.0   # r23b: sem contato, não guarda o valor do contato velho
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
		# r23b: o contato chega ao _integrate_forces um passo depois da batida, quando o solver já freou o corpo;
		# a velocidade de antes da batida é a de dois passos atrás (_vel_ant2)
		for i in st.get_contact_count():
			var nn := st.get_contact_local_normal(i)
			vn = maxf(vn, maxf(absf(_vel_ant.dot(nn)), absf(_vel_ant2.dot(nn))))
	_vn = vn


func _physics_process(delta: float) -> void:
	_vel_ant2 = _vel_ant
	_vel_ant = linear_velocity
	if engolido or no_fogo or has_meta("lama") or has_meta("devolvendo"):
		return   # r28: na lama do Porto fica parado de propósito (volta ao remetente na cheia)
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
		var b: Vector3 = Sala.barril_pos(Cenario.atual)
		if Vector2(p.x - b.x, p.z - b.z).length() < 0.6:
			return true   # o "tesouro roubado" mora em cima do barril
	if not (Cenario.atual.get("pocos", []) as Array).is_empty() or not (Cenario.atual.get("ondas", []) as Array).is_empty():
		# r20 (Torre); r29: o andar de cima da Mansão: vale no piso de um andar (térreo nas salas de baixo; os outros nos retângulos do andar)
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
