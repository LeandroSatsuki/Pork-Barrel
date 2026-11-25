extends Node3D
## Teste de atmosfera da forja: carrega os GLB de res://assets/modelos em tempo de execução
## e os monta num cômodo escuro com a luz quente da fornalha, ambiente frio e névoa.
## Só serve para julgar a arte na engine; não é o greybox.
## Argumentos opcionais (depois de `--`): --lab-cam=0|1|2 (ângulo), --lab-luz=1.0 (multiplica a luz da fornalha)

const SALA := Vector3(6.0, 3.0, 6.0)
const COR_PISO := Color(0.28, 0.19, 0.14)
const COR_PAREDE := Color(0.20, 0.21, 0.25)

# nome do GLB -> posição e rotação Y (graus)
const LUGARES := {
	"fornalha": [Vector3(0.0, 0.0, -2.3), Vector3(0, 0, 0)],
	"bigorna": [Vector3(-0.7, 0.0, -0.1), Vector3(0, 25, 0)],
	"bigorna_quente": [Vector3(-0.7, 0.0, -0.1), Vector3(0, 25, 0)],
	"barril": [Vector3(-1.5, 0.0, -1.9), Vector3(0, 10, 0)],
	"prova_slime": [Vector3(1.2, 0.005, 0.8), Vector3(0, -15, 0)],
}

var _args := {}
var _fogo: OmniLight3D
var _t := 0.0


func _ready() -> void:
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--lab-"):
			var kv: PackedStringArray = a.substr(6).split("=", true, 1)
			_args[kv[0]] = kv[1] if kv.size() > 1 else "true"
	_ambiente()
	if DirAccess.dir_exists_absolute(ProjectSettings.globalize_path("res://assets/modelos/kit")) and _args.get("kit", "1") == "1":
		_sala_kit()
	else:
		_sala()
	_modelos()
	_luzes()
	_camera(int(_args.get("cam", "0")))


func _process(delta: float) -> void:
	_t += delta
	if _fogo:
		var base: float = 3.4 * float(_args.get("luz", "1.0"))
		_fogo.light_energy = base * (0.9 + 0.08 * sin(_t * 11.0) + 0.05 * sin(_t * 23.0 + 1.3))


func _ambiente() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.05, 0.06, 0.09)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.36, 0.42, 0.58)
	env.ambient_light_energy = 0.32
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.fog_enabled = true
	env.fog_light_color = Color(0.10, 0.12, 0.20)
	env.fog_density = 0.06
	env.glow_enabled = true
	env.glow_intensity = 0.6
	env.glow_bloom = 0.05
	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)


func _caixa(tam: Vector3, pos: Vector3, cor: Color) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = tam
	mi.mesh = bm
	var m := StandardMaterial3D.new()
	m.albedo_color = cor
	m.roughness = 1.0
	mi.material_override = m
	mi.position = pos
	add_child(mi)


func _sala() -> void:
	_caixa(Vector3(SALA.x, 0.1, SALA.z), Vector3(0, -0.05, 0), COR_PISO)
	_caixa(Vector3(SALA.x, SALA.y, 0.2), Vector3(0, SALA.y / 2, -SALA.z / 2), COR_PAREDE)
	_caixa(Vector3(0.2, SALA.y, SALA.z), Vector3(-SALA.x / 2, SALA.y / 2, 0), COR_PAREDE)
	_caixa(Vector3(0.2, SALA.y, SALA.z), Vector3(SALA.x / 2, SALA.y / 2, 0), COR_PAREDE)
	_caixa(Vector3(SALA.x, 0.2, SALA.z), Vector3(0, SALA.y, 0), COR_PAREDE.darkened(0.4))


func _modelos() -> void:
	var dir: String = _args.get("dir", ProjectSettings.globalize_path("res://assets/modelos"))
	var quente: bool = FileAccess.file_exists(dir.path_join("bigorna_quente.glb")) and _args.get("quente", "1") == "1"
	for f: String in DirAccess.get_files_at(dir):
		if not f.ends_with(".glb"):
			continue
		var nome := f.get_basename()
		if not LUGARES.has(nome):
			continue
		if nome == "bigorna" and quente:
			continue
		if nome == "bigorna_quente" and not quente:
			continue
		var doc := GLTFDocument.new()
		var st := GLTFState.new()
		if doc.append_from_file(dir.path_join(f), st) != OK:
			push_error("falha ao ler " + f)
			continue
		var n: Node3D = doc.generate_scene(st)
		_nearest(n)
		add_child(n)
		n.position = LUGARES[nome][0]
		n.rotation_degrees = LUGARES[nome][1]
		if nome == "fornalha":
			n.scale = Vector3.ONE * ESCALA_FORNALHA
		print("MODELO ", nome)


func _nearest(root: Node) -> void:
	for c: Node in root.find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		for i in mi.mesh.get_surface_count():
			var m := mi.mesh.surface_get_material(i)
			if m is BaseMaterial3D:
				var bm := (m as BaseMaterial3D).duplicate() as BaseMaterial3D
				bm.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
				bm.roughness = 1.0
				bm.metallic = 0.0
				bm.metallic_specular = 0.2
				mi.set_surface_override_material(i, bm)


func _luzes() -> void:
	_fogo = OmniLight3D.new()
	_fogo.light_color = Color(1.0, 0.55, 0.22)
	_fogo.omni_range = 5.0
	_fogo.omni_attenuation = 1.3
	_fogo.shadow_enabled = true
	_fogo.position = LUGARES["fornalha"][0] + Vector3(0, 0.55, 0.75)
	add_child(_fogo)
	var lua := DirectionalLight3D.new()
	lua.light_color = Color(0.55, 0.65, 0.95)
	lua.light_energy = 0.15
	lua.rotation_degrees = Vector3(-50, 35, 0)
	add_child(lua)


func _camera(i: int) -> void:
	var cams := [
		[Vector3(0.3, 1.6, 2.4), Vector3(-0.2, 0.6, -1.0)],
		[Vector3(-1.6, 1.6, 1.6), Vector3(0.2, 0.6, -1.2)],
		[Vector3(1.0, 1.6, 2.0), Vector3(1.4, 0.0, 0.9)],
	]
	var c := Camera3D.new()
	c.fov = 80.0
	add_child(c)
	c.position = cams[i][0]
	c.look_at(cams[i][1])


const ESCALA_FORNALHA := 1.3


func _glb(caminho: String) -> Node3D:
	var doc := GLTFDocument.new()
	var st := GLTFState.new()
	if doc.append_from_file(caminho, st) != OK:
		push_error("falha ao ler " + caminho)
		return Node3D.new()
	var n: Node3D = doc.generate_scene(st)
	_nearest(n)
	return n


func _peca(nome: String, pos: Vector3, rot_y: float, pai: Node = self) -> Node3D:
	var n := _glb(ProjectSettings.globalize_path("res://assets/modelos/kit").path_join(nome + ".glb"))
	pai.add_child(n)
	n.position = pos
	n.rotation_degrees.y = rot_y
	return n


func _sala_kit() -> void:
	for xi in [-3.0, -1.0, 1.0]:
		for zi in [-3.0, -1.0, 1.0]:
			var nome := "piso_2x2_b" if (xi == -1.0 and zi == -1.0) else "piso_2x2"
			_peca(nome, Vector3(xi, 0, zi), 0)
	var i := 0
	for x0 in [-3.0, -1.0, 1.0]:
		_peca(["parede_2x3", "parede_2x3_b", "parede_2x3_c"][i % 3], Vector3(x0, 0, -3.3), 0)
		i += 1
	for z0 in [-1.0, 1.0, 3.0]:
		_peca("parede_janela_2x3" if z0 == 1.0 else ("parede_2x3_c" if z0 == -1.0 else "parede_2x3_b"), Vector3(-3.3, 0, z0), 90)
	for z0 in [-3.0, -1.0, 1.0]:
		_peca(["parede_2x3_c", "parede_2x3", "parede_2x3_b"][int(z0 + 3.0) / 2], Vector3(3.3, 0, z0), -90)
	for x0 in [3.0, 1.0, -1.0]:
		if x0 == 1.0:
			var pp := _peca("parede_porta_2x3", Vector3(x0, 0, 3.3), 180)
			_peca("porta", Vector3(0.525, 0, 0.0875), 0, pp)
		else:
			_peca("parede_2x3", Vector3(x0, 0, 3.3), 180)
	for xi in [-3.0, -1.0, 1.0]:
		for zi in [-3.0, -1.0, 1.0]:
			_peca("teto_2x2", Vector3(xi, 3.0, zi), 0)
	for zv in [-1.4, 1.0]:
		_peca("teto_viga", Vector3(-2.0, 2.7, zv), 0)
	for c in [Vector3(-3, 0, -3), Vector3(2.65, 0, -3), Vector3(-3, 0, 2.65), Vector3(2.65, 0, 2.65)]:
		_peca("canto", c, 0)
	var jan := SpotLight3D.new()
	jan.light_color = Color(0.55, 0.68, 1.0)
	jan.light_energy = 5.0
	jan.spot_range = 9.0
	jan.spot_angle = 22.0
	jan.shadow_enabled = true
	add_child(jan)
	jan.position = Vector3(-3.6, 1.9, 0.0)
	jan.look_at(Vector3(-0.6, 0.0, 0.9))
	jan.shadow_enabled = false
