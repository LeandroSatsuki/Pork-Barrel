class_name PortaVao
extends Node3D
## r39 (D082 item 3, CR-10 = D077): porta num vão de passagem. Abre e fecha no clique em 0,45 s, só com a mão
## livre (com algo na mão, o clique arremessa, como antes). A colisão anda com a folha (AnimatableBody3D).
## O vento (CR-10) fecha a porta aberta: aviso de 0,6 s (a folha balança e range), batida com som e pó.
## Nunca tranca, nunca quebra nada, nunca desfaz conserto.
## Robô: chegando perto de uma porta fechada, abre (0,45 s parado) e segue.

const T_ABRIR := 0.45
const T_AVISO := 0.6

var folhas: Array = []        # [{"no": Node3D (pivô na dobradiça), "aberto": graus}]
var aberta := true
var vento := true             # CR-10: só portas de vão de passagem
var nome := "porta"
var t_passou := -99.0         # última passagem do jogador (o vento espera 10 s)
var t_vento := 0.0            # próximo sorteio do vento
var _tw: Tween
var _avisando := false
var _rng := RandomNumberGenerator.new()
var local: Node = null        # o Local (para o puf de pó da batida)


## Uma folha: pivô na dobradiça, a malha (visual) e uma caixa de colisão (largura, altura, espessura) que gira junto.
## `centro_local` é o centro da folha no referencial do pivô (com a porta fechada).
func folha(pivo: Node3D, visual: Node3D, tam: Vector3, centro_local: Vector3, aberto_graus: float) -> void:
	add_child(pivo)
	if visual:
		pivo.add_child(visual)
	var corpo := AnimatableBody3D.new()
	corpo.sync_to_physics = false
	corpo.collision_layer = 1
	corpo.collision_mask = 0
	corpo.set_meta("porta", self)
	var cs := CollisionShape3D.new()
	var bx := BoxShape3D.new()
	bx.size = tam
	cs.shape = bx
	corpo.add_child(cs)
	pivo.add_child(corpo)
	corpo.position = centro_local
	folhas.append({"no": pivo, "aberto": aberto_graus})
	pivo.rotation_degrees.y = aberto_graus if aberta else 0.0


func _ready() -> void:
	_rng.seed = hash([nome, global_position])
	t_vento = _rng.randf_range(25.0, 40.0)


func porta_operavel() -> bool:
	return true


## Clique do jogador (ou do robô).
func alternar_porta() -> void:
	por(not aberta)


func por(abrir: bool, pelo_vento := false) -> void:
	if abrir == aberta and not _avisando:
		return
	aberta = abrir
	_avisando = false
	if _tw and _tw.is_valid():
		_tw.kill()
	_tw = create_tween().set_parallel(true)
	for f: Dictionary in folhas:
		var alvo := float(f["aberto"]) if abrir else 0.0
		_tw.tween_property(f["no"], "rotation_degrees:y", alvo, 0.18 if pelo_vento else T_ABRIR) \
			.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN if pelo_vento else Tween.EASE_OUT)
	if pelo_vento:
		_tw.chain().tween_callback(_batida)
	else:
		Som.tocar("pegar", 0.6 if abrir else 0.5, -8.0)
	Jogo.log_lab("LAB porta %s %s%s" % [nome, "abriu" if abrir else "fechou", " (vento)" if pelo_vento else ""])


## CR-10: 0,6 s de aviso (a folha balança e range), depois bate.
func vento_fecha() -> void:
	if not aberta or _avisando:
		return
	_avisando = true
	Som.tocar("pegar", 0.35, -12.0)   # o rangido
	if _tw and _tw.is_valid():
		_tw.kill()
	_tw = create_tween()
	_tw.tween_method(_balanco, 0.0, 1.0, T_AVISO)
	_tw.tween_callback(func() -> void: por(false, true))


func _balanco(k: float) -> void:
	for f: Dictionary in folhas:
		var a := float(f["aberto"])
		(f["no"] as Node3D).rotation_degrees.y = a - signf(a) * sin(k * TAU * 2.0) * 7.0 * (0.4 + k)


func _batida() -> void:
	Som.tocar("martelo", 0.55, -4.0)
	if local and local.has_method("puf_em"):
		local.puf_em(global_position + Vector3(0, 0.15, 0))


## Centro do vão no chão (para o vento e o robô).
func centro() -> Vector3:
	return global_position
