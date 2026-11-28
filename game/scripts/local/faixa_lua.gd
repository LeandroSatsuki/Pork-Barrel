extends MeshInstance3D
## r43 (D103, Porto à noite): a faixa de reflexo da lua no mar, da arte (reflexo_lua_0..3, 192 x 768 px, 8 px/m).
## Quad deitado de 24 x 96 m, 1 cm acima da maré, que segue o olho: o centro fica na câmera + d x 52 m, com d a
## direção da lua no chão (azimute 15° a partir de −Z, para +X). V = 1 é a ponta perto. Os 4 quadros trocam a cada
## 0,3 s (o passo da água). Sem luz, recorte de alfa, nearest, sem sombra.

const DIR := "res://assets/modelos/porto/agua/"
const AZIMUTE := 15.0
const DIST := 52.0

var agua: Node3D   # o plano do mar (dá o y da maré)
var _quadros: Array = []
var _mat: StandardMaterial3D
var _d := Vector3.ZERO


func _ready() -> void:
	for i in 4:
		var cam := DIR + "reflexo_lua_%d.png" % i
		if ResourceLoader.exists(cam):
			_quadros.append(load(cam))
	var pm := PlaneMesh.new()
	pm.size = Vector2(24, 96)
	mesh = pm
	_mat = StandardMaterial3D.new()
	_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	_mat.alpha_scissor_threshold = 0.5
	_mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	if not _quadros.is_empty():
		_mat.albedo_texture = _quadros[0]
	material_override = _mat
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var a := deg_to_rad(AZIMUTE)
	_d = Vector3(sin(a), 0, -cos(a))
	rotation.y = -a   # o −Z local (V = 0, a ponta longe) aponta para a lua
	visible = not _quadros.is_empty()


func _process(_delta: float) -> void:
	var cam := get_viewport().get_camera_3d()
	if cam == null or _quadros.is_empty():
		return
	var y := (agua.global_position.y if agua else 0.0) + 0.01
	global_position = Vector3(cam.global_position.x, y, cam.global_position.z) + _d * DIST
	_mat.albedo_texture = _quadros[int(Time.get_ticks_msec() / 300.0) % _quadros.size()]
