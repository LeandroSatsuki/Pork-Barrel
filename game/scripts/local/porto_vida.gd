extends Node3D
## r37 (D078): vida no mar do Porto. PROVISÓRIO até a arte mandar os quadros:
## - gaivotas em silhueta (V escuro, 2 quadros de asa) em 3 bandos que dão voltas ao longe, sobre o mar;
## - de 20 a 60 s, um golfinho salta a 30–70 m, num arco de 1,3 s, com espirro de espuma na entrada e na saída.
## Sem luz, sem sombra, sem colisão; billboards com recorte de alfa (1 material por tipo).
## Quando chegarem os quadros da arte (gaivota_0..1.png e golfinho_0..2.png em assets/modelos/porto/vida/),
## eles entram no lugar das imagens geradas aqui sem mexer no resto.

const DIR_VIDA := "res://assets/modelos/porto/vida/"

var _bandos: Array = []      # {centro, raio, alt, vel, fase, aves: [{no, off, bat}]}
var _mat_gaivota: Array = [] # 2 materiais (asa em cima / embaixo)
var _golfinho: MeshInstance3D
var _mat_golf: StandardMaterial3D
var _espirro: MeshInstance3D
var _mat_esp: StandardMaterial3D
var _rng := RandomNumberGenerator.new()
var _prox := 12.0
var _salto := -1.0
var _salto_de := Vector3.ZERO
var _salto_dir := Vector3.RIGHT
var _t := 0.0
var nivel := -1.0             # nível da água (o Porto atualiza)
var _q_gaivota: Array = []    # r38 (arte r6): vida/gaivota_0..3.png (asa em cima, meio, embaixo, meio)
var _q_golf: Array = []       # r38 (arte r6): vida/golfinho_0..7.png (o salto inteiro, linha d'água na linha 34 de 40)


func _ready() -> void:
	_rng.seed = 7071
	for k in 4:
		var tg := _arte("gaivota_%d" % k)
		if tg:
			_q_gaivota.append(tg)
	for k in 8:
		var tf := _arte("golfinho_%d" % k)
		if tf:
			_q_golf.append(tf)
	if _q_gaivota.size() == 4:
		for k in 4:
			_mat_gaivota.append(_mat(_q_gaivota[k], 1.0))
	else:
		_q_gaivota = []
		for k in 2:
			_mat_gaivota.append(_mat(_tex_gaivota(k), 1.0))
	var centros := [Vector3(-25, 0, -55), Vector3(30, 0, -70), Vector3(5, 0, -110)]
	for b in 3:
		var bando := {"centro": centros[b], "raio": 14.0 + 8.0 * b, "alt": 13.0 + 4.0 * b,
			"vel": (0.10 + 0.03 * b) * (1.0 if b % 2 == 0 else -1.0), "fase": b * 2.1, "aves": []}
		for i in 4 + b:
			var mi := MeshInstance3D.new()
			var q := QuadMesh.new()
			q.size = (Vector2(1.6, 0.8) if not _q_gaivota.is_empty() else Vector2(1.1, 0.55)) * (1.0 - 0.15 * b)
			mi.mesh = q
			mi.material_override = _mat_gaivota[0]
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			mi.name = "gaivota"
			add_child(mi)
			(bando["aves"] as Array).append({"no": mi, "off": Vector3(_rng.randf_range(-3, 3), _rng.randf_range(-1.2, 1.2), _rng.randf_range(-3, 3)),
				"ang": float(i) * 0.12, "bat": _rng.randf_range(0.0, 1.0)})
		_bandos.append(bando)
	_golfinho = MeshInstance3D.new()
	var qg := QuadMesh.new()
	qg.size = Vector2(4.0, 2.5) if _q_golf.size() == 8 else Vector2(3.0, 1.2)
	_golfinho.mesh = qg
	_mat_golf = _mat(_q_golf[0] if _q_golf.size() == 8 else _tex_golfinho(), 0.0)
	_mat_golf.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y if _q_golf.size() == 8 else BaseMaterial3D.BILLBOARD_DISABLED
	_golfinho.material_override = _mat_golf
	_golfinho.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_golfinho.visible = false
	_golfinho.name = "golfinho"
	add_child(_golfinho)
	_espirro = MeshInstance3D.new()
	var qe := QuadMesh.new()
	qe.size = Vector2(1.6, 0.9)
	_espirro.mesh = qe
	_mat_esp = _mat(_tex_espirro(), 1.0)
	_espirro.material_override = _mat_esp
	_espirro.visible = false
	_espirro.name = "espirro"
	add_child(_espirro)
	_prox = _rng.randf_range(3.0, 8.0)   # r37b: o 1º salto cedo (o crítico não viu nenhum em ~40 s de janelas curtas)
	if Jogo.lab.has("golfinho-ja"):
		_prox = float(Jogo.lab["golfinho-ja"]) if str(Jogo.lab["golfinho-ja"]).is_valid_float() else 1.0


func _mat(tx: Texture2D, bill: float) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	m.alpha_scissor_threshold = 0.5
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	m.albedo_texture = tx
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	if bill > 0.0:
		m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	return m


static func _arte(nome: String) -> Texture2D:
	var cam := DIR_VIDA + nome + ".png"
	return load(cam) as Texture2D if ResourceLoader.exists(cam) else null


## Gaivota em V (16 x 8 px): quadro 0 asa em cima, 1 asa embaixo.
func _tex_gaivota(k: int) -> Texture2D:
	var a := _arte("gaivota_%d" % k)
	if a:
		return a
	var img := Image.create(16, 8, false, Image.FORMAT_RGBA8)
	var c := Color(0.22, 0.24, 0.28)
	for x in 16:
		var d := absi(x - 8)
		var y := (4 - d / 2) if k == 0 else (2 + d / 3)
		if d <= 7:
			img.set_pixel(x, clampi(y, 0, 7), c)
			if d < 3:
				img.set_pixel(x, clampi(y + 1, 0, 7), c)
	img.set_pixel(8, 4 if k == 0 else 3, c)
	return ImageTexture.create_from_image(img)


## Golfinho de lado (32 x 13 px), cinza-azulado, barriga clara.
func _tex_golfinho() -> Texture2D:
	var a := _arte("golfinho_0")
	if a:
		return a
	var img := Image.create(32, 13, false, Image.FORMAT_RGBA8)
	var dorso := Color(0.30, 0.38, 0.48)
	var barriga := Color(0.72, 0.76, 0.80)
	for x in 32:
		var u := float(x) / 31.0
		var meia := 4.6 * sin(clampf(u * 1.15, 0.0, 1.0) * PI) + 0.6
		if u > 0.86:
			meia = 0.9
		var cy := 6.0
		for y in 13:
			var dy := float(y) - cy
			if absf(dy) <= meia:
				img.set_pixel(x, y, barriga if dy > meia * 0.25 else dorso)
	for y in 3:   # nadadeira dorsal
		for x in range(14 - y, 18 - y):
			img.set_pixel(x, 1 + y, dorso)
	for y in 13:  # cauda
		if absi(y - 6) >= 2 and absi(y - 6) <= 5:
			img.set_pixel(30, y, dorso)
			img.set_pixel(31, y, dorso)
	img.set_pixel(5, 5, Color(0.08, 0.08, 0.1))
	return ImageTexture.create_from_image(img)


func _tex_espirro() -> Texture2D:
	var a := _arte("espirro")
	if a:
		return a
	var img := Image.create(16, 9, false, Image.FORMAT_RGBA8)
	var c := Color(0.95, 0.98, 1.0)
	for x in 16:
		var h := int(8.0 * (1.0 - absf(x - 7.5) / 8.0) * (0.6 + 0.4 * absf(sin(x * 1.7))))
		for y in range(8 - h, 9):
			img.set_pixel(x, y, c)
	return ImageTexture.create_from_image(img)


func _process(delta: float) -> void:
	_t += delta
	var quadro := int(_t / 0.18) % 2
	for b: Dictionary in _bandos:
		var ang: float = float(b["fase"]) + _t * float(b["vel"])
		var r: float = b["raio"]
		for av: Dictionary in b["aves"]:
			var a2: float = ang - float(av["ang"]) * signf(float(b["vel"]))
			var p: Vector3 = (b["centro"] as Vector3) + Vector3(cos(a2) * r, float(b["alt"]) + sin(_t * 0.7 + a2) * 0.8, sin(a2) * r) + (av["off"] as Vector3)
			var mi: MeshInstance3D = av["no"]
			mi.position = p
			if _mat_gaivota.size() == 4:
				var fq := int((_t + float(av["bat"])) * 7.0) % 4   # r38: 4 quadros da arte a 7 por segundo
				mi.material_override = _mat_gaivota[fq]
			else:
				var bat := int((_t + float(av["bat"])) / 0.22) % 3   # bate 2 quadros e plana 1
				mi.material_override = _mat_gaivota[0 if bat == 2 else quadro]
	# golfinho
	if _salto < 0.0:
		_prox -= delta
		if _prox <= 0.0:
			var ang2 := _rng.randf_range(-2.3, -0.8)   # sobre o mar (z negativo), à frente do cais
			var dist := _rng.randf_range(60.0, 110.0) if _q_golf.size() == 8 else _rng.randf_range(22.0, 45.0)
			_salto_de = Vector3(8.0 + cos(ang2) * dist, nivel, sin(ang2) * dist - 12.0)
			var dd := _rng.randf_range(0.0, TAU)
			_salto_dir = Vector3(cos(dd), 0, sin(dd))
			_salto = 0.0
			_golfinho.visible = true
			if _q_golf.is_empty():
				_espirro_em(_salto_de)
			Jogo.log_lab("LAB golfinho salta em %s" % _salto_de.snapped(Vector3.ONE * 0.1))
	else:
		_salto += delta
		if _q_golf.size() == 8:
			# r38 (arte r6): o salto está nos 8 quadros (10 por segundo); o cartão fica parado na água, de frente
			var fq2 := int(_salto * 10.0)
			if fq2 >= 8:
				_golfinho.visible = false
				_salto = -1.0
				_prox = _rng.randf_range(15.0, 45.0)
			else:
				_mat_golf.albedo_texture = _q_golf[fq2]
				_golfinho.position = _salto_de + Vector3(0, 2.5 * (0.5 - 34.0 / 40.0) * -1.0, 0)
			return
		var dur := 1.3
		var u := _salto / dur
		if u >= 1.0:
			_golfinho.visible = false
			_espirro_em(_salto_de + _salto_dir * 4.0)
			_salto = -1.0
			_prox = _rng.randf_range(15.0, 45.0)
		else:
			var h := 4.0 * 1.8 * u * (1.0 - u)
			var pos := _salto_de + _salto_dir * 4.0 * u + Vector3(0, h - 0.3, 0)
			_golfinho.position = pos
			# de lado para a câmera: o quad olha o cais; a inclinação segue o arco
			var cam := get_viewport().get_camera_3d()
			var olhar := (cam.global_position - pos) if cam else Vector3(0, 0, 1)
			olhar.y = 0.0
			var inc := atan2(4.0 * 1.8 * (1.0 - 2.0 * u), 4.0)
			_golfinho.basis = Basis.looking_at(-olhar.normalized(), Vector3.UP) * Basis(Vector3(0, 0, 1), -inc if _salto_dir.dot(olhar.cross(Vector3.UP)) > 0.0 else inc)
	if _espirro.visible:
		var e := _t - float(_espirro.get_meta("t0", 0.0))
		_espirro.scale = Vector3.ONE * (0.6 + e * 1.2)
		_mat_esp.albedo_color.a = 1.0
		if e > 0.5:
			_espirro.visible = false


func _espirro_em(p: Vector3) -> void:
	_espirro.position = p + Vector3(0, 0.35, 0)
	_espirro.set_meta("t0", _t)
	_espirro.visible = true
