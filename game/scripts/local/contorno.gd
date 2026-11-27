class_name Contorno
extends RefCounted
## r30: contorno de destaque que lê no sol do Porto: casca invertida em 2 camadas (borda escura por dentro,
## clara por fora) no next_pass dos materiais da prova mirada. Sem luz nova e sem pós-processo.

static var _dupla: StandardMaterial3D
static var _fina: StandardMaterial3D


static func _casca(cor: Color, grow: float) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.cull_mode = BaseMaterial3D.CULL_FRONT
	m.grow = true
	m.grow_amount = grow
	m.albedo_color = cor
	return m


## Borda dupla (mirado): escura 2,2 cm e clara 4,5 cm.
static func dupla() -> StandardMaterial3D:
	if _dupla == null:
		_dupla = _casca(Color(0.07, 0.04, 0.09), 0.022)
		_dupla.next_pass = _casca(Color(1.0, 0.92, 0.55), 0.045)
	return _dupla


## Borda escura fina, sempre (a ferramenta de guardar some na tábua clara).
static func fina() -> StandardMaterial3D:
	if _fina == null:
		_fina = _casca(Color(0.07, 0.04, 0.09), 0.006)   # r37: 6 mm (com 12 mm a borda comia a peça de 2,4 cm)
	return _fina


static func ligar(mats: Array, mirado: bool, sempre_fina := false) -> void:
	for m: Variant in mats:
		if m is BaseMaterial3D:
			(m as BaseMaterial3D).next_pass = dupla() if mirado else (fina() if sempre_fina else null)


## Cascas como malhas irmãs (mais robusto que o next_pass em material de override): devolve [dupla[], fina[]].
static func cascas(raiz: Node, subir := 0.02) -> Array:
	var d: Array = []
	var f: Array = []
	for c: Node in raiz.find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		if mi.mesh == null or str(mi.name).begins_with("casca_") or str(mi.name).begins_with("prego") or mi.has_meta("sem_casca"):
			continue
		# o grow é em unidades da malha: a arte vem em pixels (escala 0,0625 no nó raiz)
		var esc := maxf(mi.global_transform.basis.get_scale().x, 0.0001)
		for par: Array in [[_escalada(dupla(), esc), d], [_escalada(fina(), esc), f]]:
			var h := MeshInstance3D.new()
			h.name = "casca_" + str(mi.name)
			h.mesh = mi.mesh
			h.material_override = par[0]
			h.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			h.visible = false
			mi.add_child(h)
			# em prova rasa a casca dupla (mirada) sobe para não sumir no chão. r37 (auditoria D075, print 05): a fina
			# (sempre ligada na ferramenta) fica no lugar: 5 cm acima, as costas dela cobriam o serrote inteiro e ele
			# lia como uma silhueta preta chapada na tábua
			h.global_position = mi.global_position + Vector3(0, subir if par[1] == d else 0.0, 0)
			(par[1] as Array).append(h)
	return [d, f]


static func mostrar(cs: Array, mirado: bool, sempre_fina := false) -> void:
	for h: Variant in cs[0]:
		if is_instance_valid(h):
			(h as MeshInstance3D).visible = mirado
	for h2: Variant in cs[1]:
		if is_instance_valid(h2):
			(h2 as MeshInstance3D).visible = sempre_fina and not mirado


static var _cache := {}


static func _escalada(m: StandardMaterial3D, esc: float) -> StandardMaterial3D:
	if absf(esc - 1.0) < 0.01:
		return m
	var k := "%d_%.4f" % [m.get_instance_id(), esc]
	if not _cache.has(k):
		var c := m.duplicate() as StandardMaterial3D
		c.grow_amount = m.grow_amount / esc
		if m.next_pass is StandardMaterial3D:
			c.next_pass = _escalada(m.next_pass as StandardMaterial3D, esc)
		_cache[k] = c
	return _cache[k]
