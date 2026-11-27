class_name Chama
extends Node3D
## r32 (D073): fogo de verdade embaixo da caldeira/fornalha: 2 quads cruzados com 4 quadros de chama em pixel art
## (PROVISÓRIO, gerado aqui até chegarem os quadros da arte), emissivo, recorte de alpha, sem luz nova.
## Também a fumaça: 5 "baforadas" billboard que sobem, crescem e somem (troca a caixa translúcida que não se entendia).

const QUADROS_ARTE := "res://assets/modelos/porto/fogo/fogo_caldeira_%d.png"   # os 6 quadros da arte (32 x 48); sem eles, os provisórios
var _mats: Array = []
var _quadros: Array = []
var _t := 0.0
var intensidade := 1.0      # 0..1: escala da chama (abafada na cheia)
var _baforadas: Array = []
var _mat_fumaca: StandardMaterial3D
var cor_fumaca := Color(0.2, 0.18, 0.16, 0.55)
var fumaca_ligada := false
var fumaca_base := 1.1      # m acima da base da chama (o nó "fumaca" da caldeira)
var chama_ligada := true
var altura := 1.0          # r37 (D075): a chama do caldeirão do Porto ficou menor
var largura := 1.0          # r32b: escala da largura das línguas (o tacho do Porto é mais largo que 0,5 m)    # r32 (arte r4): na cheia a chama some e fica só a brasa
var _quadros_fumaca: Array = []
var sem_brasa := false      # r36: só a fumaça (a chaminé da Mansão)
var _brasa_q: Array = []
var _brasa_mat: StandardMaterial3D
var _brasa_no: MeshInstance3D
const PASSO_CHAMA := 0.10   # s por quadro (RELATORIO-ARTE r4 §4)
const PASSO_FUMACA := 0.25


static func _quadro(k: int) -> ImageTexture:
	var w := 16
	var h := 24
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)
	var rng := RandomNumberGenerator.new()
	rng.seed = 77 + k * 13
	var cores := [Color("#ffe9a0"), Color("#ffb53a"), Color("#f2661c"), Color("#a8260e")]
	for y in h:
		var yy := float(h - 1 - y) / float(h)   # 0 embaixo, 1 em cima
		var larg := (1.0 - yy) * 7.5 + 0.5
		var desl := sin(yy * 6.0 + k * 1.6) * 1.6 * yy
		for x in w:
			var dx := absf(x + 0.5 - (w * 0.5 + desl))
			var ruido := rng.randf_range(-1.2, 1.2)
			if dx < larg + ruido * yy:
				var core := dx / maxf(larg, 0.5)
				var ci := clampi(int(core * 2.2 + yy * 1.6), 0, 3)
				img.set_pixel(x, y, cores[ci])
	return ImageTexture.create_from_image(img)


func _ready() -> void:
	for k in 6:
		var cam := QUADROS_ARTE % k
		if ResourceLoader.exists(cam):
			_quadros.append(load(cam))
	if _quadros.is_empty():
		for k2 in 4:
			_quadros.append(_quadro(k2))
	for r in 2:
		var mi := MeshInstance3D.new()
		var q := QuadMesh.new()
		q.size = Vector2(0.5, 0.75)
		q.center_offset = Vector3(0, 0.375, 0)
		mi.mesh = q
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		m.alpha_scissor_threshold = 0.5
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		m.albedo_texture = _quadros[r]
		m.emission_enabled = true
		m.emission_texture = _quadros[r]
		m.emission = Color(1, 1, 1)
		m.emission_energy_multiplier = 1.3   # r32c: o miolo estourava em branco de perto
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.rotation_degrees.y = 45.0 + 90.0 * r
		add_child(mi)
		_mats.append(m)
	# r32 (arte r4): leito de brasa deitado (32 x 16 px = 0,5 x 0,25 m), alterna a cada 0,4 s
	for k in 2:
		var cb := "res://assets/modelos/porto/fogo/brasa_%d.png" % k
		if ResourceLoader.exists(cb):
			_brasa_q.append(load(cb))
	if _brasa_q.size() == 2 and not sem_brasa:
		_brasa_no = MeshInstance3D.new()
		var pb := PlaneMesh.new()
		pb.size = Vector2(0.5, 0.25)
		_brasa_no.mesh = pb
		_brasa_mat = StandardMaterial3D.new()
		_brasa_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		_brasa_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		_brasa_mat.alpha_scissor_threshold = 0.5
		_brasa_mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		_brasa_mat.albedo_texture = _brasa_q[0]
		_brasa_mat.emission_enabled = true
		_brasa_mat.emission_texture = _brasa_q[0]
		_brasa_mat.emission = Color(1, 1, 1)
		_brasa_mat.emission_energy_multiplier = 1.6
		_brasa_no.material_override = _brasa_mat
		_brasa_no.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_brasa_no.position = Vector3(0, 0.01, 0)
		_brasa_no.name = "brasa_leito"
		add_child(_brasa_no)
	for k in 4:
		var cf := "res://assets/modelos/porto/fogo/fumaca_%d.png" % k
		if ResourceLoader.exists(cf):
			_quadros_fumaca.append(load(cf))
	# fumaça: textura redonda e macia em pixels
	var fi := Image.create(16, 16, false, Image.FORMAT_RGBA8)
	for y in 16:
		for x in 16:
			var d := Vector2(x - 7.5, y - 7.5).length() / 7.5
			if d < 1.0:
				fi.set_pixel(x, y, Color(1, 1, 1, clampf((1.0 - d) * 1.4, 0.0, 1.0)))
	_mat_fumaca = StandardMaterial3D.new()
	_mat_fumaca.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_mat_fumaca.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_mat_fumaca.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	_mat_fumaca.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_mat_fumaca.albedo_texture = ImageTexture.create_from_image(fi)
	_mat_fumaca.vertex_color_use_as_albedo = false
	if _quadros_fumaca.size() == 4:
		# a fumaça da arte (32 x 48 = 0,5 x 0,75 m, cinza neutro que o jogo tinge), recorte de alpha
		_mat_fumaca.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		_mat_fumaca.albedo_texture = _quadros_fumaca[0]
	for k in 5:
		var b := MeshInstance3D.new()
		var q2 := QuadMesh.new()
		q2.size = Vector2(0.34, 0.5) if _quadros_fumaca.size() == 4 else Vector2(0.5, 0.5)
		b.mesh = q2
		b.material_override = _mat_fumaca.duplicate()
		b.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		b.visible = false
		add_child(b)
		_baforadas.append({"no": b, "fase": k / 5.0})


func _process(delta: float) -> void:
	_t += delta
	var f := int(_t / PASSO_CHAMA)
	if _brasa_no:
		var tb: Texture2D = _brasa_q[int(_t / 0.4) % 2]
		_brasa_mat.albedo_texture = tb
		_brasa_mat.emission_texture = tb
		_brasa_mat.emission_energy_multiplier = 1.1 if chama_ligada else 0.6
	for i in _mats.size():
		var tx: Texture2D = _quadros[(f + i * 2) % _quadros.size()]
		(_mats[i] as StandardMaterial3D).albedo_texture = tx
		(_mats[i] as StandardMaterial3D).emission_texture = tx
	var s := maxf(intensidade, 0.05)
	for c: Node in get_children():
		if c is MeshInstance3D and (c as MeshInstance3D).material_override in _mats:
			(c as MeshInstance3D).visible = chama_ligada
			(c as MeshInstance3D).scale = Vector3(s * largura, s * altura * (0.9 + 0.1 * sin(_t * 9.0)), s * largura)
	for b: Dictionary in _baforadas:
		var no: MeshInstance3D = b["no"]
		no.visible = fumaca_ligada
		if not fumaca_ligada:
			continue
		var ph := fposmod(_t * 0.35 + float(b["fase"]), 1.0)
		no.position = Vector3(sin(ph * 5.0 + float(b["fase"]) * 9.0) * 0.12, fumaca_base + ph * 1.6, 0)
		no.scale = Vector3.ONE * (0.6 + ph * 1.6)
		var m: StandardMaterial3D = no.material_override
		if _quadros_fumaca.size() == 4:
			# r32c: a escura lia como coluna de cruzes (opaca, recortada, mesmo tamanho): agora meia-transparente,
			# menor embaixo e crescendo com a altura, e derivando de lado com o vento
			m.albedo_texture = _quadros_fumaca[(int(_t / PASSO_FUMACA) + int(float(b["fase"]) * 5.0)) % 4]
			m.albedo_color = Color(cor_fumaca.r, cor_fumaca.g, cor_fumaca.b, 0.55 * (1.0 - ph) * minf(1.0, ph * 6.0))
			no.position = Vector3(ph * ph * 1.1 + sin(ph * 4.0 + float(b["fase"]) * 9.0) * 0.08, fumaca_base + ph * 1.8, ph * 0.3)
			no.scale = Vector3.ONE * (0.45 + ph * 1.4)
			continue
		m.albedo_color = Color(cor_fumaca.r, cor_fumaca.g, cor_fumaca.b, cor_fumaca.a * (1.0 - ph))
