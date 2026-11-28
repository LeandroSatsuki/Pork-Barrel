class_name Jogador
extends CharacterBody3D
## O corretor em 1ª pessoa. Números do FEEL.md §1–§2 (Feel.gd).
## A câmera É o mouse (sem aceleração nem suavização). Shift corre. Sem pulo.
## Verbos: esfregar (segura e mexe; câmera trava), pegar/arremessar, martelar; segurar E = sino.

signal acao(nome: String, info: Dictionary)

var local: Node
var cam: Camera3D
var yaw := 0.0
var _t_fora_chao := 0.0   # r23: coyote
var _t_pulo_pedido := -1.0   # r23: buffer
var _pulou := false
var pitch := 0.0
var estado := "livre"            # livre | esfregando | arrancando (r30: Grudado)
var _arr_alvo: Resto = null      # r30 (CR-06): objeto grudado sendo arrancado
var _arr_t := 0.0
var alvo: Node = null
var parado_ate := -1.0         # r39 (CR-10): o robô para 0,45 s abrindo uma porta
var porta_mira: Node = null     # r37 (D076): porta consertada sob a mira (abre e fecha no clique)
var segurado: Resto = null
var mancha: Mancha = null
var cursor := Vector2.ZERO       # cursor do esfregão (px do viewport)
var _cursor_px := Vector2.ZERO   # último ponto na máscara
var _tem_cursor := false
var _mouse_acc := 0.0            # px de mouse no quadro
var _mouse_hist: Array = []      # px por quadro (últimos 6 = 0,1 s)
var _ult_rel := Vector2.ZERO
var _shake := 0.0
var _shake_amp := 0.0
var _martelo_n := -1
var _martelo_alvo: Dano = null
var _martelo_res: Dictionary = {}
var _e_t := 0.0
var _t_t := 0.0
var _bob := 0.0
var _vm: Node3D                  # martelo na mão (viewmodel)
var _esf_vel := 0.0
var _correndo := false
var _parando := false
var _taxa_parar := 1.0


func _ready() -> void:
	add_to_group("lab_target")
	collision_layer = 8
	collision_mask = 1
	var cs := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.3
	cap.height = 1.75
	cs.shape = cap
	cs.position.y = 0.875
	add_child(cs)
	cam = Camera3D.new()
	cam.position.y = Feel.f("olho")
	cam.fov = Feel.f("fov")
	cam.near = 0.05
	add_child(cam)
	cam.current = true
	_viewmodel_criar()


func _cam_ok() -> bool:
	return Input.mouse_mode == Input.MOUSE_MODE_CAPTURED or not Jogo.lab.is_empty()


# ---------- entrada ----------

func _unhandled_input(event: InputEvent) -> void:
	if local.acabou or not local.iniciado or not _cam_ok():
		return
	if event is InputEventMouseMotion:
		var mm := event as InputEventMouseMotion
		var rel_tela: Vector2 = mm.screen_relative
		_mouse_acc += rel_tela.length()
		_ult_rel = rel_tela
		if estado == "esfregando":
			_mover_esfregao(rel_tela * _tela_para_vp() * Feel.f("esfregar_ganho"))
		elif estado == "travado" and not Jogo.lab.has("dbg-antigo"):
			pass  # mancha fechou com o botão ainda apertado: câmera segue travada (FEEL §2)
		else:
			var k := deg_to_rad(Feel.f("sens"))
			yaw -= rel_tela.x * k
			pitch = clampf(pitch - rel_tela.y * k, deg_to_rad(-89.0), deg_to_rad(89.0))
			_aplicar_rot()
	elif event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if Jogo.lab.has("scenario") and mb.device != -7:
			return  # em captura sem foco, o Godot solta os botões sintéticos; só vale o LabProbe
		if mb.button_index == MOUSE_BUTTON_LEFT:
			if mb.pressed:
				_clique()
			else:
				_soltar_botao()
		elif mb.button_index == MOUSE_BUTTON_RIGHT and mb.pressed:
			if segurado != null:
				_largar()


## px da tela -> px do viewport (640x360 esticado). Sem janela (headless), usa a janela nominal 1280x720.
func _tela_para_vp() -> float:
	var vp := get_viewport().get_visible_rect().size
	if DisplayServer.get_name() == "headless":
		return 0.5
	var win := DisplayServer.window_get_size()
	return vp.y / maxf(win.y, 1.0)


func _aplicar_rot() -> void:
	rotation.y = yaw
	cam.rotation.x = pitch


func _clique() -> void:
	if estado == "livre" and segurado == null:
		_mirar()  # o clique pode chegar no mesmo quadro do movimento do mouse
	if not Jogo.lab.is_empty():
		Jogo.log_lab("LAB clique alvo=%s t=%.2f" % ["nada" if alvo == null else str(alvo.get("tipo")), local.t_local])
	if segurado != null:
		# r12 (Balde): mirando outro resto com o balde, o da mão vai para o balde e você pega o novo
		if segurado.tipo == "resto" and local.tem_no("balde") and alvo is Resto and (alvo as Resto).tipo == "resto" \
				and alvo != segurado and balde.size() + 1 < int(local.nv("balde_cap_nv", "balde")):
			_guardar_no_balde(segurado)
			segurado = null
		elif segurado.tipo == "resto" and local.tem_no("balde") and not balde.is_empty() and local.perto_da_boca(global_position):
			local.despejar_balde(self)   # r12: na boca da fornalha, despeja tudo (arroto triplo)
			return
		elif segurado.tipo != "artefato":
			_arremessar_mira()  # 2º clique: arremessa para onde a mira aponta
			return
		else:
			return
	if _martelo_n > 0:
		return
	if local.fole_ao_alcance() and (alvo == null or alvo == local.queimando):
		local.bombear()  # fole: perto da fornalha, cada clique é uma bombada
		return
	if alvo == null:
		if porta_mira != null and is_instance_valid(porta_mira):
			porta_mira.call("alternar_porta")   # r37 (D076); r39: também a porta de vão (PortaVao)
		return
	if alvo is Resto and (alvo as Resto).no_fogo:
		local.bombear()  # fole: cada clique é uma bombada
		return
	if alvo is Mancha:
		estado = "esfregando"
		mancha = alvo
		cursor = get_viewport().get_visible_rect().size * 0.5
		_tem_cursor = false
		_esf_alvo = Vector3.INF
		_ponto_cursor()
		if _esf_alvo != Vector3.INF:
			_esf_cabeca_pos = _esf_alvo
			_esf_ant_px = mancha.ponto_px(_esf_alvo)
		_esfregao_mostrar(true)
		acao.emit("esfregar_inicio", {})
	elif alvo is Resto and (alvo as Resto).grudado:
		# r30 (CR-06): segurar parado no objeto grudado arranca (0,6 s); soltar antes, ele volta
		estado = "arrancando"
		_arr_alvo = alvo as Resto
		_arr_t = 0.0
		Som.tocar("pegar", 0.7, -6.0)
		acao.emit("arrancar_inicio", {})
	elif alvo is Resto and (alvo as Resto).tipo == "resto" and local.tem_no("balde_sem_fundo"):
		# r12 (Balde Sem Fundo): o resto some na hora (vale como jogado na fornalha)
		local.portal_balde(alvo as Resto)
	elif alvo is Resto:
		segurado = alvo
		segurado.pegar()
		_vm_pegar = 0.25   # r14b: a mão fecha (pega)
		Som.tocar("pegar")
		acao.emit("pegar", {"tipo": segurado.tipo})
	elif alvo is Dano:
		# r3: o clique é avaliado no instante (anel); a animação e o impacto vêm 3 quadros depois
		_martelo_res = (alvo as Dano).bater(local.t_local)
		_martelo_n = Feel.i("martelo_antecip")
		_martelo_alvo = alvo
		# r14b: martelada: o braço sobe (antecipação) e desce no impacto
		_vm_golpe = 1.0
		var tw := create_tween()
		tw.tween_property(_vm_pivo, "rotation_degrees:x", -38.0, _martelo_n / 60.0).set_ease(Tween.EASE_OUT)


func _soltar_botao() -> void:
	if estado == "arrancando":
		_cancelar_arrancar()
	elif estado == "esfregando" or estado == "travado":
		_parar_esfregar()
	elif segurado != null and segurado.tipo == "artefato":
		_largar()  # levar ao carro: soltar o botão = o artefato cai


## Arremesso pela mira: com o mouse em movimento, a força vem da velocidade dele
## (peso lateral Feel.arremesso_lado); parado, arremesso reto a Feel.arremesso_reto.
func _arremessar_mira() -> void:
	var fwd := -cam.global_basis.z
	var px_s := _vel_mouse()
	if px_s >= Feel.f("arremesso_min_px") and _ult_rel.length() > 0.01:
		var lado := cam.global_basis.x * _ult_rel.x - cam.global_basis.y * _ult_rel.y
		var dir := (fwd + lado.normalized() * Feel.f("arremesso_lado") + Vector3.UP * 0.05).normalized()
		var vel := clampf(px_s * Feel.f("arremesso_ganho"), Feel.f("arremesso_reto"), Feel.f("arremesso_teto"))
		_arremessar(dir * vel)
	else:
		_arremessar(fwd * Feel.f("arremesso_reto"))


## r38b: o objeto da mão segue por velocidade; girando rente a uma quina ele podia ficar preso do outro lado da
## parede e o jogador ia embora "carregando" nada (o robô levou o artefato da Mansão até a carroça e ele ficou na
## quina da cozinha). Longe da mão (> 2 m) por 0,4 s: volta para a mão se o lugar estiver livre; senão segue tentando
## (largar no chão derrubava a escama no meio da espiral da Torre).
var _preso_t := 0.0


## r45c: o lugar da mão recua para antes da parede (raio do olho até a mão). Na espiral da Torre a mão ficava do
## outro lado da quina da parede curva e o objeto carregado prendia nela (a erva soltava e caía no poço).
func _mao_livre(alvo_m: Vector3) -> Vector3:
	if Vector2(velocity.x, velocity.z).length() < 0.8 or Jogo.lab.has("sem-mao-livre"):
		return alvo_m   # parado (mirando a carroça, a estante, o fogo) a mão fica onde está: largar cai no lugar certo
	var de := cam.global_position
	var q := PhysicsRayQueryParameters3D.create(de, alvo_m, 1)
	q.exclude = [get_rid(), segurado.get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(q)
	if hit.is_empty():
		return alvo_m
	var dirm := (alvo_m - de)
	var d := dirm.length()
	if d < 0.01:
		return alvo_m
	var dist_ok := maxf((hit["position"] as Vector3).distance_to(de) - 0.22, 0.35)
	return de + dirm / d * minf(dist_ok, d)


func _preso_na_parede(alvo_m: Vector3) -> void:
	# r45c: 0,9 m e 0,25 s (era 2 m e 0,4 s): na espiral da Torre a erva presa numa quina ficava para trás, se
	# soltava da mão e caía no poço; agora volta para a mão assim que o lugar da mão está livre
	if segurado.global_position.distance_to(alvo_m) < 0.9:
		_preso_t = 0.0
		return
	_preso_t += get_physics_process_delta_time()
	if _preso_t < 0.25:
		return
	_preso_t = 0.0
	var livre := true
	for cs: Node in segurado.find_children("*", "CollisionShape3D", false, false):
		var q := PhysicsShapeQueryParameters3D.new()
		q.shape = (cs as CollisionShape3D).shape
		q.transform = Transform3D(segurado.global_basis, alvo_m) * (cs as CollisionShape3D).transform
		q.collision_mask = segurado.collision_mask
		q.exclude = [get_rid(), segurado.get_rid()]
		if not get_world_3d().direct_space_state.intersect_shape(q, 1).is_empty():
			livre = false
	Jogo.log_lab("LAB preso_na_parede %s %s" % [str(segurado.d.get("nome", segurado.tipo)), "volta" if livre else "segue"])
	if livre:
		segurado.global_position = alvo_m
		segurado.linear_velocity = Vector3.ZERO


## r39 (CR-10, robô): larga o que tem na mão para abrir uma porta e pega de novo depois.
func largar_para_porta() -> void:
	if segurado != null:
		_largar()


func repegar(r: Resto) -> void:
	if segurado == null and is_instance_valid(r) and not r.engolido and not r.fechada 			and r.global_position.distance_to(global_position) < 2.5:
		segurado = r
		r.pegar()


## Clique direito: larga suavemente.
func _largar() -> void:
	var r := segurado
	segurado = null
	r.soltar(r.linear_velocity * 0.3)
	if r.tipo == "artefato":
		Jogo.log_lab("LAB artefato solto em %s (carroca %s)" % [r.global_position, local.sala.carroca])
		local.puxar_para_carroca(r)
	Som.tocar("soltar")
	acao.emit("soltar", {})


func _arremessar(v: Vector3) -> void:
	var r := segurado
	segurado = null
	r.soltar(v.limit_length(Feel.f("arremesso_teto")))
	Som.tocar("arremesso", 1.0 + v.length() / 24.0)
	local.arremessos += 1
	acao.emit("arremesso", {"vel": v.length()})


func _parar_esfregar() -> void:
	estado = "livre"
	mancha = null
	Som.chiado(0.0)
	_esfregao_mostrar(false)


func _vel_mouse() -> float:
	var s := 0.0
	for v: float in _mouse_hist:
		s += v
	return s / (maxf(_mouse_hist.size(), 1) / 60.0)


# ---------- esfregão 3D (r12a: o dono quer "limpar com o mouse mesmo", sem cursor solto) ----------
var balde: Array = []   # r12: restos guardados no balde (fora a mão)

# ---------- r14b: viewmodel em 1ª pessoa (camada própria, câmera própria, não atravessa parede) ----------
## Uma câmera de viewmodel (cull_mask = camada 2, FOV próprio) desenha só as ferramentas num SubViewport
## transparente por cima do mundo. A ferramenta é a do verbo da mira: mancha = esfregão, dano = martelo,
## nada = mão relaxada. Fica no canto inferior direito (~20–25% da altura), com balanço ao andar.
const VM_CAMADA := 2
var _vm_cam: Camera3D
var _vm_pivo: Node3D          # gira na martelada
var _vm_martelo: Node3D
var _vm_esfregao: Node3D
var _vm_mao: Node3D
var _vm_golpe := 0.0
var _vm_pegar := 0.0
var _vm_t := 0.0
const VM_BASE := Vector3(0.5, -0.46, -1.2)


func _camada_vm(n: Node) -> void:
	for gi: Node in n.find_children("*", "GeometryInstance3D", true, false):
		(gi as GeometryInstance3D).layers = VM_CAMADA
		(gi as GeometryInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	if n is GeometryInstance3D:
		(n as GeometryInstance3D).layers = VM_CAMADA


func _viewmodel_criar() -> void:
	cam.cull_mask = cam.cull_mask & ~VM_CAMADA
	var cl := CanvasLayer.new()
	cl.layer = 5
	add_child(cl)
	var cont := SubViewportContainer.new()
	cont.stretch = true
	cont.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cont.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	cont.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	cl.add_child(cont)
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.world_3d = get_viewport().world_3d
	vp.size = Vector2i(get_viewport().get_visible_rect().size)
	cont.add_child(vp)
	_vm_cam = Camera3D.new()
	_vm_cam.cull_mask = VM_CAMADA
	_vm_cam.fov = Feel.f("vm_fov")
	_vm_cam.near = 0.05
	var env := Environment.new()
	env.background_mode = Environment.BG_CLEAR_COLOR
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.55, 0.5, 0.6)
	env.ambient_light_energy = 0.55
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	_vm_cam.environment = env
	vp.add_child(_vm_cam)
	_vm = Node3D.new()
	_vm_cam.add_child(_vm)
	_vm.position = VM_BASE
	_vm_pivo = Node3D.new()
	_vm.add_child(_vm_pivo)
	var s := Feel.f("vm_escala")
	# martelo: punho na mão, cabo inclinado para o centro, cabeça para a frente
	_vm_martelo = Node3D.new()
	_vm_pivo.add_child(_vm_martelo)
	_vm_martelo.rotation_degrees = Vector3(-28, 18, 24)
	_vm_martelo.scale = Vector3.ONE * s
	var mart := _glb_mao("martelo_corretor")
	if mart != null:
		_vm_martelo.add_child(mart)
		mart.position = Vector3(0, -0.1, 0)
		mart.rotation_degrees.y = 90.0
	var mao1 := _glb_mao("mao_bart")
	if mao1 != null:
		_vm_martelo.add_child(mao1)
	# esfregão: mão no alto do cabo, a cabeça desce para o centro da tela
	_vm_esfregao = Node3D.new()
	_vm_pivo.add_child(_vm_esfregao)
	# o cabo sai da mão (canto) na direção do centro da tela, baixo: o "-Y" da ferramenta aponta para lá
	var d_esf := Vector3(-0.5, 0.11, -0.6).normalized()
	var y_esf := -d_esf
	var x_esf := y_esf.cross(Vector3(0, 0, 1)).normalized()
	_vm_esfregao.basis = Basis(x_esf, y_esf, x_esf.cross(y_esf).normalized()).scaled(Vector3.ONE * s)
	var esf := _glb_mao("esfregao")
	if esf != null:
		_vm_esfregao.add_child(esf)
		esf.position = Vector3(0, -0.82, 0)
	var mao2 := _glb_mao("mao_bart")
	if mao2 != null:
		_vm_esfregao.add_child(mao2)
	# mão relaxada (nada na mira)
	_vm_mao = Node3D.new()
	_vm_pivo.add_child(_vm_mao)
	_vm_mao.position = Vector3(0.0, 0.08, 0.0)
	_vm_mao.rotation_degrees = Vector3(-60, 30, 10)
	_vm_mao.scale = Vector3.ONE * s
	var mao3 := _glb_mao("mao_bart")
	if mao3 != null:
		_vm_mao.add_child(mao3)
	# balde (mão esquerda) e fole
	_balde_vm = _glb_mao("balde") if local.tem_no("balde") else null   # r25: fora da maleta, o balde não existe no local
	if _balde_vm != null:
		_vm_cam.add_child(_balde_vm)
		_balde_vm.position = Vector3(-0.55, -0.62, -1.3)
		_balde_vm.rotation_degrees = Vector3(12, 20, 0)
		_balde_vm.scale = Vector3.ONE * s
		_balde_vm.visible = false
	_fole_vm = _glb_mao("fole_bolso")
	if _fole_vm != null:
		_vm_cam.add_child(_fole_vm)
		_fole_vm.position = Vector3(-0.4, -0.42, -1.1)
		_fole_vm.rotation_degrees = Vector3(-10, 180 + 20, 0)
		_fole_vm.scale = Vector3.ONE * s
		_fole_vm.visible = false
	_camada_vm(_vm_cam)


## A cada quadro: segue a câmera, escolhe a ferramenta do verbo, balança ao andar e anima pegar.
func _viewmodel_passo(delta: float) -> void:
	if _vm_cam == null:
		return
	_vm_cam.global_transform = cam.global_transform
	var esfregando := estado == "esfregando" or estado == "travado"
	var qual := "mao"
	if esfregando or segurado != null:
		qual = ""
	elif _vm_golpe > 0.0 or alvo is Dano:
		qual = "martelo"
	elif alvo is Mancha:
		qual = "esfregao"
	_vm_martelo.visible = qual == "martelo"
	_vm_esfregao.visible = qual == "esfregao"
	_vm_mao.visible = qual == "mao"
	# balanço ao andar (some parado) e respiração leve
	var hv := Vector2(velocity.x, velocity.z).length()
	var k := clampf(hv / maxf(Feel.f("andar"), 0.1), 0.0, 1.4)
	_vm_t += delta * (6.0 + 3.0 * k)
	var bob := Vector3(sin(_vm_t) * 0.012 * k, -absf(cos(_vm_t)) * 0.016 * k + sin(_vm_t * 0.3) * 0.003, 0)
	_vm.position = _vm.position.lerp(VM_BASE + bob, 1.0 - exp(-delta * 14.0))
	# pegar: a mão fecha e volta (sem rig: aperta e sobe um pouco)
	if _vm_pegar > 0.0:
		_vm_pegar = maxf(0.0, _vm_pegar - delta)
		var f := sin((1.0 - _vm_pegar / 0.25) * PI)
		_vm_mao.scale = Vector3.ONE * Feel.f("vm_escala") * (1.0 - 0.18 * f)
		_vm_mao.visible = true
var _balde_vm: Node3D   # r14: o balde aparece na mão esquerda quando tem restos
var _fole_vm: Node3D    # r14: o fole de bolso aparece enquanto você queima


func _guardar_no_balde(r: Resto) -> void:
	r.soltar(Vector3.ZERO)
	r.freeze = true
	r.visible = false
	r.collision_layer = 0
	r.segurado = true   # no balde: fora da física e da mira (o local e o robô pulam objetos segurados)
	balde.append(r)
	Som.tocar("pegar", 0.8)
	local.hud.balde(balde.size())
	Jogo.log_lab("LAB balde guardou %s n=%d" % [r.d["nome"], balde.size()])


var _esf3d: Node3D
var _esf_extras: Array = []
var _esf_cabeca: Node3D
var _esf_alvo := Vector3.INF
var _esf_cabeca_pos := Vector3.ZERO
var _esf_ant_px := Vector2.ZERO
var _esf_v := Vector3.ZERO


const DIR_MAO := "res://assets/modelos/mao/"


## Instancia um GLB do lote 4 (mãos e ferramentas): filtro nearest e sem sombra (fica colado na câmera).
func _glb_mao(nome: String) -> Node3D:
	var cam := DIR_MAO + nome + ".glb"
	if not ResourceLoader.exists(cam):
		return null
	var n: Node3D = (load(cam) as PackedScene).instantiate()
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
		(mi as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return n


static func _rel_no(n: Node, ate: Node) -> Transform3D:
	var t := (n as Node3D).transform
	var p := n.get_parent()
	while p != null and p != ate:
		if p is Node3D:
			t = (p as Node3D).transform * t
		p = p.get_parent()
	return t


## r14 (lote 4 da Noct): o esfregão é o GLB: o nó "cabeca" vai deitado na mancha (é ela que esfrega e
## segue o mouse); o nó "cabo" vai num suporte que aponta para a mão (estica até ela); a mão do Bart
## (mao_bart.glb, "pegada" na origem, cabo no eixo Y) segura a ponta do cabo.
var _esf_cabo_suporte: Node3D
var _esf_cabo_comp := 1.0
var _esf_mao: Node3D


func _esfregao_criar() -> void:
	_esf3d = Node3D.new()
	_esf3d.top_level = true
	add_child(_esf3d)
	_esf_cabeca = Node3D.new()
	_esf3d.add_child(_esf_cabeca)
	_esf_cabo_suporte = Node3D.new()
	_esf3d.add_child(_esf_cabo_suporte)
	var m := _glb_mao("esfregao")
	if m != null:
		add_child(m)
		var cab := m.find_child("cabeca", true, false)
		var cabo := m.find_child("cabo", true, false)
		if cab != null:
			var t := _rel_no(cab, m)
			cab.get_parent().remove_child(cab)
			_esf_cabeca.add_child(cab)
			(cab as Node3D).transform = t
		if cabo != null:
			var t2 := _rel_no(cabo, m)
			cabo.get_parent().remove_child(cabo)
			_esf_cabo_suporte.add_child(cabo)
			(cabo as Node3D).transform = t2
			_esf_cabo_comp = 1.081
		m.queue_free()
	# r12 (Esfregão de Três Cabeças): duas cabeças a mais, dos lados
	for lado: float in [-1.0, 1.0]:
		var ex := Node3D.new()
		for c0: Node in _esf_cabeca.get_children():
			if not _esf_extras.has(c0):
				ex.add_child(c0.duplicate())
		ex.position = Vector3(lado * 0.3, 0, 0.05)
		ex.rotation_degrees.y = lado * -14.0
		_esf_cabeca.add_child(ex)
		_esf_extras.append(ex)
	_esf_mao = _glb_mao("mao_bart")
	if _esf_mao != null:
		_esf3d.add_child(_esf_mao)
	for mi: Node in _esf3d.find_children("*", "MeshInstance3D", true, false):
		(mi as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_esf3d.visible = false


func _esfregao_mostrar(on: bool) -> void:
	if _esf3d == null:
		_esfregao_criar()
	_esf3d.visible = on
	_esf_v = Vector3.ZERO
	for ex: Node3D in _esf_extras:
		ex.visible = local.tem_no("esfregao3")


## Cada quadro: a cabeça vai até o alvo com mola, limpa o caminho que ela fez (raio = pincel, taxa por
## movimento: os números do FEEL não mudam), solta espuma, inclina na direção do movimento e o cabo
## liga a cabeça à mão (canto de baixo da câmera).
func _esfregao_passo(delta: float) -> void:
	if _esf3d == null or not _esf3d.visible:
		return
	if estado != "esfregando" or mancha == null or not is_instance_valid(mancha) or _esf_alvo == Vector3.INF:
		if estado != "esfregando":
			_esf3d.visible = false
		return
	var antes := _esf_cabeca_pos
	_esf_cabeca_pos = _esf_cabeca_pos.lerp(_esf_alvo, 1.0 - exp(-delta * Feel.f("esfregao_mola")))
	var mov := _esf_cabeca_pos - antes
	_esf_v = _esf_v.lerp(mov / maxf(delta, 0.0001), 0.4)
	var px: Vector2 = mancha.ponto_px(_esf_cabeca_pos)
	if mov.length() > 0.0005:
		var limpo := mancha.esfregar(_esf_ant_px, px)
		_esf_vel += _esf_ant_px.distance_to(px)
		if limpo > 0.0:
			local.espuma(_esf_cabeca_pos)
	_esf_ant_px = px
	# orientação: "para cima" = normal da mancha; frente = direção do braço; inclina com a velocidade
	var n: Vector3 = mancha.global_basis.z.normalized()
	var mao := cam.global_position + cam.global_basis * Vector3(0.42, -0.36, -0.75)
	var braco := (_esf_cabeca_pos - mao)
	var frente := (braco - n * braco.dot(n))
	if frente.length() < 0.01:
		frente = n.cross(Vector3.RIGHT if absf(n.x) < 0.9 else Vector3.FORWARD)
	frente = frente.normalized()
	var lado := n.cross(frente).normalized()
	var b := Basis(lado, n, -frente).orthonormalized()
	var vl := _esf_v.dot(lado)
	var incl := clampf(vl * Feel.f("esfregao_incl_v") * 60.0, -Feel.f("esfregao_incl"), Feel.f("esfregao_incl"))
	b = b.rotated(frente, deg_to_rad(incl))
	_esf_cabeca.global_transform = Transform3D(b, _esf_cabeca_pos + n * 0.004)
	# cabo: suporte na cabeça, eixo Y apontando para a mão, esticado até ela; a mão do Bart na ponta
	var topo := _esf_cabeca_pos + n * 0.02
	var comp := topo.distance_to(mao)
	if comp > 0.05:
		var eixo := (mao - topo) / comp
		var perp := eixo.cross(Vector3.UP if absf(eixo.y) < 0.95 else Vector3.RIGHT).normalized()
		var bc := Basis(perp, eixo, perp.cross(eixo).normalized()).orthonormalized()
		_esf_cabo_suporte.global_transform = Transform3D(bc.scaled(Vector3(1, comp / _esf_cabo_comp, 1)), topo)
		if _esf_mao != null:
			# a luva fecha no cabo a 8 cm da ponta; o braço sai para +Z (para o jogador)
			var zb := (cam.global_position - mao)
			zb = (zb - eixo * zb.dot(eixo)).normalized()
			var xb := eixo.cross(zb).normalized()
			_esf_mao.global_transform = Transform3D(Basis(xb, eixo, zb), mao - eixo * 0.08)


# ---------- esfregão ----------

func _mover_esfregao(rel: Vector2) -> void:
	var tam := get_viewport().get_visible_rect().size
	cursor = (cursor + rel).clamp(Vector2.ZERO, tam)
	_ponto_cursor()


func _ponto_cursor() -> void:
	if mancha == null or not is_instance_valid(mancha) or mancha.fechada:
		# fechou a 96% com o botão apertado: a câmera fica travada até soltar.
		# Antes, o resto do gesto de esfregar virava um giro brusco da câmera no quadro do "ding".
		estado = "travado"
		mancha = null
		Som.chiado(0.0)
		_esfregao_mostrar(false)
		return
	var o := cam.project_ray_origin(cursor)
	var dir := cam.project_ray_normal(cursor)
	var hit: Variant = mancha.raio_no_plano(o, dir)
	if hit == null:
		return
	# r12a: o mouse (capturado) move o alvo do esfregão; quem limpa é a cabeça 3D, que segue o alvo
	# com uma mola curta (_esfregao_passo). Nenhum cursor 2D aparece.
	_esf_alvo = hit
	_tem_cursor = true


# ---------- física ----------

func _physics_process(delta: float) -> void:
	if local.acabou or not local.iniciado:
		return
	_mouse_hist.append(_mouse_acc)
	_mouse_acc = 0.0
	if _mouse_hist.size() > 6:
		_mouse_hist.pop_front()
	# movimento (FEEL §1): rampa linear até a vel. máx. em t_acel; parada em t_parar
	var inp := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if local.t_local < parado_ate:
		inp = Vector2.ZERO
	_correndo = Input.is_action_pressed("run") and inp.length() > 0.1
	var vmax := Feel.f("correr") if _correndo else Feel.f("andar")
	if _correndo and local.tem_no("cafe") and local.t_local < Feel.f("cafe_t"):
		vmax *= Feel.f("cafe_mult")   # r12 (Café do Escritório): corrida turbinada no começo
	if segurado != null and segurado.tipo == "artefato":
		# r3: 2,7 m/s carregando, sem correr; r12 (Carrinho de Mão): andando normal
		vmax = Feel.f("andar") if local.tem_no("carrinho") else Feel.f("artefato_vel")
		_correndo = false
	var dir := (global_basis * Vector3(inp.x, 0, inp.y))
	dir.y = 0.0
	var alvo_v := dir.normalized() * vmax * minf(inp.length(), 1.0)
	var hv := Vector3(velocity.x, 0, velocity.z)
	var taxa := vmax / Feel.f("t_acel")
	if alvo_v.length() <= 0.01:
		if not _parando:
			_parando = true
			_taxa_parar = maxf(hv.length(), 0.5) / Feel.f("t_parar")
		taxa = _taxa_parar
	else:
		_parando = false
	if alvo_v.length() > 0.01 and hv.length() > vmax + 0.01:
		taxa = Feel.f("correr") / Feel.f("t_parar")
	hv = hv.move_toward(alvo_v, taxa * delta)
	velocity.x = hv.x
	velocity.z = hv.z
	# r23 (D045): pulo simples (sem pulo duplo), com coyote e buffer; carregando o artefato, mais baixo
	if is_on_floor():
		_t_fora_chao = 0.0
	else:
		_t_fora_chao += delta
	if Input.is_action_just_pressed("jump"):
		_t_pulo_pedido = Feel.f("pulo_buffer")
	else:
		_t_pulo_pedido -= delta
	if is_on_floor() and velocity.y <= 0.0:
		velocity.y = 0.0
	else:
		velocity.y -= Feel.f("gravidade") * delta
	if _t_pulo_pedido > 0.0 and _t_fora_chao <= Feel.f("pulo_coyote") and not _pulou:
		var h := Feel.f("pulo_altura_artefato") if (segurado != null and segurado.tipo == "artefato") else Feel.f("pulo_altura")
		velocity.y = sqrt(2.0 * Feel.f("gravidade") * h)
		_t_pulo_pedido = 0.0
		_pulou = true
		Jogo.log_lab("LAB pulo h=%.2f t=%.2f pos=%s" % [h, local.t_local, global_position.snapped(Vector3.ONE * 0.01)])
	if is_on_floor() and velocity.y <= 0.0:
		_pulou = false
	move_and_slide()
	# balanço da cabeça (desligável)
	var sp := hv.length()
	if sp > 0.2 and Jogo.balanco:
		_bob += delta * sp * 2.2
	cam.position.y = Feel.f("olho") + (sin(_bob) * Feel.f("balanco") * minf(sp / Feel.f("andar"), 1.0) if Jogo.balanco else 0.0)
	# Botas de Espuma
	if _correndo and local.tem_clausula("botas_espuma"):
		local.botas(global_position)
	# segurando
	if segurado != null:
		if not is_instance_valid(segurado) or segurado.engolido:
			segurado = null
		else:
			var alvo_m: Vector3
			if segurado.tipo == "artefato":
				# nos braços: baixo e à frente, sem seguir a inclinação da câmera (a câmera não oscila)
				var fr := Vector3(-sin(yaw), 0, -cos(yaw))
				alvo_m = global_position + fr * Feel.f("artefato_frente") + Vector3.UP * Feel.f("artefato_altura")
			else:
				alvo_m = cam.global_position - cam.global_basis.z * Feel.f("segurar_dist")
			alvo_m = _mao_livre(alvo_m)
			segurado.seguir(alvo_m, delta)
			_preso_na_parede(alvo_m)
	# esfregão: som pela velocidade
	if estado == "esfregando":
		Som.chiado(clampf(_esf_vel / 40.0, 0.0, 1.0))
		_esf_vel = 0.0
	# martelo: antecipação de N quadros, impacto no seguinte
	if _martelo_n > 0:
		_martelo_n -= 1
		if _martelo_n == 0:
			_impacto()
	if estado == "arrancando":
		_arrancar_passo(delta)
	# mira
	if estado == "livre" and segurado == null:
		_mirar()
	elif segurado != null and segurado.tipo == "resto" and local.tem_no("balde"):
		_mirar()   # r12: com o balde, dá para mirar outro resto segurando um
		if alvo == segurado:
			_trocar_alvo(null)
	elif segurado != null:
		_trocar_alvo(null)
	# r14: balde e fole na mão
	if _balde_vm != null:
		_balde_vm.visible = not balde.is_empty()
	if _fole_vm != null:
		_fole_vm.visible = local.tem_no("fole_bolso") and local.queimando != null and local.fole_ao_alcance()
	# r12 (Lupa do Corretor): F destaca as provas restantes
	if Input.is_action_just_pressed("lupa"):
		local.usar_lupa()
	# r12 (Balde): soltou/arremessou o da mão, o próximo do balde vem para a mão
	if segurado == null and not balde.is_empty() and estado == "livre":
		var r: Resto = balde.pop_back()
		if is_instance_valid(r) and not r.engolido:
			r.visible = true
			r.collision_layer = 4
			r.global_position = cam.global_position - cam.global_basis.z * Feel.f("segurar_dist")
			segurado = r
			r.pegar()
		local.hud.balde(balde.size())
	# sino (segurar E) e hora do chá (segurar T)
	if segurado != null and segurado.tipo == "pista":
		# r5: com a pista na mão, E guarda no bolso (e não conta para o sino)
		if Input.is_action_just_pressed("interact"):
			local.guardar_pista_no_bolso()
		_e_t = -0.3
	elif Input.is_action_pressed("interact"):
		_e_t += delta
		if _e_t >= Feel.f("sino_segurar"):
			_e_t = 0.0
			local.encerrar("sino")
	else:
		_e_t = 0.0
	if Input.is_action_pressed("cha") and local.cha_disponivel():
		_t_t += delta
		if _t_t >= Feel.f("sino_segurar"):
			_t_t = 0.0
			local.hora_do_cha()
	else:
		_t_t = 0.0
	# tremor
	if _shake > 0.0:
		_shake -= delta / maxf(Engine.time_scale, 0.0001)
		var a := _shake_amp * clampf(_shake / 0.15, 0.0, 1.0)
		cam.h_offset = randf_range(-a, a)
		cam.v_offset = randf_range(-a, a)
	else:
		cam.h_offset = 0.0
		cam.v_offset = 0.0


func _process(delta: float) -> void:
	_esfregao_passo(delta)
	_viewmodel_passo(delta)
	# o tremor também roda no hitstop (tempo real)
	if _shake > 0.0 and Engine.time_scale < 0.5:
		_shake -= delta / maxf(Engine.time_scale, 0.0001)
		var a := _shake_amp
		cam.h_offset = randf_range(-a, a)
		cam.v_offset = randf_range(-a, a)


func tremer(amp: float) -> void:
	_shake = 0.15
	_shake_amp = amp


func progresso_sino() -> float:
	return _e_t / Feel.f("sino_segurar")


func progresso_cha() -> float:
	return _t_t / Feel.f("sino_segurar")


## r30 (CR-06): enquanto segura no grudado, ele estica (fios afinam, o som sobe); em arrancar_t, estala.
## Se a mira sair do objeto, cancela (é "segurar parado").
func _arrancar_passo(delta: float) -> void:
	var r := _arr_alvo
	if r == null or not is_instance_valid(r) or not r.grudado:
		estado = "livre"
		_arr_alvo = null
		return
	_mirar()
	if alvo != r and alvo != r.poca:
		_cancelar_arrancar()   # a mira saiu do objeto e da poça dele (a borda da poça ainda conta como "parado")
		return
	var passo_ant := int(_arr_t / 0.15)
	_arr_t += delta
	if int(_arr_t / 0.15) != passo_ant:
		Som.tocar("grude", 0.8 + 0.9 * clampf(_arr_t / Feel.f("arrancar_t"), 0.0, 1.0), -4.0)   # o chiclete sobe de tom
	r.esticar(clampf(_arr_t / Feel.f("grude_estica_t"), 0.0, 1.0), _arr_t / Feel.f("arrancar_t"))
	if _arr_t >= Feel.f("arrancar_t"):
		estado = "livre"
		_arr_alvo = null
		local.arrancar(r, _arr_t)
		segurado = r
		r.pegar()
		_vm_pegar = 0.25
		Som.tocar("pegar")
		acao.emit("pegar", {"tipo": r.tipo})


func _cancelar_arrancar() -> void:
	if _arr_alvo != null and is_instance_valid(_arr_alvo):
		_arr_alvo.voltar_grude(_arr_t)
	_arr_alvo = null
	estado = "livre"


func _mirar() -> void:
	# r10: o alvo pode ter sumido (artefato quebrado em cacos enquanto mirado)
	if not is_instance_valid(alvo):
		alvo = null
	if not is_instance_valid(segurado):
		segurado = null
	var o := cam.global_position
	var fim := o - cam.global_basis.z * Feel.f("alcance")
	var q := PhysicsRayQueryParameters3D.create(o, fim, 1 | 2 | 4)
	q.collide_with_areas = true
	q.exclude = [get_rid(), segurado.get_rid()] if segurado != null else [get_rid()]   # r12: com o balde, mira através do resto da mão
	var r := get_world_3d().direct_space_state.intersect_ray(q)
	var novo: Node = null
	porta_mira = null
	if not r.is_empty():
		var col: Object = r["collider"]
		if col != null and col.has_meta("porta"):
			porta_mira = col.get_meta("porta")   # r39: porta de vão (abre e fecha no clique, sem ser prova)
		elif col != null and col.has_meta("prova"):
			var p: Node = col.get_meta("prova")
			if is_instance_valid(p) and p is Dano and (p as Dano).porta_operavel():
				porta_mira = p
			if is_instance_valid(p) and not p.fechada and not (p is Resto and ((p as Resto).engolido or ((p as Resto).tipo == "tapete" and (p as Resto).usado))):
				novo = p
	_trocar_alvo(novo)


func _trocar_alvo(novo: Node) -> void:
	if not is_instance_valid(alvo):
		alvo = null
	if novo == alvo:
		return
	if alvo != null and is_instance_valid(alvo):
		alvo.destacar(false)
	alvo = novo
	if alvo != null:
		alvo.destacar(true)
	if not Jogo.lab.is_empty():
		Jogo.log_lab("LAB mira=%s t=%.2f pos=%s yaw=%.1f pitch=%.1f" % ["nada" if alvo == null else str(alvo.get("tipo")), local.t_local, global_position.snapped(Vector3.ONE * 0.01), rad_to_deg(yaw), rad_to_deg(pitch)])


func _impacto() -> void:
	var dn := _martelo_alvo
	_martelo_alvo = null
	var tw := create_tween()
	tw.tween_property(_vm_pivo, "rotation_degrees:x", 30.0, 0.03)
	tw.tween_property(_vm_pivo, "rotation_degrees:x", 0.0, 0.16).set_ease(Tween.EASE_OUT)
	tw.tween_callback(func() -> void: _vm_golpe = 0.0)
	var res := _martelo_res
	_martelo_res = {}
	if dn == null or not is_instance_valid(dn) or res.is_empty():
		return
	var pos: Vector3 = res["pos"]
	match str(res["r"]):
		"torto":
			# erro: o prego entorta no lugar, com som e faísca; custa +1 clique
			Som.tocar("erro")
			tremer(Feel.f("tremor_martelo") * 0.6)
			local.faisca(pos)
			local.hud.texto_mundo(pos, Txt.t("torto"), Color(1, 0.3, 0.25))
			local.erro_prego(dn)
		"endireitou":
			Som.tocar("martelo", 0.8, -4.0)
			local.faisca(pos)
		_:
			Jogo.hitstop(Feel.f("hitstop_martelo"))
			tremer(Feel.f("tremor_martelo"))
			var perf: bool = res["r"] == "perfeito"
			Som.tocar("martelo", 1.2 if perf else 1.0)
			local.faisca(pos)
			local.hud.texto_mundo(pos, Txt.t("perfeito") if perf else Txt.t("bom"), Color(1, 0.9, 0.3) if perf else Color(0.8, 0.9, 1.0))
	acao.emit("martelada", res)
	if bool(res["fim"]) and not dn.fechada:
		var extra := int(round(dn.valor * Feel.f("bonus_perfeito") * float(dn.perfeitos) / maxf(dn.n_pregos(), 1)))
		local.fechar(dn, "martelo", extra)


# ---------- ganchos do LabProbe (tools/godot-lab) ----------

## Ponto nomeado no mundo (para "goto"/"aim" do cenário).
func lab_rota(de: Vector3, ate: Vector3) -> Array:
	return local.lab_rota(de, ate)


func lab_point(nome: String) -> Vector3:
	return local.lab_point(nome, global_position)


## r21: ainda há tarefa desse tipo que valha agora? (passo "se_tem" do LabProbe)
func lab_tem(n: String) -> bool:
	return local.lab_tem(n)


func lab_urgente_agora() -> bool:
	return local.lab_urgente_agora()   # r39c: relógio curto, vai levar o artefato


## Pixels de mouse que viram a câmera para o ponto (entrada real pelo InputEventMouseMotion).
func lab_aim_delta(p: Vector3) -> Vector2:
	var dd := p - cam.global_position
	var want_yaw := atan2(-dd.x, -dd.z)
	var want_pitch := atan2(dd.y, Vector2(dd.x, dd.z).length())
	var k := deg_to_rad(Feel.f("sens"))
	return Vector2(-wrapf(want_yaw - yaw, -PI, PI) / k, -(want_pitch - pitch) / k)


## Direção no mundo (x, z) -> eixos de entrada (direita, trás) relativos à câmera.
func lab_input_for(d: Vector2) -> Vector2:
	return Vector2(d.x * cos(yaw) - d.y * sin(yaw), d.x * sin(yaw) + d.y * cos(yaw))


## O anel do prego da vez está no ponto (para o robô clicar no tempo certo).
func lab_anel_pronto() -> bool:
	if not (alvo is Dano):
		return false
	var dn := alvo as Dano
	if dn.prego_torto():
		return true
	return absf(dn.anel_t - Feel.f("anel_t")) <= 0.017


func lab_mira_dano() -> bool:
	return alvo is Dano


func lab_segurando() -> bool:
	return segurado != null


func lab_livre() -> bool:
	return estado != "esfregando"


func lab_mirando() -> String:
	return "" if alvo == null else str(alvo.get("tipo"))
