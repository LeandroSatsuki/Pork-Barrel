extends Node
## Laboratory Game — LabProbe
## Reproduz um cenário de entradas cronometradas e grava o movimento de um nó em CSV.
## Instale como autoload chamado "LabProbe" (Projeto > Configurações > Autoload).
## Fica inativo, a menos que o jogo seja iniciado com argumentos de usuário depois de `--`:
##   --lab-scenario=res://lab/scenarios/run_jump.json  (opcional)
##   --lab-target=Player          (nome do nó na cena atual; padrão: 1º nó do grupo "lab_target")
##   --lab-out=C:/caminho/out.csv (padrão: user://lab_probe.csv)
##   --lab-quit-after=6.0         (segundos de física; fecha o jogo ao terminar)
##
## O cenário (JSON) pode ter "events" (cronometrados) e/ou "steps" (sequenciais, com piloto automático):
##   {"wait": 0.3}                                  espera
##   {"press": "jump", "hold": 0.6}                 aperta uma ação por um tempo (não bloqueia)
##   {"goto": [x, z], "tol": 0.4, "timeout": 8,     anda até a posição (2D: [x]) e para;
##    "jump_when": {"axis": "z", "below": 3.6, "hold": 0.6}}   pula ao cruzar uma linha durante o trajeto
##   "actions": {"left": "move_left", ...}          nomes das ações, se diferentes do padrão
## Passos de mouse (entrada REAL por Input.parse_input_event; jogo em 1ª pessoa):
##   {"goto": "perto:mancha"}                       alvo nomeado: o alvo responde lab_point(nome) -> Vector3
##   {"aim": "mancha" | [x,y,z], "frames": 8}       vira a câmera: o alvo responde lab_aim_delta(p) -> px de mouse
##   {"mouse": [dx, dy], "frames": 6}               movimento relativo espalhado em N quadros
##   {"button": "left"|"right", "hold": 0.1}        clique (não bloqueia); "hold": -1 segura até {"release": "left"}
##   {"release": "left"}
##   {"wiggle": [ax, ay], "hz": 4, "ratio": 2, "dur": 3, "until": "metodo"}   Lissajous de mouse (esfregar) até o método do alvo dar true
##   {"wait_until": "metodo", "timeout": 5}         espera o método do alvo dar true
##   {"log": "texto"}                               imprime "LAB passo: texto"
##   {"se_tem": "mancha", "senao_pula": 7}         se o alvo.lab_tem("mancha") for falso, pula as 7 etapas seguintes
## goto 3D contorna obstáculos de forma simples: sem progresso por 0,4 s, anda de lado 0,5 s ("desvio": false desliga).
## Se o alvo tiver lab_input_for(dir_xz) -> (direita, trás), o goto anda relativo à câmera (1ª pessoa).
## Eventos sintéticos saem com device = LAB_DEVICE (-7). Numa janela sem foco (Movie Maker em segundo plano),
## o Godot solta os botões "presos" ao perder o foco; o jogo pode ignorar, em modo lab, eventos de outro device.
## Sem --lab-quit-after, um cenário com "steps" fecha o jogo 0,5 s depois do último passo.
## Log: "GOTO ok <i> ..." ou "GOTO FALHOU <i> ..." para cada passo de trajeto.

var _args: Dictionary = {}
var _events: Array = []
var _steps: Array = []
var _step_i: int = 0
var _step_t: float = 0.0
var _step_jumped: bool = false
var _steps_done_at: float = -1.0
var _holds: Dictionary = {}
var _actions: Dictionary = {"left": "move_left", "right": "move_right", "forward": "move_forward", "back": "move_back", "jump": "jump"}
var _next: int = 0
var _t: float = 0.0
var _target: Node = null
var _file: FileAccess = null
var _quit_after: float = -1.0
const LAB_DEVICE := -7
var _fired: PackedStringArray = []
var _mouse_held: Dictionary = {}   # button_index -> tempo de soltar (-1 = segura)
var _aim_rest: Vector2 = Vector2.ZERO
var _aim_frames: int = 0
var _goal_cache: Variant = null
var _rota: Variant = null       # pontos de passagem (portas) até o alvo, se o alvo souber: lab_rota(de, ate)
var _rota_n := 0
var _prog_t: float = 0.0
var _prog_d: float = 1e9
var _desvio_ate: float = -1.0
# r45b: recuo quando o desvio de lado não resolve (Torre G: o robô ficava 55 s preso na junção da espiral com a
# escadinha, na galeria): sem chegar 10 cm mais perto do ponto por 2,5 s, recua 0,7 s para o ponto anterior; na
# 3ª vez no mesmo ponto, pula para o seguinte
var _melhor_d: float = 1e9
var _melhor_t: float = 0.0
var _recuo_ate: float = -1.0
var _recuos: int = 0
var _wp_ant := Vector2.INF
var _sem_recuo := not ("--lab-recuo" in OS.get_cmdline_user_args())   # r45c: desligado no padrão (na porta ao vento da Mansão o recuo atrapalhava)
var _desvio_lado: float = 1.0


class _Recorder extends Node:
	var probe: Node
	func _physics_process(_delta: float) -> void:
		probe.call("_record")


func _ready() -> void:
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--lab-"):
			var kv: PackedStringArray = a.substr(6).split("=", true, 1)
			_args[kv[0]] = kv[1] if kv.size() > 1 else "true"
	if _args.is_empty():
		set_physics_process(false)
		return
	process_mode = Node.PROCESS_MODE_ALWAYS
	# Entradas ANTES dos nós do jogo (assim is_action_just_pressed funciona no mesmo frame);
	# gravação DEPOIS deles (estado já atualizado), por um nó filho de prioridade alta.
	process_physics_priority = -1000
	var rec := _Recorder.new()
	rec.probe = self
	rec.process_mode = Node.PROCESS_MODE_ALWAYS
	rec.process_physics_priority = 1000
	add_child(rec)
	if _args.has("scenario"):
		_events = _load_scenario(str(_args["scenario"]))
	_quit_after = float(_args.get("quit-after", "-1"))
	var out_path: String = str(_args.get("out", "user://lab_probe.csv"))
	_file = FileAccess.open(out_path, FileAccess.WRITE)
	if _file == null:
		push_error("LabProbe: não foi possível abrir %s" % out_path)
	else:
		_file.store_line("t,x,y,z,vx,vy,vz,on_floor,events")
	print("LabProbe: ativo | eventos=%d | passos=%d | saída=%s" % [_events.size(), _steps.size(), ProjectSettings.globalize_path(out_path)])


func _load_scenario(path: String) -> Array:
	var text: String = FileAccess.get_file_as_string(path)
	var data: Variant = JSON.parse_string(text)
	if typeof(data) != TYPE_DICTIONARY or not ((data as Dictionary).has("events") or (data as Dictionary).has("steps")):
		push_error("LabProbe: cenário inválido em %s (esperado {\"events\": [...]} e/ou {\"steps\": [...]})" % path)
		return []
	var d: Dictionary = data
	if d.has("steps"):
		_steps = d["steps"]
	if d.has("actions"):
		for k: String in (d["actions"] as Dictionary).keys():
			_actions[k] = str(d["actions"][k])
	var events: Array = d.get("events", [])
	events.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return float(a["t"]) < float(b["t"]))
	return events


func _find_target() -> Node:
	var grouped: Array[Node] = get_tree().get_nodes_in_group("lab_target")
	if not grouped.is_empty() and not _args.has("target"):
		return grouped[0]
	var scene: Node = get_tree().current_scene
	if scene == null:
		return null
	var wanted: String = str(_args.get("target", "Player"))
	if scene.name == wanted:
		return scene
	return scene.find_child(wanted, true, false)


func _physics_process(delta: float) -> void:
	_t += delta
	_fired = PackedStringArray()
	while _next < _events.size() and float((_events[_next] as Dictionary)["t"]) <= _t:
		var ev: Dictionary = _events[_next]
		var action: String = str(ev["action"])
		if not InputMap.has_action(action):
			push_warning("LabProbe: ação '%s' não existe no InputMap" % action)
		elif bool(ev.get("pressed", true)):
			Input.action_press(action, float(ev.get("strength", 1.0)))
			_action_event(action, true)
			_fired.append("+" + action)
		else:
			Input.action_release(action)
			_action_event(action, false)
			_fired.append("-" + action)
		_next += 1
	if not _steps.is_empty():
		_run_steps(delta)


# ---------- passos sequenciais (piloto automático) ----------

var _pulou_levar := false


func _run_steps(delta: float) -> void:
	for action: String in _holds.keys():
		if _t >= float(_holds[action]):
			Input.action_release(action)
			_action_event(action, false)
			_fired.append("-" + action)
			_holds.erase(action)
	if _step_i >= _steps.size():
		if _steps_done_at < 0.0:
			_steps_done_at = _t
			print("LabProbe: %d passos concluídos em %.2f s" % [_steps.size(), _t])
			if _quit_after <= 0.0:
				_quit_after = _t + 0.5
		return
	if _target == null or not is_instance_valid(_target):
		_target = _find_target()
	for b: int in _mouse_held.keys():
		if float(_mouse_held[b]) >= 0.0 and _t >= float(_mouse_held[b]):
			_mouse_held.erase(b)
			_mouse_button(b, false)
	# r39c: o alvo pode pedir para largar o que está fazendo e ir levar o artefato (relógio curto; local.lab_urgente_agora)
	if not _pulou_levar and _target != null and is_instance_valid(_target) and _target.has_method("lab_urgente_agora") 			and bool(_target.call("lab_urgente_agora")):
		for k in range(_step_i, _steps.size()):
			if str((_steps[k] as Dictionary).get("log", "")) == "levar ao carro":
				_pulou_levar = true
				for b: int in _mouse_held.keys():
					_mouse_button(b, false)
				_mouse_held.clear()
				print("LAB pula para levar ao carro (passo %d -> %d) t=%.2f" % [_step_i, k, _t])
				_step_i = k
				_step_t = 0.0
				break
	var st: Dictionary = _steps[_step_i]
	var precisa_alvo: bool = st.has("goto") or st.has("aim") or st.has("wiggle") or st.has("wait_until") or st.has("se_tem")
	if precisa_alvo and (_target == null or not is_instance_valid(_target)):
		return
	var primeiro: bool = _step_t == 0.0
	_step_t += delta
	if st.has("wait"):
		if _step_t >= float(st["wait"]):
			_advance()
	elif st.has("press"):
		_hold(str(st["press"]), float(st.get("hold", 0.1)))
		_advance()
	elif st.has("goto"):
		_goto(st)
	elif st.has("se_tem"):
		# r21: pula as próximas N etapas se o alvo diz que não há tarefa desse tipo que valha agora (lab_tem)
		var tem: bool = not _target.has_method("lab_tem") or bool(_target.call("lab_tem", str(st["se_tem"])))
		if not tem:
			print("LAB pulou %s (%d passos) t=%.2f" % [st["se_tem"], int(st.get("senao_pula", 0)), _t])
			_step_i += int(st.get("senao_pula", 0))
		_advance()
	elif st.has("shot"):
		# r40: foto do viewport na resolução da janela (o Movie Maker grava sempre em 640x360)
		get_viewport().get_texture().get_image().save_png(str(st["shot"]))
		print("LAB shot %s" % st["shot"])
		_advance()
	elif st.has("log"):
		print("LAB passo: %s t=%.2f" % [st["log"], _t])
		_advance()
	elif st.has("button"):
		var b: int = MOUSE_BUTTON_RIGHT if str(st["button"]) == "right" else MOUSE_BUTTON_LEFT
		var hold: float = float(st.get("hold", 0.08))
		_mouse_held[b] = (_t + hold) if hold >= 0.0 else -1.0
		_mouse_button(b, true)
		_advance()
	elif st.has("release"):
		var rb: int = MOUSE_BUTTON_RIGHT if str(st["release"]) == "right" else MOUSE_BUTTON_LEFT
		_mouse_held.erase(rb)
		_mouse_button(rb, false)
		_advance()
	elif st.has("aim") or st.has("mouse"):
		if primeiro:
			_aim_frames = maxi(int(st.get("frames", 8)), 1)
			if st.has("mouse"):
				_aim_rest = Vector2(float(st["mouse"][0]), float(st["mouse"][1]))
			else:
				var p: Vector3 = _resolver(st["aim"])
				_aim_rest = _target.call("lab_aim_delta", p) if _target.has_method("lab_aim_delta") else Vector2.ZERO
		var passo: Vector2 = _aim_rest / float(_aim_frames)
		_mouse_motion(passo)
		_aim_rest -= passo
		_aim_frames -= 1
		if _aim_frames <= 0:
			_advance()
	elif st.has("wiggle"):
		var amp: Vector2 = Vector2(float(st["wiggle"][0]), float(st["wiggle"][1]))
		var hz: float = float(st.get("hz", 4.0))
		var a0: float = TAU * hz * (_step_t - delta)
		var a1: float = TAU * hz * _step_t
		var razao: float = float(st.get("ratio", 2.0))
		_mouse_motion(Vector2(amp.x * (sin(a1) - sin(a0)), amp.y * (sin(razao * a1) - sin(razao * a0))))
		var fim: bool = _step_t >= float(st.get("dur", 2.0))
		# "min": o clique anterior só chega ao jogo no próximo quadro de desenho
		if st.has("until") and _step_t >= float(st.get("min", 0.15)) and _target.has_method(str(st["until"])) and bool(_target.call(str(st["until"]))):
			fim = true
		if fim:
			print("LAB wiggle fim em %.2f s (t=%.2f)" % [_step_t, _t])
			_advance()
	elif st.has("wait_until"):
		var ok: bool = _target.has_method(str(st["wait_until"])) and bool(_target.call(str(st["wait_until"])))
		if ok or _step_t > float(st.get("timeout", 5.0)):
			if not ok:
				print("LAB wait_until FALHOU %s" % st["wait_until"])
			_advance()
	else:
		push_warning("LabProbe: passo %d desconhecido: %s" % [_step_i, st])
		_advance()


func _advance() -> void:
	_step_i += 1
	_step_t = 0.0
	_step_jumped = false
	_goal_cache = null
	_rota = null
	_prog_t = 0.0
	_prog_d = 1e9
	_desvio_ate = -1.0
	_melhor_d = 1e9
	_melhor_t = 0.0
	_recuo_ate = -1.0
	_recuos = 0
	_wp_ant = Vector2.INF


func _resolver(alvo: Variant) -> Vector3:
	if alvo is Array:
		var arr: Array = alvo
		return Vector3(float(arr[0]), float(arr[1]), float(arr[2]) if arr.size() > 2 else 0.0)
	if _target != null and _target.has_method("lab_point"):
		return _target.call("lab_point", str(alvo))
	push_warning("LabProbe: alvo sem lab_point para '%s'" % alvo)
	return Vector3.ZERO


func _centro() -> Vector2:
	return get_viewport().get_visible_rect().size * 0.5


func _mascara() -> int:
	var m: int = 0
	for b: int in _mouse_held.keys():
		m |= 1 << (b - 1)
	return m


func _mouse_motion(rel: Vector2) -> void:
	var ev := InputEventMouseMotion.new()
	ev.relative = rel
	ev.screen_relative = rel
	ev.position = _centro()
	ev.global_position = _centro()
	ev.button_mask = _mascara()
	ev.device = LAB_DEVICE
	Input.parse_input_event(ev)


func _mouse_button(b: int, pressed: bool) -> void:
	var ev := InputEventMouseButton.new()
	ev.button_index = b
	ev.pressed = pressed
	ev.position = _centro()
	ev.global_position = _centro()
	ev.button_mask = _mascara()
	ev.device = LAB_DEVICE
	Input.parse_input_event(ev)
	_fired.append(("+" if pressed else "-") + ("mouse_right" if b == MOUSE_BUTTON_RIGHT else "mouse_left"))


func _hold(action: String, seconds: float) -> void:
	if not InputMap.has_action(action):
		push_warning("LabProbe: ação '%s' não existe no InputMap" % action)
		return
	Input.action_press(action, 1.0)
	_action_event(action, true)
	_fired.append("+" + action)
	_holds[action] = _t + seconds


## Também entrega a ação como evento (InputEventAction), para telas que leem _input/_unhandled_input.
func _action_event(action: String, pressed: bool) -> void:
	var ev := InputEventAction.new()
	ev.action = action
	ev.pressed = pressed
	ev.strength = 1.0 if pressed else 0.0
	ev.device = LAB_DEVICE
	Input.parse_input_event(ev)


func _target_pos() -> Vector3:
	if _target is Node3D:
		return (_target as Node3D).global_position
	var p2: Vector2 = (_target as Node2D).global_position
	return Vector3(p2.x, p2.y, 0.0)


func _set_axis(pos_action: String, neg_action: String, value: float) -> void:
	if value > 0.01:
		Input.action_press(pos_action, minf(value, 1.0))
		Input.action_release(neg_action)
	elif value < -0.01:
		Input.action_press(neg_action, minf(-value, 1.0))
		Input.action_release(pos_action)
	else:
		Input.action_release(pos_action)
		Input.action_release(neg_action)


func _release_moves() -> void:
	for k: String in ["left", "right", "forward", "back"]:
		if InputMap.has_action(_actions[k]):
			Input.action_release(_actions[k])


func _goto(st: Dictionary) -> void:
	var goal: Array
	if st["goto"] is String:
		if _goal_cache == null:
			var gp: Vector3 = _resolver(st["goto"])
			_goal_cache = [gp.x, gp.z, gp.y]   # r19: a altura da meta escolhe o andar (lab_rota vertical)
		goal = _goal_cache
	else:
		goal = st["goto"]
	var pos: Vector3 = _target_pos()
	# rota por portas: o alvo devolve os pontos de passagem de sala em sala (lab_rota)
	if _rota == null:
		_rota = []
		if goal.size() > 1 and _target.has_method("lab_rota") and not bool(st.get("direto", false)):   # r45c: "direto" anda em linha reta (teste de vão)
			_rota = _target.call("lab_rota", pos, Vector3(float(goal[0]), float(goal[2]) if goal.size() > 2 else 0.0, float(goal[1])))
		_rota_n = (_rota as Array).size()
		if _rota_n > 0:
			print("ROTA %d: %s" % [_step_i, (_rota as Array).map(func(v: Vector2) -> String: return "(%.1f,%.1f)" % [v.x, v.y])])
	var final_goal := goal
	if not (_rota as Array).is_empty():
		var wp: Vector2 = (_rota as Array)[0]
		var pula := _recuos >= 3 and (_rota as Array).size() > 1
		if Vector2(wp.x - pos.x, wp.y - pos.z).length() < 0.35 or pula:
			if pula:
				print("LAB recuo: pulou o ponto (%.1f,%.1f) t=%.2f" % [wp.x, wp.y, _t])
			_wp_ant = wp
			(_rota as Array).pop_front()
			_prog_t = _step_t
			_prog_d = 1e9
			_melhor_d = 1e9
			_melhor_t = _step_t
			_recuos = 0
		if not (_rota as Array).is_empty():
			wp = (_rota as Array)[0]
			goal = [wp.x, wp.y]
	var dx: float = float(goal[0]) - pos.x
	var dz: float = (float(goal[1]) - pos.z) if goal.size() > 1 else 0.0
	if st.has("jump_when") and not _step_jumped:
		var jw: Dictionary = st["jump_when"]
		var axis: String = str(jw.get("axis", "z"))
		var val: float = pos.x if axis == "x" else (pos.y if axis == "y" else pos.z)
		if (jw.has("below") and val < float(jw["below"])) or (jw.has("above") and val > float(jw["above"])):
			_hold(_actions["jump"], float(jw.get("hold", 0.6)))
			_step_jumped = true
	var dist: float = sqrt(dx * dx + dz * dz)
	var na_rota: bool = not (_rota as Array).is_empty()
	if dist <= float(st.get("tol", 0.4)) and not na_rota:
		_release_moves()
		print("GOTO ok %d -> (%s) em %.2f s%s" % [_step_i, ", ".join(goal.map(func(v: Variant) -> String: return "%.1f" % float(v))), _t, (" (rota %d pontos)" % _rota_n) if _rota_n > 0 else ""])
		_advance()
		return
	if _step_t > float(st.get("timeout", 8.0)) + minf(2.5 * _rota_n, 45.0):   # r21b: rota longa não prende o robô por 2 min
		_release_moves()
		goal = final_goal
		print("GOTO FALHOU %d -> %s | parou em (%.2f, %.2f, %.2f), faltando %.2f m" % [_step_i, goal, pos.x, pos.y, pos.z, dist])
		_advance()
		return
	var s: float = 1.0 if na_rota else clampf(dist / float(st.get("slow_radius", 1.0)), 0.2, 1.0)
	var dir := Vector2(dx, dz).normalized()
	if goal.size() > 1 and bool(st.get("desvio", true)):
		if dist < _melhor_d - 0.1:
			_melhor_d = dist
			_melhor_t = _step_t
		elif _step_t - _melhor_t > 2.5 and _step_t >= _recuo_ate and not _sem_recuo:
			_recuo_ate = _step_t + 0.7
			_recuos += 1
			_melhor_t = _step_t + 0.7
			_melhor_d = 1e9
			print("LAB recuo %d em (%.2f, %.2f, %.2f) t=%.2f" % [_recuos, pos.x, pos.y, pos.z, _t])
		if _step_t < _recuo_ate:
			var volta := Vector2(_wp_ant.x - pos.x, _wp_ant.y - pos.z) if _wp_ant != Vector2.INF else -dir
			dir = volta.normalized() if volta.length() > 0.05 else -dir
			_desvio_ate = -1.0
	# desvio simples (3D, "desvio": true por padrão): sem progresso por 0,4 s, contorna pelo lado por 0,5 s
	if goal.size() > 1 and bool(st.get("desvio", true)):
		if _step_t - _prog_t > 0.4:
			if dist > _prog_d - 0.05:
				_desvio_ate = _step_t + 0.5
				_desvio_lado = -_desvio_lado
			_prog_t = _step_t
			_prog_d = dist
		if _step_t < _desvio_ate and _step_t >= _recuo_ate:
			dir = (dir * 0.3 + Vector2(-dir.y, dir.x) * _desvio_lado).normalized()
	# "olhar": true — vira a câmera aos poucos para onde anda (carregando, o objeto vai na frente e não bate)
	if bool(st.get("olhar", false)) and goal.size() > 1 and _target.has_method("lab_aim_delta"):
		var olho := Vector3(pos.x + dir.x * 3.0, 0.9, pos.z + dir.y * 3.0)
		var dd: Vector2 = _target.call("lab_aim_delta", olho)
		_mouse_motion(dd.limit_length(float(st.get("giro_px", 6.0))))
		if absf(dd.x) > 60.0:
			s = minf(s, 0.25)   # vira primeiro, anda devagar enquanto isso
	s = minf(s, float(st.get("vel_max", 1.0)))   # r21c: "vel_max" limita a velocidade do passo (carregar o artefato na espiral)
	if _target.has_method("lab_input_for"):
		dir = _target.call("lab_input_for", dir)
	_set_axis(_actions["right"], _actions["left"], dir.x * s)
	if goal.size() > 1:
		_set_axis(_actions["back"], _actions["forward"], dir.y * s)


func _record() -> void:
	if _target == null or not is_instance_valid(_target):
		_target = _find_target()
	if _file != null and _target != null:
		var p: Vector3 = Vector3.ZERO
		var v: Vector3 = Vector3.ZERO
		if _target is Node3D:
			p = (_target as Node3D).global_position
		elif _target is Node2D:
			var p2: Vector2 = (_target as Node2D).global_position
			p = Vector3(p2.x, p2.y, 0.0)
		if _target is CharacterBody3D:
			v = (_target as CharacterBody3D).velocity
		elif _target is CharacterBody2D:
			var v2: Vector2 = (_target as CharacterBody2D).velocity
			v = Vector3(v2.x, v2.y, 0.0)
		elif _target is RigidBody3D:
			v = (_target as RigidBody3D).linear_velocity
		elif _target is RigidBody2D:
			var r2: Vector2 = (_target as RigidBody2D).linear_velocity
			v = Vector3(r2.x, r2.y, 0.0)
		var floor_flag: int = 1 if (_target.has_method("is_on_floor") and _target.call("is_on_floor")) else 0
		_file.store_line("%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%d,%s" % [_t, p.x, p.y, p.z, v.x, v.y, v.z, floor_flag, " ".join(_fired)])

	if _quit_after > 0.0 and _t >= _quit_after:
		_finish()


func _finish() -> void:
	if _file != null:
		_file.flush()
		_file.close()
		_file = null
	print("LabProbe: concluído em %.2f s" % _t)
	get_tree().quit()
