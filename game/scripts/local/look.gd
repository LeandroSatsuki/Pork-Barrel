class_name Look
extends RefCounted
## r40 (D096, dicas de look do dono, conceito/look/dicas-do-dono-27-11.md): teste `?look=1`. Sem a chave, nada muda.
## O que o jogo.gd já faz com look=1: 3D na resolução da janela (modo canvas_items: a HUD continua no layout de
## 640x360, escalada inteira), MSAA 4x e mipmap anisotrópico nas texturas opacas (mip=2).
## Aqui, depois de a sala montar:
## - glow baixo e com limiar alto; névoa de profundidade suave que começa longe;
## - na Forja, o entardecer: sol baixo, fraco e frio; ambiente e sombra puxados para azul/púrpura; o fogo da
##   fornalha mais curto e focado (não clareia o lado de fora);
## - sombra de contato barata (Compatibility não tem SSAO): faixas de gradiente escuro na base das paredes, por
##   dentro e por fora, e manchas sob os objetos grandes no chão. Dois MultiMesh (2 chamadas de desenho);
## - dither de Bayer 4x4 só na faixa de penumbra, num passe de tela (CanvasLayer com a textura da tela).

const _TONS_FORJA := {"ambiente": Color(0.40, 0.38, 0.62), "sol": Color(0.70, 0.68, 0.95), "nevoa": Color(0.42, 0.38, 0.56)}


static func aplicar(sala: Sala, raiz: Node) -> void:
	var cen_id := str(sala.cen.get("id", ""))
	var we := _achar(sala, "WorldEnvironment") as WorldEnvironment
	if we and we.environment:
		var env := we.environment
		env.glow_enabled = true
		env.glow_intensity = 0.35
		env.glow_bloom = 0.0
		env.glow_hdr_threshold = 1.3
		if env.fog_mode != Environment.FOG_MODE_DEPTH:
			env.fog_enabled = true
			env.fog_mode = Environment.FOG_MODE_DEPTH
			env.fog_depth_begin = 35.0
			env.fog_depth_end = 180.0
			env.fog_density = 0.45
			env.fog_sky_affect = 0.0
			env.fog_light_color = env.ambient_light_color.darkened(0.2)
		else:
			env.fog_depth_begin = maxf(env.fog_depth_begin, 30.0)
		if cen_id == "forja":
			env.ambient_light_color = _TONS_FORJA["ambiente"]
			env.fog_light_color = _TONS_FORJA["nevoa"]
	if cen_id == "forja":
		for l: Node in sala.find_children("*", "DirectionalLight3D", true, false):
			var dl := l as DirectionalLight3D
			dl.light_color = _TONS_FORJA["sol"]
			dl.light_energy = minf(dl.light_energy, 0.35)
			dl.rotation_degrees.x = -14.0   # sol baixo de fim de tarde
		if sala.fogo:
			sala.fogo.omni_range = 4.2
			sala.fogo.omni_attenuation = 1.8
			sala.fogo.light_color = Color(1.0, 0.5, 0.2)
	_contato(sala)
	_dither(raiz)


static func _achar(n: Node, classe: String) -> Node:
	var l := n.find_children("*", classe, true, false)
	return l[0] if not l.is_empty() else null


## Sombra de contato: textura de gradiente (alfa 0,5 -> 0) em quads deitados no chão, num MultiMesh.
static func _contato(sala: Sala) -> void:
	var faixas: Array = []   # Transform3D (quad 1x1 deitado: X = comprimento, Z = largura, o lado escuro em -Z)
	var manchas: Array = []
	for sid: String in sala.cen["ordem"]:
		var s: Dictionary = sala.cen["salas"][sid]
		if s.has("virtual_dx"):
			continue
		var r: Rect2 = s["rect"]
		if r.size.x > 40.0 or r.size.y > 40.0:
			continue   # o "fora" grande não tem parede em volta
		var y := Cenario.chao_y(sala.cen, r.get_center().x, r.get_center().y) + 0.006
		var lados := [[Vector2(r.position.x, r.position.y), Vector2(r.end.x, r.position.y), Vector2(0, 1)],
			[Vector2(r.position.x, r.end.y), Vector2(r.end.x, r.end.y), Vector2(0, -1)],
			[Vector2(r.position.x, r.position.y), Vector2(r.position.x, r.end.y), Vector2(1, 0)],
			[Vector2(r.end.x, r.position.y), Vector2(r.end.x, r.end.y), Vector2(-1, 0)]]
		for ld: Array in lados:
			var a: Vector2 = ld[0]
			var b: Vector2 = ld[1]
			var n: Vector2 = ld[2]
			var comp := a.distance_to(b)
			for lado: float in [1.0, -1.0]:   # por dentro e por fora (o beiral)
				var nn := n * lado
				var larg := 0.45 if lado > 0.0 else 0.6
				var c := (a + b) * 0.5 + nn * (larg * 0.5 + 0.02)
				var eixo_x := (b - a).normalized()
				var bas := Basis(Vector3(eixo_x.x, 0, eixo_x.y) * comp, Vector3.UP, Vector3(-nn.x, 0, -nn.y) * larg)
				faixas.append(Transform3D(bas, Vector3(c.x, y + (0.001 if lado > 0.0 else 0.0), c.y)))
	# manchas sob o que está no chão e é grande (pilha de lenha, bancada, barris, armário...)
	for c: Node in sala.get_children():
		if not (c is Node3D) or c is Light3D or c is PhysicsBody3D or c is MultiMeshInstance3D or c.has_meta("sem_deco"):
			continue
		var bb := _aabb(c as Node3D)
		if bb.size == Vector3.ZERO:
			continue
		var pe := bb.position.y
		var chao := Cenario.chao_y(sala.cen, bb.get_center().x, bb.get_center().z)
		if absf(pe - chao) > 0.12 or bb.size.y < 0.35 or bb.size.y > 2.6 or bb.size.x > 3.5 or bb.size.z > 3.5 or bb.size.x < 0.35 or bb.size.z < 0.35 or maxf(bb.size.x, bb.size.z) / minf(bb.size.x, bb.size.z) > 4.0:   # paredes e vigas ficam de fora
			continue
		var bas2 := Basis(Vector3(bb.size.x * 1.35, 0, 0), Vector3.UP, Vector3(0, 0, bb.size.z * 1.35))
		manchas.append(Transform3D(bas2, Vector3(bb.get_center().x, chao + 0.008, bb.get_center().z)))
	_mm(sala, faixas, _tex_faixa(), "look_contato_faixas")
	_mm(sala, manchas, _tex_mancha(), "look_contato_manchas")
	Jogo.log_lab("LOOK contato faixas=%d manchas=%d" % [faixas.size(), manchas.size()])


static func _aabb(n: Node3D) -> AABB:
	var out := AABB()
	var primeiro := true
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		if m.mesh == null or not m.is_visible_in_tree():
			continue
		var b := m.global_transform * m.get_aabb()
		out = b if primeiro else out.merge(b)
		primeiro = false
	if n is MeshInstance3D and (n as MeshInstance3D).mesh:
		var b2 := (n as MeshInstance3D).global_transform * (n as MeshInstance3D).get_aabb()
		out = b2 if primeiro else out.merge(b2)
	return out


static func _mm(sala: Sala, xfs: Array, tex: Texture2D, nome: String) -> void:
	if xfs.is_empty():
		return
	var q := PlaneMesh.new()
	q.size = Vector2(1, 1)
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.albedo_color = Color(0.05, 0.04, 0.10)   # o escuro puxa para o púrpura (sombra de entardecer)
	mat.albedo_texture = tex
	mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR
	mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	q.material = mat
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = q
	mm.instance_count = xfs.size()
	for k in xfs.size():
		mm.set_instance_transform(k, sala.global_transform.affine_inverse() * (xfs[k] as Transform3D))
	var mmi := MultiMeshInstance3D.new()
	mmi.name = nome
	mmi.multimesh = mm
	mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mmi.set_meta("sem_deco", true)
	mmi.set_meta("xfs", xfs)
	sala.add_child(mmi)


## Faixa: escuro (alfa 0,5) no lado -Z do quad (encostado na parede) indo a 0 no outro lado, curva quadrática.
static func _tex_faixa() -> Texture2D:
	var img := Image.create(4, 32, false, Image.FORMAT_RGBA8)
	for y in 32:
		var t := float(y) / 31.0
		var a := 0.5 * pow(1.0 - t, 2.0)
		for x in 4:
			img.set_pixel(x, y, Color(1, 1, 1, a))
	return ImageTexture.create_from_image(img)


static func _tex_mancha() -> Texture2D:
	var img := Image.create(32, 32, false, Image.FORMAT_RGBA8)
	for y in 32:
		for x in 32:
			var d := Vector2(x - 15.5, y - 15.5).length() / 15.5
			img.set_pixel(x, y, Color(1, 1, 1, 0.42 * clampf(1.0 - d, 0.0, 1.0) ** 1.6))
	return ImageTexture.create_from_image(img)


## Dither de Bayer 4x4 só na penumbra: o passe lê a tela, e na faixa de luminância de transição quantiza com o
## limiar ordenado (degraus de 1/40). Fora da faixa a cor passa igual.
const _DITHER := """
shader_type canvas_item;
uniform sampler2D tela : hint_screen_texture, filter_nearest;
uniform float lo = 0.07;
uniform float hi = 0.30;
uniform float degraus = 40.0;
uniform float celula = 2.0;
float bayer(ivec2 p) {
	int i = (p.x % 4) + (p.y % 4) * 4;
	int m[16] = int[16](0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5);
	return (float(m[i]) + 0.5) / 16.0;
}
void fragment() {
	vec3 c = texture(tela, SCREEN_UV).rgb;
	float l = dot(c, vec3(0.299, 0.587, 0.114));
	float banda = smoothstep(lo - 0.03, lo + 0.03, l) * (1.0 - smoothstep(hi - 0.05, hi + 0.04, l));
	float b = bayer(ivec2(FRAGCOORD.xy / celula));
	vec3 q = floor(c * degraus + b) / degraus;
	COLOR = vec4(mix(c, q, banda), 1.0);
}
"""


static func _dither(raiz: Node) -> void:
	var cl := CanvasLayer.new()
	cl.name = "look_dither"
	cl.layer = -5   # por cima do 3D, por baixo da HUD
	var cr := ColorRect.new()
	cr.set_anchors_preset(Control.PRESET_FULL_RECT)
	cr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh := Shader.new()
	sh.code = _DITHER
	var sm := ShaderMaterial.new()
	sm.shader = sh
	cr.material = sm
	cl.add_child(cr)
	raiz.add_child(cl)


## r41 (D097): teste `?noite=1`, Forja à noite. A lua é a luz principal (fria, fraca, alta, sombra suave), o
## ambiente bem baixo e azulado, a névoa escura fecha o mundo em ~30 m; dentro, só o fogo da forja e as tochas.
## Céu e floresta provisórios (a arte vai mandar os dela): céu em degradê escuro com estrelas que piscam e a lua,
## e um anel de pinheiros escuros (o fundo/pinheiro.glb, um MultiMesh por malha) entre 26 e 40 m.
static func noite(sala: Sala) -> void:
	if str(sala.cen.get("id", "")) == "moinho":
		_noite_moinho(sala)
		return
	if str(sala.cen.get("id", "")) in ["torre", "mansao"]:
		_noite_luz(sala)   # r44 (D101): já são noite; só a luz da noite dos outros
		return
	if str(sala.cen.get("id", "")) == "porto" and sala.porto:
		_noite_porto(sala)   # r43 (D103)
		return
	if str(sala.cen.get("id", "")) != "forja":
		Jogo.log_lab("NOITE: por enquanto só a Forja, o Moinho e o Porto")
		return
	var dirf := "res://assets/modelos/fundo/"
	var arte_ceu := ResourceLoader.exists(dirf + "ceu_noite_forja.png")
	var horizonte := Color("#23304f")
	var we := _achar(sala, "WorldEnvironment") as WorldEnvironment
	if we and we.environment:
		var env := we.environment
		var sky := Sky.new()
		if arte_ceu:
			# r41b: o céu da arte (panorama; a lua fica no azimute 135°, elevação 32°)
			var pm := PanoramaSkyMaterial.new()
			pm.panorama = load(dirf + "ceu_noite_forja.png")
			pm.filter = false
			pm.energy_multiplier = 0.6   # r41c (D100): o céu um passo mais escuro
			sky.sky_material = pm
		else:
			var sm := ProceduralSkyMaterial.new()
			sm.sky_top_color = Color(0.015, 0.02, 0.055)
			sm.sky_horizon_color = Color(0.05, 0.055, 0.11)
			sm.ground_horizon_color = Color(0.03, 0.035, 0.07)
			sm.ground_bottom_color = Color(0.01, 0.012, 0.025)
			sm.sun_angle_max = 0.0
			sky.sky_material = sm
		env.background_mode = Environment.BG_SKY
		env.sky = sky
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.13, 0.16, 0.30)
		env.ambient_light_energy = 0.26   # r41b: o escuro é das sombras; r41c (D100): um passo mais escuro
		env.fog_enabled = true
		env.fog_mode = Environment.FOG_MODE_DEPTH
		env.fog_depth_begin = 14.0
		env.fog_depth_end = 48.0   # r41b: para antes da floresta (56 m), na cor do horizonte do céu
		env.fog_density = 0.75
		env.fog_light_color = horizonte
		env.fog_sky_affect = 0.0
		env.glow_enabled = true
		env.glow_intensity = 0.35
		env.glow_bloom = 0.0
		env.glow_hdr_threshold = 1.3
		env.tonemap_exposure = 1.0
	var primeira := true
	for l: Node in sala.find_children("*", "DirectionalLight3D", true, false):
		var dl := l as DirectionalLight3D
		if primeira:
			# r41b (pedido do dono): a lua emite a luz que recorta os volumes (borda clara e fria)
			dl.light_color = Color(0.62, 0.72, 1.0)
			dl.light_energy = 0.65   # r41c (D100): um passo abaixo, ainda recortando os volumes
			dl.rotation_degrees = Vector3(-32, 45, 0)
			dl.shadow_enabled = true
			dl.shadow_blur = 3.0   # r41c (D100): sombra mais suave
			primeira = false
		else:
			dl.visible = false
	if sala.fogo:
		sala.fogo.omni_range = 6.2   # r41c (D100): raio maior, queda mais suave, o mesmo brilho no centro
		sala.fogo.omni_attenuation = 1.1
		sala.fogo.shadow_blur = 2.5
		sala.fogo.light_color = Color(1.0, 0.5, 0.2)
		# r41b: a luz do fogo mora dentro da fornalha (e a sombra dela escurecia o próprio corpo da forja):
		# uma luz quente de preenchimento na frente da boca, sem sombra, ilumina a coifa e o tijolo em volta
		var pre := OmniLight3D.new()
		pre.name = "noite_preenche_forja"
		pre.light_color = Color(1.0, 0.55, 0.28)
		pre.light_energy = 0.4
		pre.omni_range = 5.0
		pre.omni_attenuation = 0.8
		pre.shadow_enabled = false
		sala.add_child(pre)
		pre.position = sala.fogo.position + Vector3(0, 0.9, 0.9)
		# e o rebote do fogo na sala: quente, fraco, sem sombra, alcance da oficina (o canto da porta ficava preto)
		var reb := OmniLight3D.new()
		reb.name = "noite_rebote_oficina"
		reb.light_color = Color(1.0, 0.6, 0.38)
		reb.light_energy = 0.12   # r41c: com o raio maior, menos energia (a sala inteira ficava laranja)
		reb.omni_range = 8.0
		reb.omni_attenuation = 0.9
		reb.shadow_enabled = false
		sala.add_child(reb)
		reb.position = Vector3(0, 2.2, 0.6)
	# r41c (D100): as outras luzes (lampiões, tochas acesas) com raio maior e queda mais suave
	for l2: Node in sala.find_children("*", "OmniLight3D", true, false):
		var o := l2 as OmniLight3D
		if o == sala.fogo or str(o.name).begins_with("noite_"):
			continue
		o.omni_range *= 1.4
		o.omni_attenuation = minf(o.omni_attenuation, 0.9)
		o.shadow_blur = 2.5
	# r41d (D100): o campo em volta (campo_120m: 1024x512 esticados sobre 120 m, ~8,5 px/m) vira grama HD da arte,
	# 128 px por ladrilho de 4 m (32 px/m, como o piso do quintal), repetida e com mipmap anisotrópico
	if ResourceLoader.exists(dirf + "chao_grama_hd.png"):
		for n2: Node in sala.find_children("*", "", true, false):
			if str(n2.scene_file_path).contains("campo_120m") and n2 is Node3D:
				var c3 := n2 as Node3D
				c3.visible = false
				var pl := MeshInstance3D.new()
				var pm2 := PlaneMesh.new()
				pm2.size = Vector2(120, 120)
				pl.mesh = pm2
				var mg := StandardMaterial3D.new()
				mg.albedo_texture = load(dirf + "chao_grama_hd.png")
				mg.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC
				mg.uv1_scale = Vector3(30, 30, 1)
				mg.roughness = 1.0
				mg.metallic_specular = 0.2
				pl.material_override = mg
				pl.name = "noite_grama_hd"
				pl.set_meta("sem_deco", true)
				sala.add_child(pl)
				pl.global_position = c3.global_position + Vector3(0, 0.03, 0)
				# a rua pintada no campo antigo: z local −31,5 (escala 0,25, giro 180) → z = campo + 7,9
				_rua_hd(sala, pl, c3.global_position.z + 7.9)
	# o fundo que a floresta cobre (ou cortaria) some à noite
	for n: Node in sala.find_children("*", "", true, false):
		var sf := str(n.scene_file_path) + " " + str(n.name)
		for nm: String in ["trigal_longe_40m", "colinas_90m", "morro_moinho"]:
			if sf.contains(nm) and n is Node3D:
				(n as Node3D).visible = false
	if arte_ceu and ResourceLoader.exists(dirf + "floresta_forja_perto.png"):
		var cc := Vector2(0, 4)   # centro do quintal (relatório da arte)
		sala._anel_cartoes(dirf + "floresta_forja_longe.png", 72.0, 30.0, 84.0, 0.0, 8, cc)
		sala._anel_cartoes(dirf + "floresta_forja_meio.png", 64.0, 24.0, 68.0, 0.0, 8, cc)
		sala._anel_cartoes(dirf + "floresta_forja_perto.png", 48.0, 18.0, 56.0, 0.0, 8, cc)
		for c: Node in sala.get_children():
			if str(c.name).contains("cartao_floresta_forja") and c is MeshInstance3D:
				var m := (c as MeshInstance3D).material_override as StandardMaterial3D
				if m:
					m.disable_fog = true   # a silhueta da floresta contra o céu (a névoa para antes)
				c.set_meta("sem_deco", true)
		# r41c (D100): pinheiros de verdade entre o trigal/vila e os cartões (tirava o vazio entre o quintal e a floresta)
		_sub_bosque(sala, _floresta(sala, 38.0, 54.0, 160))
		# r43: o muro da rua (z 23,3) fica de costas para a lua e lia como bloco preto do quintal: um rebote frio fraco
		var rb := OmniLight3D.new()
		rb.name = "noite_rebote_muro"
		rb.light_color = Color(0.55, 0.65, 1.0)
		rb.light_energy = 0.35
		rb.omni_range = 12.0
		rb.omni_attenuation = 1.2
		sala.add_child(rb)
		rb.position = Vector3(-1.0, 2.5, 19.0)
		Jogo.log_lab("NOITE: Forja à noite (céu e floresta da arte + pinheiros perto)")
	else:
		_ceu_noite(sala)
		_floresta(sala, 28.0, 42.0, 70)
		Jogo.log_lab("NOITE: Forja à noite (provisório: céu, estrelas, lua e pinheiros)")


static func _ceu_noite(sala: Sala) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 9191
	var q := QuadMesh.new()
	q.size = Vector2(1, 1)
	var sh := Shader.new()
	sh.code = """
shader_type spatial;
render_mode unshaded, fog_disabled, cull_disabled, blend_add, depth_draw_never, shadows_disabled;
varying float fase;
varying float brilho;
void vertex() {
	fase = INSTANCE_CUSTOM.x;
	brilho = INSTANCE_CUSTOM.y;
}
void fragment() {
	float d = length(UV - vec2(0.5)) * 2.0;
	float k = 0.55 + 0.45 * sin(TIME * (1.3 + fract(fase * 7.0) * 2.0) + fase * 40.0);
	ALBEDO = vec3(0.85, 0.9, 1.0) * k * brilho * clamp(1.0 - d, 0.0, 1.0);
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = sh
	q.material = mat
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_custom_data = true
	mm.mesh = q
	mm.instance_count = 140
	for k in 140:
		var az := rng.randf_range(0.0, TAU)
		var el := rng.randf_range(deg_to_rad(12.0), deg_to_rad(85.0))
		var p := Vector3(cos(el) * cos(az), sin(el), cos(el) * sin(az)) * 150.0
		var tam := rng.randf_range(0.5, 1.4)
		var olha := Transform3D(Basis.IDENTITY, p).looking_at(Vector3.ZERO, Vector3.UP)   # o quad (+Z) vira para o centro
		mm.set_instance_transform(k, Transform3D(olha.basis.scaled(Vector3(tam, tam, 1)), p))
		mm.set_instance_custom_data(k, Color(rng.randf(), rng.randf_range(0.35, 1.0), 0, 0))
	var mmi := MultiMeshInstance3D.new()
	mmi.name = "noite_estrelas"
	mmi.multimesh = mm
	mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mmi.extra_cull_margin = 400.0
	mmi.set_meta("sem_deco", true)
	sala.add_child(mmi)
	# a lua: disco claro na direção da luz (de onde ela vem)
	var lua := MeshInstance3D.new()
	var qd := QuadMesh.new()
	qd.size = Vector2(9, 9)
	lua.mesh = qd
	var ml := StandardMaterial3D.new()
	ml.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	ml.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	ml.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	ml.disable_fog = true
	var img := Image.create(32, 32, false, Image.FORMAT_RGBA8)
	for y in 32:
		for x in 32:
			var d := Vector2(x - 15.5, y - 15.5).length()
			var a := 1.0 if d < 11.0 else clampf(1.0 - (d - 11.0) / 5.0, 0.0, 1.0) * 0.25
			img.set_pixel(x, y, Color(0.86, 0.9, 1.0, a))
	ml.albedo_texture = ImageTexture.create_from_image(img)
	ml.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	lua.material_override = ml
	lua.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	lua.name = "noite_lua"
	lua.set_meta("sem_deco", true)
	sala.add_child(lua)
	var dirl := Basis.from_euler(Vector3(deg_to_rad(-32), deg_to_rad(45), 0)).z   # a luz aponta para -Z: a lua fica em +Z
	lua.position = dirl * 140.0


static func _floresta(sala: Sala, rmin := 28.0, rmax := 42.0, n := 70, centro := Vector2(0, 4), fora: Array = [Rect2(-38, -38, 76, 60), Rect2(-30, 18, 60, 30)]) -> Array:
	var cam := "res://assets/modelos/fundo/pinheiro.glb"
	if not ResourceLoader.exists(cam):
		return []
	var modelo := sala._glb(cam)
	sala.add_child(modelo)
	var rng := RandomNumberGenerator.new()
	rng.seed = 5151
	var xfs: Array = []
	# (Forja) fora do trigal (x |36|, z −36..20) e da vila (x −28..28, z 20..46), com folga de 2 m
	var tent := 0
	while xfs.size() < n and tent < n * 12:
		tent += 1
		var a := rng.randf_range(0.0, TAU)
		var r := rng.randf_range(rmin, rmax)
		var p := centro + Vector2(cos(a) * r, sin(a) * r)
		var livre := true
		for q: Rect2 in fora:
			if q.has_point(p):
				livre = false
		if not livre:
			continue
		var e := rng.randf_range(1.0, 1.9)
		xfs.append(Transform3D(Basis(Vector3.UP, rng.randf_range(0, TAU)).scaled(Vector3(e, e * rng.randf_range(0.9, 1.4), e)), Vector3(p.x, 0, p.y)))
	for c: Node in modelo.find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		var base := modelo.global_transform.affine_inverse() * mi.global_transform
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = mi.mesh
		mm.instance_count = xfs.size()
		for k in xfs.size():
			mm.set_instance_transform(k, (xfs[k] as Transform3D) * base)
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = mm
		mmi.name = "noite_pinheiros"
		mmi.set_meta("sem_deco", true)
		if mi.get_surface_override_material_count() > 0 and mi.get_surface_override_material(0):
			mmi.material_override = mi.get_surface_override_material(0)
		sala.add_child(mmi)
	modelo.queue_free()
	return xfs


## r41d (adendo D100 da arte): o chão entre os pinheiros. 3 a 5 peças (arbusto escuro, toco, pedra com musgo) em volta
## de cada pinheiro do anel, giro Y e escala 0,8–1,3 sorteados; sem colisão e sem sombra (o anel fica a 38 m ou mais).
## Um MultiMesh por malha de cada peça.
static func _sub_bosque(sala: Sala, pinheiros: Array) -> void:
	var dirf := "res://assets/modelos/fundo/"
	var nomes: Array = []
	for nm: String in ["arbusto_escuro", "toco", "pedra_musgo"]:
		if ResourceLoader.exists(dirf + nm + ".glb"):
			nomes.append(nm)
	if nomes.is_empty() or pinheiros.is_empty():
		return
	var rng := RandomNumberGenerator.new()
	rng.seed = 7373
	var por: Dictionary = {}
	for nm: String in nomes:
		por[nm] = []
	for t: Transform3D in pinheiros:
		var k := rng.randi_range(3, 5)
		for i in k:
			# arbusto mais comum que toco e pedra
			var nm: String = nomes[0] if rng.randf() < 0.5 else nomes[rng.randi_range(0, nomes.size() - 1)]
			var a := rng.randf_range(0.0, TAU)
			var r := rng.randf_range(1.2, 3.2)
			var e := rng.randf_range(0.8, 1.3)
			var p := t.origin + Vector3(cos(a) * r, 0, sin(a) * r)
			(por[nm] as Array).append(Transform3D(Basis(Vector3.UP, rng.randf_range(0, TAU)).scaled(Vector3(e, e, e)), p))
	var total := 0
	for nm: String in nomes:
		var xfs: Array = por[nm]
		if xfs.is_empty():
			continue
		var modelo := sala._glb(dirf + nm + ".glb")
		sala.add_child(modelo)
		for c: Node in modelo.find_children("*", "MeshInstance3D", true, false):
			var mi := c as MeshInstance3D
			var base := modelo.global_transform.affine_inverse() * mi.global_transform
			var mm := MultiMesh.new()
			mm.transform_format = MultiMesh.TRANSFORM_3D
			mm.mesh = mi.mesh
			mm.instance_count = xfs.size()
			for k2 in xfs.size():
				mm.set_instance_transform(k2, (xfs[k2] as Transform3D) * base)
			var mmi := MultiMeshInstance3D.new()
			mmi.multimesh = mm
			mmi.name = "noite_sub_" + nm
			mmi.set_meta("sem_deco", true)
			mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			if mi.get_surface_override_material_count() > 0 and mi.get_surface_override_material(0):
				mmi.material_override = mi.get_surface_override_material(0)
			sala.add_child(mmi)
		modelo.queue_free()
		total += xfs.size()
	Jogo.log_lab("NOITE sub-bosque: %d peças em volta de %d pinheiros" % [total, pinheiros.size()])


## r41d (adendo D100 da arte): a rua da vila, que o campo_120m trazia pintada (z 27,2, ~4 m, ao longo de X), volta em
## faixas de chao_caminho_hd (caminho de 1,6 m em V com grama dos lados) por cima da grama HD.
static func _rua_hd(sala: Sala, grama: MeshInstance3D, z: float) -> void:
	var cam := "res://assets/modelos/fundo/chao_caminho_hd.png"
	if not ResourceLoader.exists(cam):
		return
	var pl := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(4, 120)   # 1 ladrilho de largura, 30 ao longo; girado para correr em X
	pl.mesh = pm
	var m := StandardMaterial3D.new()
	m.albedo_texture = load(cam)
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC
	m.uv1_scale = Vector3(1, 30, 1)
	m.roughness = 1.0
	m.metallic_specular = 0.2
	pl.material_override = m
	pl.name = "noite_rua_hd"
	pl.set_meta("sem_deco", true)
	pl.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	sala.add_child(pl)
	pl.global_position = Vector3(grama.global_position.x, grama.global_position.y + 0.004, z)
	pl.rotation.y = PI * 0.5


## r42 (D101): o Moinho à noite, com os critérios da Forja (D097, D100). Céu e floresta provisórios até a arte
## mandar os do Moinho (`fundo/ceu_noite_moinho.png` e `floresta_moinho_*`). A água (canal e riacho) ganha
## brilho frio da lua: superfície lisa e especular alta (o reflexo aparece olhando para o lado da lua).
static func _noite_moinho(sala: Sala) -> void:
	var dirf := "res://assets/modelos/fundo/"
	var horizonte := Color("#23304f")
	var arte_ceu := ResourceLoader.exists(dirf + "ceu_noite_moinho.png")
	var we := _achar(sala, "WorldEnvironment") as WorldEnvironment
	if we and we.environment:
		var env := we.environment
		var sky := Sky.new()
		if arte_ceu:
			var pm := PanoramaSkyMaterial.new()
			pm.panorama = load(dirf + "ceu_noite_moinho.png")
			pm.filter = false
			pm.energy_multiplier = 0.6
			sky.sky_material = pm
		else:
			var sm := ProceduralSkyMaterial.new()
			sm.sky_top_color = Color(0.012, 0.016, 0.045)
			sm.sky_horizon_color = horizonte.darkened(0.35)
			sm.ground_horizon_color = Color(0.03, 0.035, 0.07)
			sm.ground_bottom_color = Color(0.01, 0.012, 0.025)
			sm.sun_angle_max = 0.0
			sky.sky_material = sm
		env.background_mode = Environment.BG_SKY
		env.sky = sky
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.13, 0.16, 0.30)
		env.ambient_light_energy = 0.26
		env.fog_enabled = true
		env.fog_mode = Environment.FOG_MODE_DEPTH
		env.fog_depth_begin = 14.0
		env.fog_depth_end = 48.0
		env.fog_density = 0.75
		env.fog_light_color = horizonte
		env.fog_sky_affect = 0.0
		env.glow_enabled = true
		env.glow_intensity = 0.35
		env.glow_bloom = 0.0
		env.glow_hdr_threshold = 1.3
		env.tonemap_exposure = 1.0
	# a lua do céu do Moinho (relatório da arte): azimute 15, elevação 30, sobre o rio; sombras para a casa
	var rot_lua := Vector3(-30, 165, 0) if arte_ceu else Vector3(-32, 45, 0)
	var primeira := true
	for l: Node in sala.find_children("*", "DirectionalLight3D", true, false):
		var dl := l as DirectionalLight3D
		if str(dl.name) == "sol_feixes":
			dl.visible = false   # o sol da manhã pelas venezianas
			continue
		if primeira:
			dl.light_color = Color(0.62, 0.72, 1.0)
			dl.light_energy = 0.65
			dl.rotation_degrees = rot_lua
			dl.shadow_enabled = true
			dl.shadow_blur = 3.0
			primeira = false
		else:
			dl.visible = false
	if primeira:
		# o Moinho só tinha o sol das venezianas: a lua é uma luz nova
		var lua := DirectionalLight3D.new()
		lua.name = "noite_lua"
		lua.light_color = Color(0.62, 0.72, 1.0)
		lua.light_energy = 0.65
		lua.rotation_degrees = rot_lua
		lua.shadow_enabled = true
		lua.shadow_blur = 3.0
		# r42: o Moinho é denso (844 peças); 4 cascatas até 100 m dobravam as chamadas. 2 cascatas até 40 m.
		lua.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
		lua.directional_shadow_max_distance = 40.0
		sala.add_child(lua)
	if sala.fogo:
		sala.fogo.omni_range = 5.6
		sala.fogo.omni_attenuation = 1.1
		sala.fogo.shadow_blur = 2.5
	var n_somb := 0
	for l2: Node in sala.find_children("*", "OmniLight3D", true, false):
		var o := l2 as OmniLight3D
		if o == sala.fogo or str(o.name).begins_with("noite_"):
			continue
		o.omni_range *= 1.4   # lampiões e janelas: raio maior, queda mais suave, menos energia no centro
		o.omni_attenuation = minf(o.omni_attenuation, 0.9)
		o.light_energy *= 0.4
		o.shadow_blur = 2.5
		if o.shadow_enabled:
			n_somb += 1
			if Jogo.lab.has("noite-sem-sombra-omni"):
				o.shadow_enabled = false   # lab: mede o custo das sombras dos lampiões
	Jogo.log_lab("NOITE Moinho: %d luzes pontuais com sombra" % n_somb)
	# o dia que entra (feixes de sol nas janelas, reflexos da água na parede) some à noite
	for s3: Node in sala.find_children("*", "SpotLight3D", true, false):
		(s3 as SpotLight3D).visible = false
	for rf: Variant in sala.get("_reflexos"):
		if rf is Node3D:
			(rf as Node3D).visible = false
	# o fundo sem luz (trigal, casas, cartões) acendia no escuro: puxado para o azul-noite
	for mi4: Node in sala.find_children("*", "MeshInstance3D", true, false):
		var gi := mi4 as MeshInstance3D
		var dentro_fundo := false
		var a4: Node = gi
		while a4 != null and a4 != sala:
			if a4.has_meta("sem_deco"):
				dentro_fundo = true
				break
			a4 = a4.get_parent()
		if not dentro_fundo or str(gi.name).begins_with("noite_"):
			continue
		for si in gi.get_surface_override_material_count():
			var bm := gi.get_surface_override_material(si) as BaseMaterial3D
			if bm and bm.shading_mode == BaseMaterial3D.SHADING_MODE_UNSHADED:
				var nb := bm.duplicate() as BaseMaterial3D
				nb.albedo_color = bm.albedo_color * Color(0.22, 0.25, 0.4)
				gi.set_surface_override_material(si, nb)
		var mo := gi.material_override as BaseMaterial3D
		if mo and mo.shading_mode == BaseMaterial3D.SHADING_MODE_UNSHADED and not str(gi.name).contains("cartao_floresta"):
			var nm2 := mo.duplicate() as BaseMaterial3D
			nm2.albedo_color = mo.albedo_color * Color(0.22, 0.25, 0.4)
			gi.material_override = nm2
	for mmi2: Node in sala.find_children("*", "MultiMeshInstance3D", true, false):
		if str(mmi2.name).begins_with("junto_"):
			# as peças juntadas (r39g) levam o material na própria malha (cópia nossa): escurece as sem luz
			var mj := (mmi2 as MultiMeshInstance3D).multimesh.mesh
			for sj in mj.get_surface_count():
				var bj := mj.surface_get_material(sj) as BaseMaterial3D
				if bj and bj.shading_mode == BaseMaterial3D.SHADING_MODE_UNSHADED and mj is ArrayMesh:
					var nj := bj.duplicate() as BaseMaterial3D
					nj.albedo_color = bj.albedo_color * Color(0.22, 0.25, 0.4)
					(mj as ArrayMesh).surface_set_material(sj, nj)
		var mmo := (mmi2 as MultiMeshInstance3D).material_override as BaseMaterial3D
		if mmo and mmo.shading_mode == BaseMaterial3D.SHADING_MODE_UNSHADED and not str(mmi2.name).begins_with("noite_"):
			var nm3 := mmo.duplicate() as BaseMaterial3D
			nm3.albedo_color = mmo.albedo_color * Color(0.22, 0.25, 0.4)
			(mmi2 as MultiMeshInstance3D).material_override = nm3
	# a água: lisa e com especular alto, para a lua deixar um brilho frio
	for m: Variant in sala.get("_agua_mats"):
		var am := m as StandardMaterial3D
		if am:
			am.roughness = 0.08
			am.metallic_specular = 1.0
			am.albedo_color = Color(0.35, 0.42, 0.6)   # a água de dia, puxada para o azul da noite
	# os cartões de dia (sem luz) acendiam no escuro: puxados para o azul-noite
	for c: Node in sala.get_children():
		if str(c.name).contains("cartao_") and c is MeshInstance3D:
			var cm := (c as MeshInstance3D).material_override as StandardMaterial3D
			if cm:
				cm.albedo_color = Color(0.16, 0.19, 0.30)
	var dirm := "res://assets/modelos/moinho/fundo/"
	var arte_mata := ResourceLoader.exists(dirm + "mata_noite_perto.png")
	if arte_mata:
		# a mata de várzea da arte em 3 anéis em volta do centro do _fundo_moinho (0; −3); o arvoredo e as colinas de dia somem
		for c3: Node in sala.get_children():
			var nm3 := str(c3.name)
			if c3 is MeshInstance3D and (nm3.contains("cartao_arvoredo") or nm3.contains("cartao_colinas_longe")):
				(c3 as MeshInstance3D).visible = false
		var cc := Vector2(0, -3)
		sala._anel_cartoes(dirm + "mata_noite_longe.png", 52.0, 24.0, 60.0, 0.0, 8, cc)
		sala._anel_cartoes(dirm + "mata_noite_meio.png", 40.0, 18.0, 46.0, 0.0, 8, cc)
		sala._anel_cartoes(dirm + "mata_noite_perto.png", 32.0, 14.0, 36.0, 0.0, 8, cc)
		for c2: Node in sala.get_children():
			if str(c2.name).contains("cartao_mata_noite") and c2 is MeshInstance3D:
				var m2 := (c2 as MeshInstance3D).material_override as StandardMaterial3D
				if m2:
					m2.disable_fog = true   # a silhueta contra o céu (a névoa para em 48 m)
				c2.set_meta("sem_deco", true)
		_grama_moinho(sala)
		_agua_noite_moinho(sala)
		_sub_bosque_moinho(sala)
	else:
		if not arte_ceu:
			_ceu_noite(sala)
		# provisório: pinheiros perto (fora do trigal, das casas do fundo e do riacho)
		_floresta(sala, 24.0, 46.0, 150, Vector2(0, -6),
			[Rect2(-25, -28, 50, 13), Rect2(8, -40, 16, 14), Rect2(-5, -60, 10, 60), Rect2(-12, -6, 24, 18)])
	Jogo.log_lab("NOITE: Moinho à noite (céu %s, mata %s)" % ["da arte" if arte_ceu else "provisório", "da arte" if arte_mata else "provisória"])



## r42 (relatório da arte, item 3): o chão de fora do Moinho (plano de 60 x 40 m de cor lisa) ganha a grama de várzea
## HD (128 px por 4 m) e um plano maior por baixo, 130 x 130 m em volta de (0; −3), para o chão chegar até a mata.
static func _grama_moinho(sala: Sala) -> void:
	var cam := "res://assets/modelos/moinho/fundo/chao_grama_moinho_hd.png"
	if not ResourceLoader.exists(cam):
		return
	var tex: Texture2D = load(cam)
	var campo := sala.get_node_or_null("campo_fora") as Node3D
	var y := -0.12
	if campo:
		y = campo.position.y
		campo.visible = false   # o plano liso cobria o riacho (y −0,12 sobre a água a −0,25)
	# 130 x 132 m em volta de (0; −3), em 3 peças: os dois lados do riacho (|x| > 1,3) e o fim depois da água estendida
	var z_a := -69.0
	var z_b := 63.0
	for r: Rect2 in [Rect2(-66, z_a, 64.7, z_b - z_a), Rect2(1.3, z_a, 64.7, z_b - z_a), Rect2(-1.3, z_a, 2.6, 27.0)]:
		var pl := MeshInstance3D.new()
		var pm := PlaneMesh.new()
		pm.size = r.size
		pl.mesh = pm
		pl.material_override = _mat_grama(tex, r.size / 4.0)
		pl.name = "noite_grama_moinho"
		pl.set_meta("sem_deco", true)
		pl.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		sala.add_child(pl, true)
		pl.position = Vector3(r.position.x + r.size.x * 0.5, y, r.position.y + r.size.y * 0.5)


static func _mat_grama(tex: Texture2D, esc: Vector2) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_texture = tex
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC
	m.texture_repeat = true
	m.uv1_scale = Vector3(esc.x, esc.y, 1)
	m.roughness = 1.0
	m.metallic_specular = 0.2
	return m


## r42 (relatório da arte, item 4): a água do riacho (lado de fora) com a faixa da lua pintada, mesmo formato de 3
## quadros; o canal de dentro fica com a de dia. Lisa e com especular alto como as outras.
static func _agua_noite_moinho(sala: Sala) -> void:
	var cam := "res://assets/modelos/moinho/exterior/agua_quadros_noite.png"
	if not ResourceLoader.exists(cam):
		return
	var tex: Texture2D = load(cam)
	# o riacho acabava em z −23,35 (margens até −21); a arte pede que entre na mata (anel 1 em z −39): água de
	# 2,6 m (até a grama dos lados) de −21 a −42, 1 cm abaixo da antiga
	sala._agua(Vector3(0, -0.26, -31.5), Vector2(2.6, 21.0), "agua_riacho_noite")
	var n := 0
	for mi: Node in sala.find_children("*", "MeshInstance3D", true, false):
		if not str(mi.name).begins_with("agua_riacho"):
			continue
		var m := (mi as MeshInstance3D).material_override as StandardMaterial3D
		if m:
			m.albedo_texture = tex
			m.albedo_color = Color.WHITE   # a textura já é de noite
			m.roughness = 0.08
			m.metallic_specular = 1.0
			n += 1
	Jogo.log_lab("NOITE água do riacho: %d planos com a faixa da lua" % n)


## r42 (relatório da arte, item 5): chão entre o trigal e a mata (24–34 m do centro): tronco caído, moita de junco
## (perto do riacho), arbusto, toco e pedra da Forja; 36 peças, giro livre, escala 0,8–1,3, sem colisão e sem sombra.
static func _sub_bosque_moinho(sala: Sala) -> void:
	var pecas := {"tronco_caido": "res://assets/modelos/moinho/fundo/tronco_caido.glb",
		"moita_junco": "res://assets/modelos/moinho/fundo/moita_junco.glb",
		"arbusto_escuro": "res://assets/modelos/fundo/arbusto_escuro.glb",
		"toco": "res://assets/modelos/fundo/toco.glb",
		"pedra_musgo": "res://assets/modelos/fundo/pedra_musgo.glb"}
	var rng := RandomNumberGenerator.new()
	rng.seed = 4242
	var por: Dictionary = {}
	var centro := Vector2(0, -3)
	var tent := 0
	var n := 0
	while n < 36 and tent < 2000:
		tent += 1
		var a := rng.randf_range(0.0, TAU)
		var r := rng.randf_range(25.0, 34.0)
		var p := centro + Vector2(cos(a) * r, sin(a) * r)
		if p.y > -2.0:
			continue   # o lado da casa e do quintal fica como está
		var nm: String
		if absf(p.x) < 4.0:
			nm = "moita_junco"   # beira do rio
		elif absf(p.x) < 2.0:
			continue
		else:
			nm = ["tronco_caido", "arbusto_escuro", "arbusto_escuro", "toco", "pedra_musgo", "moita_junco"][rng.randi_range(0, 5)]
		if absf(p.x) < 1.6:
			continue   # dentro da água
		var e := rng.randf_range(0.8, 1.3)
		if not por.has(nm):
			por[nm] = []
		(por[nm] as Array).append(Transform3D(Basis(Vector3.UP, rng.randf_range(0, TAU)).scaled(Vector3(e, e, e)), Vector3(p.x, -0.12, p.y)))
		n += 1
	for nm: String in por:
		if not ResourceLoader.exists(pecas[nm]):
			continue
		var xfs: Array = por[nm]
		var modelo := sala._glb(pecas[nm])
		sala.add_child(modelo)
		for c: Node in modelo.find_children("*", "MeshInstance3D", true, false):
			var mi := c as MeshInstance3D
			var base := modelo.global_transform.affine_inverse() * mi.global_transform
			var mm := MultiMesh.new()
			mm.transform_format = MultiMesh.TRANSFORM_3D
			mm.mesh = mi.mesh
			mm.instance_count = xfs.size()
			for k in xfs.size():
				mm.set_instance_transform(k, (xfs[k] as Transform3D) * base)
			var mmi := MultiMeshInstance3D.new()
			mmi.multimesh = mm
			mmi.name = "noite_sub_" + nm
			mmi.set_meta("sem_deco", true)
			mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			sala.add_child(mmi)
		modelo.queue_free()
	Jogo.log_lab("NOITE sub-bosque do Moinho: %d peças" % n)


## r43 (D103): o Porto à noite, com os critérios da Forja e do Moinho (D097, D100, D102). Lua sobre o mar (−Z) com a
## faixa de reflexo animada na água, noite escura, sombras suaves, luzes quentes de raio grande (lampiões, caldeira,
## armazém), névoa do mar leve que para antes do horizonte, céu do reino. A bola do mastro e a boia ganham luz para
## a maré continuar legível. Céu e cidade provisórios até a arte mandar os do Porto (`porto/fundo/ceu_noite_porto.png`).
static func _noite_porto(sala: Sala) -> void:
	var po: PortoSala = sala.porto
	var horizonte := Color("#1e2a48")
	var ceu_porto := "res://assets/modelos/porto/fundo/ceu_noite_porto.png"
	var ceu_forja := "res://assets/modelos/fundo/ceu_noite_forja.png"
	var arte_ceu := ResourceLoader.exists(ceu_porto)
	var we := _achar(sala, "WorldEnvironment") as WorldEnvironment
	if we and we.environment:
		var env := we.environment
		var sky := Sky.new()
		var pm := PanoramaSkyMaterial.new()
		pm.filter = false
		pm.energy_multiplier = 0.6
		pm.panorama = load(ceu_porto if arte_ceu else ceu_forja)   # provisório: o céu do reino da Forja
		sky.sky_material = pm
		env.background_mode = Environment.BG_SKY
		env.sky = sky
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.13, 0.16, 0.30)
		env.ambient_light_energy = 0.28
		env.fog_enabled = true
		env.fog_mode = Environment.FOG_MODE_DEPTH
		env.fog_depth_begin = 22.0   # névoa do mar leve: o horizonte (anel a 140 m) fica fora dela
		env.fog_depth_end = 95.0
		env.fog_density = 0.5
		env.fog_light_color = horizonte
		env.fog_sky_affect = 0.0
		env.glow_enabled = true
		env.glow_intensity = 0.35
		env.glow_bloom = 0.0
		env.glow_hdr_threshold = 1.3
		env.tonemap_exposure = 1.0
	# a lua da arte: azimute 15, elevação 26, sobre o mar; a luz vem do mar para a cidade
	for l: Node in sala.find_children("*", "DirectionalLight3D", true, false):
		var dl := l as DirectionalLight3D
		dl.light_color = Color(0.62, 0.72, 1.0)
		dl.light_energy = 0.65
		dl.rotation_degrees = Vector3(-26, 165, 0)
		dl.shadow_blur = 3.0
		dl.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
		dl.directional_shadow_max_distance = 40.0
	# fogo da caldeira e o lampião do armazém: raio maior e queda suave (D100)
	if sala.fogo:
		sala.fogo.omni_range = 6.0
		sala.fogo.omni_attenuation = 1.0
		sala.fogo.shadow_blur = 2.5
	for l2: Node in sala.find_children("*", "OmniLight3D", true, false):
		var o := l2 as OmniLight3D
		if o == sala.fogo or str(o.name).begins_with("noite_"):
			continue
		o.omni_range *= 1.4
		o.omni_attenuation = minf(o.omni_attenuation, 0.9)
		o.light_energy *= 0.6
		o.shadow_blur = 2.5
	# os lampiões de poste (acesos, só emissivos de dia) ganham luz de verdade
	var n_postes := 0
	for n: Node in sala.find_children("*", "Node3D", true, false):
		if not str(n.scene_file_path).contains("lampiao_poste") or not (n as Node3D).is_visible_in_tree():
			continue
		var alvo := n.find_child("vidro", true, false) as Node3D
		var lz := OmniLight3D.new()
		lz.name = "noite_poste"
		lz.light_color = Color(1.0, 0.66, 0.32)
		lz.light_energy = 1.0
		lz.omni_range = 7.0
		lz.omni_attenuation = 0.9
		sala.add_child(lz, true)
		lz.global_position = (alvo.global_position if alvo else (n as Node3D).global_position + Vector3(0, 2.3, 0)) + Vector3(0, -0.1, 0)
		n_postes += 1
	# a maré legível: a bola do mastro brilha vermelha com uma lanterna no topo; a boia acende fraco
	for sg: Dictionary in po.sinais:
		var bola: Node3D = sg["bola"]
		po._emissivo(bola, 0.9, Color(1.0, 0.35, 0.25))
		var lt := OmniLight3D.new()
		lt.name = "noite_sinal"
		lt.light_color = Color(1.0, 0.7, 0.4)
		lt.light_energy = 0.7
		lt.omni_range = 4.5
		lt.omni_attenuation = 0.9
		bola.add_child(lt, true)   # sobe e desce com a bola
		lt.global_position = bola.global_position + Vector3(0.0, 0.5, 0.5)
	if po.boia:
		po._emissivo(po.boia, 0.5, Color(1.0, 0.45, 0.35))
	# as réguas de maré: a marca acende e uma luz fraca no alto deixa ler os números
	for rg: Dictionary in po.reguas:
		var mk: Node3D = rg["marca"]
		po._emissivo(mk, 0.8)
		var rl := OmniLight3D.new()
		rl.name = "noite_regua"
		rl.light_color = Color(1.0, 0.75, 0.45)
		rl.light_energy = 0.6
		rl.omni_range = 3.5
		rl.omni_attenuation = 0.9
		var pai := mk.get_parent() as Node3D
		sala.add_child(rl, true)
		rl.global_position = Vector3(pai.global_position.x, 0.9, pai.global_position.z + 0.6) if pai else mk.global_position + Vector3(0, 1.5, 0.6)
	# o mar da arte (mesmos 4 quadros e tempo, recoloridos de noite)
	var mar: Array = po._carregar(["agua_mar_noite_0", "agua_mar_noite_1", "agua_mar_noite_2", "agua_mar_noite_3"])
	var arte_mar := not mar.is_empty()
	if arte_mar:
		po.set("_quadros_funda", mar)
		po.set("_quadros_raso", mar)
	# os cartões do fundo (casario, morro, horizonte com farol, ilha, navios) têm versão _noite já pintada: troca
	var n_cart := 0
	var trocados: Array = []
	for mi0: Node in sala.find_children("*", "MeshInstance3D", true, false):
		var m0 := (mi0 as MeshInstance3D).material_override as StandardMaterial3D
		if m0 == null or m0.albedo_texture == null:
			continue
		var cam0 := m0.albedo_texture.resource_path
		if not cam0.begins_with("res://assets/modelos/porto/fundo/") or cam0.contains("_noite"):
			continue
		var cn := cam0.get_basename() + "_noite.png"
		if ResourceLoader.exists(cn):
			m0.albedo_texture = load(cn)
			m0.disable_fog = true   # a noite já vem pintada; a névoa não apaga o horizonte
			trocados.append(mi0)
			n_cart += 1
	# o que é sem luz e ficou de dia (mar sem arte, fitas, outros) acendia no escuro: puxado para o azul-noite
	var espuma: Array = []
	for b: Dictionary in po.get("_batidas"):
		espuma.append(b["mat"])
	if po.get("_mat_faixa"):
		espuma.append(po.get("_mat_faixa"))
	for mi: Node in sala.find_children("*", "MeshInstance3D", true, false):
		var gi := mi as MeshInstance3D
		if str(gi.name).begins_with("noite_") or gi.get_script() != null or gi in trocados:
			continue
		var bm := gi.material_override as StandardMaterial3D
		if bm == null or bm.shading_mode != BaseMaterial3D.SHADING_MODE_UNSHADED or bm.emission_enabled:
			continue
		if gi == po.agua_funda or gi == po.agua_rasa:
			bm.albedo_color = Color.WHITE if arte_mar else Color(0.20, 0.27, 0.45)   # sem a arte: os quadros de dia, escurecidos
		elif bm in espuma:
			bm.albedo_color = bm.albedo_color * Color(0.42, 0.48, 0.62)
		else:
			var nb := bm.duplicate() as StandardMaterial3D
			nb.albedo_color = bm.albedo_color * Color(0.22, 0.25, 0.4)
			if str(gi.name) == "horizonte_porto":
				nb.disable_fog = true
			gi.material_override = nb
	for mm: Node in sala.find_children("*", "MultiMeshInstance3D", true, false):
		var mmo := (mm as MultiMeshInstance3D).material_override as StandardMaterial3D
		if mmo and mmo.shading_mode == BaseMaterial3D.SHADING_MODE_UNSHADED and not str(mm.name).begins_with("noite_"):
			var nm := mmo.duplicate() as StandardMaterial3D
			nm.albedo_color = mmo.albedo_color * Color(0.42, 0.48, 0.62)
			(mm as MultiMeshInstance3D).material_override = nm
	# a faixa da lua no mar (segue a câmera em X e a maré em Y)
	if po.agua_funda:
		var fx := MeshInstance3D.new()
		fx.set_script(load("res://scripts/local/faixa_lua.gd"))
		fx.name = "noite_faixa_lua"
		fx.set("agua", po.agua_funda)
		sala.add_child(fx)
	Jogo.log_lab("NOITE: Porto à noite (céu %s, mar %s, %d cartões de noite, %d lampiões com luz, %d sinais de maré)" % [
		"da arte" if arte_ceu else "provisório", "da arte" if arte_mar else "escurecido", n_cart, n_postes, po.sinais.size()])


## r44 (D101): Torre e Mansão já são noite; recebem só a luz da noite dos outros cenários (D097, D100): lua fria
## como luz principal fora, com 2 cascatas de sombra até 40 m e borda suave; luzes quentes (lareira, lustre,
## candelabros, velas, fogão de alquimista) com raio maior e queda suave; névoa que não engole a silhueta.
## Céu: o do reino (fundo/ceu_noite_forja.png) com `--lab-noite-ceu=reino`; no padrão fica o
## céu próprio de cada cenário (estrelas da Torre, céu de gala da Mansão), que a comparação mostrou melhor.
static func _noite_luz(sala: Sala) -> void:
	var id := str(sala.cen.get("id", ""))
	var reino := str(Jogo.lab.get("noite-ceu", "")) == "reino"
	var we := _achar(sala, "WorldEnvironment") as WorldEnvironment
	if we and we.environment:
		var env := we.environment
		if reino:
			var sky := Sky.new()
			var pm := PanoramaSkyMaterial.new()
			pm.panorama = load("res://assets/modelos/fundo/ceu_noite_forja.png")
			pm.filter = false
			pm.energy_multiplier = 0.6
			sky.sky_material = pm
			env.sky = sky
			env.background_mode = Environment.BG_SKY
			env.background_energy_multiplier = 1.0
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.2, 0.22, 0.42)   # um passo acima da Forja: aqui quase tudo é parede de pedra na sombra
		env.ambient_light_energy = 0.38
		env.fog_enabled = true
		env.fog_mode = Environment.FOG_MODE_DEPTH
		env.fog_depth_begin = 22.0
		env.fog_depth_end = 90.0
		env.fog_density = 0.45
		env.fog_light_color = Color("#1e2a48")
		env.fog_sky_affect = 0.0
		env.glow_enabled = true
		env.glow_intensity = 0.4
		env.glow_bloom = 0.0
		env.glow_hdr_threshold = 1.2
	var n_dir := 0
	for l: Node in sala.find_children("*", "DirectionalLight3D", true, false):
		var dl := l as DirectionalLight3D
		if not dl.visible:
			continue
		if n_dir > 0:
			dl.visible = false   # uma lua só
			continue
		dl.light_color = Color(0.62, 0.72, 1.0)
		dl.light_energy = 0.65
		if reino:
			dl.rotation_degrees = Vector3(-32, 45, 0)   # a lua do céu do reino
		dl.shadow_enabled = not Jogo.lab.has("noite-sem-sombra-lua")   # lab: mede o custo da sombra da lua
		dl.shadow_blur = 3.0
		dl.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
		dl.directional_shadow_max_distance = 40.0
		if Jogo.lab.has("noite-sombra-orto"):
			dl.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
			dl.directional_shadow_max_distance = float(Jogo.lab.get("noite-sombra-orto", "30"))
		n_dir += 1
	var n_omni := 0
	for l2: Node in sala.find_children("*", "OmniLight3D", true, false):
		var o := l2 as OmniLight3D
		if str(o.name).begins_with("noite_"):
			continue
		if not Jogo.lab.has("noite-raio-igual"):
			o.omni_range *= 1.4
		o.omni_attenuation = minf(o.omni_attenuation, 0.9)
		o.shadow_blur = 2.5
		n_omni += 1
	for l3: Node in sala.find_children("*", "SpotLight3D", true, false):
		var sp := l3 as SpotLight3D
		sp.spot_range *= 1.3
		sp.spot_attenuation = minf(sp.spot_attenuation, 0.9)
		sp.shadow_blur = 2.5
	Jogo.log_lab("NOITE: %s, luz da noite (céu %s, %d lua, %d luzes quentes)" % [id, "do reino" if reino else "próprio", n_dir, n_omni])
