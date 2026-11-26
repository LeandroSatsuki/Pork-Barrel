class_name Mancha
extends Node3D
## Prova "mancha" (esfregar): um quad colorido do sinistro com máscara de sujeira (ImageTexture).
## Só o MOVIMENTO do cursor apaga: cada carimbo do pincel (raio Feel.pincel) tira alpha dos pixels.
## Fecha a Feel.fecha_em (96%) de uma vez, com estalo. A brasa (dragão) é uma mancha pequena que cresce.

var d: Dictionary
var local: Node
var valor := 0
var tipo := "mancha"
var fechada := false
var t_inicio := -1.0
var brasa := false
var brasa_t := 0.0
var w := 1.0
var h := 1.0
var cor: Color

var _rw := 0
var _rh := 0
var _px: PackedByteArray
var _alpha: PackedFloat32Array
var _total := 0.0
var _resto := 0.0
var _img: Image
var _tex: ImageTexture
var _mat: ShaderMaterial
const SHADER := preload("res://scripts/local/mancha.gdshader")
var _sujo := false
var _destaque := false
var _brilho := false
var _t := 0.0
var _espuma: Array = []   # [Vector2 px, tempo restante]


var _quad: MeshInstance3D
var base_img: Image = null   # arte r05 (gosma): RGB e alpha da textura; a máscara de esfregar recorta por cima


func setup(dados: Dictionary, loc: Node, cor_base: Color, seed_forma: int, base: Image = null) -> void:
	base_img = base
	d = dados
	local = loc
	valor = int(d["valor"])
	brasa = d["tipo"] == "brasa"
	cor = cor_base
	var tam: Vector3 = d["tam"]
	w = tam.x
	h = tam.y
	var n: Vector3 = d["normal"]
	var ref := Vector3.UP if absf(n.y) < 0.9 else Vector3(0, 0, -1)
	var x := ref.cross(n).normalized()
	var y := n.cross(x).normalized()
	var b := Basis(x, y, n)
	b = b.rotated(n, float(d.get("rot", 0.0)))
	transform = Transform3D(b, (d["pos"] as Vector3) + n * (0.006 + 0.0009 * (int(d["id"]) % 9)))
	_mascara(seed_forma)
	var q := MeshInstance3D.new()
	_quad = q
	var qm := QuadMesh.new()
	qm.size = Vector2(w, h)
	q.mesh = qm
	# r12a: shader próprio (máscara + dissolve por limiar no uniform "corte", sem reenviar textura)
	_mat = ShaderMaterial.new()
	_mat.shader = SHADER
	_mat.set_shader_parameter("mascara", _tex)
	_mat.set_shader_parameter("emissao", _emissao_base())
	_mat.set_shader_parameter("energia", 0.9 if brasa else 0.3)
	_mat.set_shader_parameter("res", Vector2(_rw, _rh))
	_mat.set_shader_parameter("semente", float(int(d.get("id", 0)) * 13 + 5))
	_mat.render_priority = int(d["id"]) % 20
	q.material_override = _mat
	q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(q)
	var area := Area3D.new()
	area.collision_layer = 2
	area.collision_mask = 0
	area.monitoring = false
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(w * 0.85, h * 0.85, 0.06)
	cs.shape = bs
	area.add_child(cs)
	area.set_meta("prova", self)
	add_child(area)


## Prova se lê de longe: mancha escura (fuligem) ganha um brilho azul-tinta próprio.
func _emissao_base() -> Color:
	return cor.lightened(0.3) if cor.get_luminance() < 0.2 else cor


func verbo() -> String:
	return "v_esfregar"


func pos_mundo() -> Vector3:
	return global_position


func sup() -> String:
	return str(d.get("sup", "chao"))


func area_m2() -> float:
	var pxm := Feel.f("mancha_px_m")
	return _total / (pxm * pxm)


func fracao_limpa() -> float:
	return 1.0 - _resto / maxf(_total, 0.0001)


func destacar(on: bool) -> void:
	_destaque = on


func brilhar(on: bool) -> void:
	_brilho = on


func _process(delta: float) -> void:
	_t += delta
	var base := 0.9 if brasa else 0.3
	var e := base
	if _destaque or _brilho:
		# contorno que pulsa: a cor clareia (lê também na fuligem escura)
		e = base + 0.9 * (0.5 + 0.5 * sin(_t * TAU * Feel.f("pulso_hz")))
		_mat.set_shader_parameter("emissao", cor.lightened(0.45))
	else:
		_mat.set_shader_parameter("emissao", _emissao_base())
	if brasa:
		e += 0.4 * sin(_t * 9.0)
	_mat.set_shader_parameter("energia", e)
	if not _espuma.is_empty():
		var vivos: Array = []
		for s: Array in _espuma:
			s[1] = float(s[1]) - delta
			if float(s[1]) > 0.0:
				_carimbo(s[0], Feel.f("esfregar_forca") * 0.12, false)
				vivos.append(s)
		_espuma = vivos
		_checar()
	if _diss_t >= 0.0:
		_dissolver(delta)
	if _sujo:
		_img.set_data(_rw, _rh, false, Image.FORMAT_RGBA8, _px)
		_tex.update(_img)
		_sujo = false


## Mundo -> pixel da máscara.
func ponto_px(mundo: Vector3) -> Vector2:
	var l := global_transform.affine_inverse() * mundo
	var pxm := Feel.f("mancha_px_m")
	return Vector2((l.x + w * 0.5) * pxm, (h * 0.5 - l.y) * pxm)


## Interseção de um raio com o plano da mancha (para o cursor do esfregão).
func raio_no_plano(origem: Vector3, dir: Vector3) -> Variant:
	var pl := Plane(global_transform.basis.z.normalized(), global_position)
	return pl.intersects_ray(origem, dir)


## Esfrega um segmento (do ponto anterior ao atual, em pixels). Só movimento limpa.
func esfregar(de: Vector2, para: Vector2) -> float:
	if fechada:
		return 0.0
	if t_inicio < 0.0:
		t_inicio = local.t_local
	var pxm := Feel.f("mancha_px_m")
	var passo := maxf(Feel.f("esfregar_passo") * pxm, 0.5)
	var dist := de.distance_to(para)
	var n := int(floor(dist / passo))
	var antes := _resto
	for k in range(1, n + 1):
		var p := de.lerp(para, float(k) / maxf(n, 1))
		_carimbo(p, Feel.f("esfregar_forca"), true)
	_checar()
	return antes - _resto


## Botas de Espuma: limpa no ponto do mundo com um raio dado.
func esfregar_mundo(p: Vector3, raio: float, forca: float) -> void:
	if fechada:
		return
	if t_inicio < 0.0:
		t_inicio = local.t_local
	_carimbo(ponto_px(p), forca, false, raio)
	_checar()


func _carimbo(c: Vector2, forca: float, espuma: bool, raio_m := -1.0) -> void:
	if d.has("grude_de"):
		forca *= Feel.f("grude_forca_mult")   # r30 (CR-06): a poça de grude é grossa (2,0–2,4 s)
	if local.mare != null:
		forca *= local.mare.mult_esfregar(global_position)   # r28: a maresia sai na metade da velocidade na cheia
	var pxm := Feel.f("mancha_px_m")
	var r := (Feel.f("pincel") if raio_m < 0.0 else raio_m) * pxm
	if raio_m < 0.0:
		r *= float(local.nv("esfregao_nv", "esfregao"))   # r25: esfregão melhorado (loja)
	var x0 := maxi(int(c.x - r), 0)
	var x1 := mini(int(c.x + r) + 1, _rw)
	var y0 := maxi(int(c.y - r), 0)
	var y1 := mini(int(c.y + r) + 1, _rh)
	if x0 >= x1 or y0 >= y1:
		return
	var r2 := r * r
	for y in range(y0, y1):
		for x in range(x0, x1):
			var dx := x + 0.5 - c.x
			var dy := y + 0.5 - c.y
			var dd := dx * dx + dy * dy
			if dd >= r2:
				continue
			var i := y * _rw + x
			var a := _alpha[i]
			if a <= 0.0:
				continue
			var na := maxf(0.0, a - forca * (1.0 - 0.5 * dd / r2))
			_alpha[i] = na
			_resto -= a - na
			_px[i * 4 + 3] = int(na * 255.0)
	_sujo = true
	if espuma and local.tem_no("espuma_teimosa"):
		_espuma.append([c, Feel.f("espuma_t")])


var marcos := {}


func _checar() -> void:
	var fr := fracao_limpa()
	for m: float in [0.5, 0.8, 0.9]:
		if fr >= m and not marcos.has(m):
			marcos[m] = local.t_local - t_inicio
	if not fechada and fr >= Feel.f("fecha_em"):
		local.fechar(self, "esfregar")


## Some de vez com estalo e brilho (chamado pelo local).
## r12a: dissolve orgânico de fora para dentro (~Feel.dissolve_t) feito no shader: só o uniform "corte"
## anda de 1 a 0. Nada de recalcular nem reenviar a máscara (era o que travava o fim no WebGL).
func sumir() -> void:
	fechada = true
	_espuma.clear()
	_diss_t = 0.0


var _diss_t := -1.0


func _dissolver(delta: float) -> void:
	_diss_t += delta
	var k := 1.0 - clampf(_diss_t / Feel.f("dissolve_t"), 0.0, 1.0)
	_mat.set_shader_parameter("corte", k)
	if k <= 0.0:
		_diss_t = -1.0
		queue_free()


## Clarão do fechamento: material único (compilado no aquecimento do local);
## o fade usa a transparência da instância, sem material novo por mancha.
static func material_flash() -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.albedo_color = Color(1, 1, 0.8, 0.9)
	return m


## O material vem do local (um só por contrato; nada estático, que vazaria na saída).
static func flash_novo(tam: Vector2, mat: StandardMaterial3D) -> MeshInstance3D:
	var flash := MeshInstance3D.new()
	var qm := QuadMesh.new()
	qm.size = tam
	flash.mesh = qm
	flash.material_override = mat
	flash.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return flash


# ---------- máscara procedural ----------

func _mascara(seed_forma: int) -> void:
	var pxm := Feel.f("mancha_px_m")
	_rw = maxi(int(w * pxm), 4)
	_rh = maxi(int(h * pxm), 4)
	_alpha = PackedFloat32Array()
	_alpha.resize(_rw * _rh)
	_px = PackedByteArray()
	_px.resize(_rw * _rh * 4)
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_forma
	var blobs: Array = []   # [cx, cy, r] em px
	var sub := str(d.get("nome", ""))
	if brasa:
		blobs.append([_rw * 0.5, _rh * 0.5, _rw * 0.34])
	elif sub.ends_with("roubo"):
		# pegada de bota: sola comprida e salto separado
		blobs.append([_rw * 0.5, _rh * 0.30, _rw * 0.40])
		blobs.append([_rw * 0.5, _rh * 0.45, _rw * 0.36])
		blobs.append([_rw * 0.5, _rh * 0.80, _rw * 0.30])
	elif sub.ends_with("gigante"):
		# pegada: calcanhar, sola e dedos
		blobs.append([_rw * 0.5, _rh * 0.78, _rw * 0.30])
		blobs.append([_rw * 0.5, _rh * 0.52, _rw * 0.34])
		blobs.append([_rw * 0.48, _rh * 0.36, _rw * 0.36])
		for k in 4:
			blobs.append([_rw * (0.2 + 0.2 * k), _rh * (0.14 + 0.03 * absf(k - 1.5)), _rw * 0.10])
	else:
		var nb := rng.randi_range(4, 6)
		for k in nb:
			blobs.append([rng.randf_range(0.32, 0.68) * _rw, rng.randf_range(0.32, 0.68) * _rh, rng.randf_range(0.22, 0.32) * minf(_rw, _rh)])
		for k in rng.randi_range(3, 6):   # respingos
			var ang := rng.randf_range(0.0, TAU)
			var dist := rng.randf_range(0.28, 0.40)
			blobs.append([_rw * (0.5 + cos(ang) * dist), _rh * (0.5 + sin(ang) * dist), rng.randf_range(0.03, 0.06) * minf(_rw, _rh)])
	var fase := rng.randf_range(0.0, 10.0)
	_total = 0.0
	if base_img != null:
		var b := base_img.duplicate() as Image
		if b.is_compressed():
			b.decompress()
		b.convert(Image.FORMAT_RGBA8)
		b.resize(_rw, _rh, Image.INTERPOLATE_NEAREST)
		for y in _rh:
			for x in _rw:
				var c := b.get_pixel(x, y)
				var i := y * _rw + x
				var a := c.a if c.a > 0.06 else 0.0
				_alpha[i] = a
				_total += a
				_px[i * 4 + 0] = int(c.r * 255.0)
				_px[i * 4 + 1] = int(c.g * 255.0)
				_px[i * 4 + 2] = int(c.b * 255.0)
				_px[i * 4 + 3] = int(a * 255.0)
		_resto = _total
		_img = Image.create_from_data(_rw, _rh, false, Image.FORMAT_RGBA8, _px)
		_tex = ImageTexture.create_from_image(_img)
		return
	for y in _rh:
		for x in _rw:
			var v := -1.0
			for bl: Array in blobs:
				var dx := x - float(bl[0])
				var dy := y - float(bl[1])
				v = maxf(v, 1.0 - sqrt(dx * dx + dy * dy) / float(bl[2]))
			v += 0.12 * sin(x * 0.9 + fase) * cos(y * 0.7 - fase)
			var i := y * _rw + x
			var a := 1.0 if v > 0.0 else 0.0
			_alpha[i] = a
			_total += a
			var var_cor := 0.85 + 0.3 * (0.5 + 0.5 * sin(float(x / 3) * 1.7 + float(y / 3) * 2.3 + fase))
			var cc := cor * var_cor
			if brasa and v > 0.45:
				cc = Color(1.0, 0.85, 0.3)
			_px[i * 4 + 0] = int(clampf(cc.r, 0.0, 1.0) * 255.0)
			_px[i * 4 + 1] = int(clampf(cc.g, 0.0, 1.0) * 255.0)
			_px[i * 4 + 2] = int(clampf(cc.b, 0.0, 1.0) * 255.0)
			_px[i * 4 + 3] = int(a * 255.0)
	_resto = _total
	_img = Image.create_from_data(_rw, _rh, false, Image.FORMAT_RGBA8, _px)
	_tex = ImageTexture.create_from_image(_img)
