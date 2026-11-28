class_name Sala
extends Node3D
## A forja, montada a partir do cenário (r8, D033: res://dados/cenarios/forja.json via Cenario.de):
## cada sala do tamanho tem uma "montagem" aqui (oficina_forja, deposito_kit, quintal_terra, fora_kit).
## P = oficina (+ fora da porta, com a carroça); M = + depósito 4x4 m pela porta leste; G = + quintal 8x6 m
## de terra com cerca baixa, céu de fim de tarde e a carroça dentro dele.
## Oficina: sala 6x6 m do kit (res://assets/modelos/kit), fogo quente da fornalha, janela fria, névoa.

const ESCALA_FORNALHA := 1.3
const BOCA := Vector3(0.0, 0.62, -1.42)        # boca da fornalha (o ralo)
const PORTA := Vector3(0.0, 0.0, 2.75)         # soleira, do lado de dentro
const CARROCA := Vector3(0.0, 0.0, 4.6)          # a do P (use sala.carroca: no G ela fica no quintal)
const SPAWN := Vector3(0.0, 0.0, 2.2)
# r3 (guardar): estante na parede leste e painel de ferramentas na parede norte (greybox).
# Cada lugar é um contorno vazio de uma classe; o objeto só encaixa no contorno da sua classe.
const ESTANTE_X := 2.78
const SLOTS := {
	"livro": [Vector3(2.78, 1.21, -2.05), Vector3(2.78, 1.21, -1.75), Vector3(2.78, 1.21, -1.45), Vector3(2.78, 1.21, -1.15),
		Vector3(2.78, 1.21, -0.85), Vector3(2.78, 1.81, -2.05), Vector3(2.78, 1.81, -1.75), Vector3(2.78, 1.81, -1.45),
		Vector3(2.78, 1.81, -1.15), Vector3(2.78, 1.81, -0.85)],
	"panela": [Vector3(2.78, 0.58, -2.0), Vector3(2.78, 0.58, -1.55), Vector3(2.78, 0.58, -1.1), Vector3(2.78, 0.58, -0.7)],
	"pote": [Vector3(2.78, 0.61, -1.85), Vector3(2.78, 0.61, -1.45), Vector3(2.78, 0.61, -1.05), Vector3(2.78, 0.61, -0.7),
		Vector3(2.78, 1.22, -1.4), Vector3(2.78, 1.22, -0.95)],
	"ferramenta": [Vector3(1.35, 1.15, -2.93), Vector3(1.85, 1.15, -2.93), Vector3(2.35, 1.15, -2.93),
		Vector3(1.35, 1.55, -2.93), Vector3(1.85, 1.55, -2.93), Vector3(2.35, 1.55, -2.93)],
}
## r44b: onde fica o barril (ou o baú) do roubo neste cenário/tamanho: "barril" [x, z] no tamanho, ou o padrão.
static func barril_pos(c: Dictionary) -> Vector3:
	var b: Array = c.get("barril", [])
	if b.size() >= 2:
		return Vector3(float(b[0]), 0.0, float(b[1]))
	return MODELOS["barril"][0]


const MODELOS := {
	"fornalha": [Vector3(0.0, 0.0, -2.3), 0.0],
	"bigorna": [Vector3(-0.7, 0.0, -0.1), 25.0],
	"barril": [Vector3(-1.5, 0.0, -1.9), 10.0],
}

var fogo: OmniLight3D
var _t := 0.0
var _kit := "res://assets/modelos/kit"
var cen: Dictionary = {}
var carroca := CARROCA
var spawn := SPAWN             # r17: o moinho tem a porta em x = 2
var porta := PORTA
var boca := BOCA               # r18: onde se queima (fornalha na Forja, estufa no Moinho)
var canais: Array = []         # r18: ralo em linha [{pts: [Vector3...], largura, cuspe}] (o canal do moinho)
var tremonha := Vector3.INF    # r18: segundo ralo (só restos pequenos), no mezanino
var barreira := false
var pocos: Array = []          # r20: ralo em coluna (a Torre): [{centro: Vector2, r}]
var estante_frente := Vector3(-1, 0, 0)   # r21: para onde a estante olha (o robô para na frente dela)
var boca_frente := Vector3(0, 0, 1)   # r21: para onde a boca do atanor olha
var _escadinha_col: Array = []
var atalho_aberto := false     # r20: a estante-selo girou (escadinha galeria → laboratório)
var _estante_selo: Node3D
const TETO_LAB_EMISSAO := 0.08   # r36: o teto do laboratório visto de baixo (sem omni nova)
var _estante_selo_col: StaticBody3D
var calha_boca := Vector3.INF  # r20: boca da calha (terraço, só desce; barra quem carrega o artefato)
var calha_saida := Vector3.INF
var disco: Node3D = null        # r38 (D087, torre-r4): o disco mágico que desce com o jogador (no lugar da calha)
var disco_anel: MeshInstance3D = null
var portas_vao: Array = []     # r39 (CR-10, D082 item 3): PortaVao montadas pela sala (porta da frente da Mansão...)
var canteiros: Array = []      # r20: [{ang (graus do meio), passagem: Vector3, sebe: StaticBody3D, sebe_vis: Node3D, folhas: Node3D, flores: Array, sino: AudioStreamPlayer3D}]
var ponteiro: MeshInstance3D          # r18: o canal tem barreira só para o jogador (camada 16)
var _porta_dx := 0.0
var slots: Dictionary = {}       # SLOTS com a estante e o painel no lugar do tamanho
var _tem_deposito := false
var porto: PortoSala = null   # r28: o Porto (maré, água, régua)
var mansao: MansaoSala = null   # r29: a Mansão (porta de onda, quadro de campainhas)
var fogos_extra: Array = []   # r12 (Fole de Bolso): chamas onde também dá para queimar


func montar(cenario: Dictionary = {}) -> void:
	cen = cenario if not cenario.is_empty() else Cenario.de("forja", "P")
	carroca = cen["carroca"]
	_kit = str(cen.get("kit", "res://assets/modelos/kit"))
	var sm: Dictionary = (cen["salas"] as Dictionary).values()[0]
	for sid0: String in cen["ordem"]:
		if str(cen["salas"][sid0]["montagem"]) in ["oficina_forja", "moenda_greybox", "casa_da_roda"]:
			sm = cen["salas"][sid0]
	_porta_dx = float(sm.get("porta_dx", 0.0))
	porta = PORTA + Vector3(_porta_dx, 0, 0)
	spawn = Cenario.v3(sm["spawn"]) if sm.has("spawn") else SPAWN
	canais = cen.get("canais", [])
	for pc: Dictionary in cen.get("pocos", []):
		pocos.append({"centro": Cenario.v2(pc["centro"]), "r": float(pc["r"])})
	_tem_deposito = (cen["salas"] as Dictionary).has("deposito") or (cen["salas"] as Dictionary).has("celeiro")   # sala a leste (vão na parede)
	var eo: Vector3 = cen["estante_off"]
	var po: Vector3 = cen["painel_off"]
	# lugares: {xf (Transform3D), forma, base (true: a origem é o centro da base do objeto)}
	for cl: String in SLOTS.keys():
		slots[cl] = (SLOTS[cl] as Array).map(func(v: Vector3) -> Dictionary:
			var b := Basis.from_euler(Vector3(0, PI / 2, 0)) if cl == "livro" else Basis.IDENTITY
			return {"xf": Transform3D(b, v + (po if cl == "ferramenta" else eo)), "forma": cl, "base": false})
	_ambiente()
	for sid: String in cen["ordem"]:
		match str(cen["salas"][sid]["montagem"]):
			"oficina_forja":
				_sala_kit()
				_modelos()
				_luzes()
				_colisoes()
			"casa_da_roda":
				_casa_da_roda()
			"torre":
				_torre()
			"fora_torre":
				_fora_torre()
			"patio_torre":
				_patio_torre()
			"nenhuma":
				pass
			"porto":
				porto = PortoSala.new()   # r28 (CR-07): o greybox do Porto (P e M)
				porto.montar(self)
			"mansao":
				mansao = MansaoSala.new()   # r29 (CR-08): o greybox da Mansão (P e M)
				mansao.montar(self)
			"terreiro_moinho", "margem_moinho":
				_area_externa(sid)
			"moenda_greybox":
				_sala_kit()
				_modelos(["bigorna"])
				_luzes()
				_colisoes(true)
				_moenda()
			"celeiro_greybox":
				_deposito("celeiro")
			"exterior_moinho":
				_exterior_moinho()
			"ponte_moinho":
				pass   # a ponte, a água e a roda vêm junto com o exterior
			"deposito_kit":
				_deposito()
			"quintal_terra":
				_quintal()
			"fora_kit":
				_exterior()
	_carroca()
	_janelas()
	_fundo()
	if str(cen.get("id", "")) == "moinho":
		_moinho_r38()
	for tv: Dictionary in cen.get("travas", []):
		_trava(tv)   # r38 (CR-11, D081): a porta que não abre neste tamanho
		Jogo.log_lab("LAB trava %s-%s %s em %s" % [tv["a"], tv["b"], tv["tipo"], tv["pos"]])
	if arte_guardar():
		_estante_arte(eo)
		_painel_arte(po)
	else:
		_estante(eo, po)


func _caixa_visivel(tam: Vector3, pos: Vector3, cor: Color, colide := true) -> void:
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
	if colide:
		caixa_colisao(tam, pos)


## Estante (3 tábuas) e painel de ferramentas: greybox marrom, deslocados para a sala da mobília do tamanho
## (oficina no P, depósito no M/G). PLACEHOLDER: estante, painel (arte por nome em cen.pecas, ver _arte()).
func _estante(eo := Vector3.ZERO, po := Vector3.ZERO) -> void:
	var madeira := Color(0.36, 0.22, 0.13)
	var z0 := -2.35
	var z1 := -0.45
	var zc := (z0 + z1) * 0.5
	var larg := z1 - z0
	_caixa_visivel(Vector3(0.04, 2.1, larg), Vector3(2.96, 1.05, zc) + eo, madeira.darkened(0.3))      # fundo
	for y: float in [0.45, 1.05, 1.65]:
		_caixa_visivel(Vector3(0.38, 0.04, larg), Vector3(ESTANTE_X, y, zc) + eo, madeira)               # tábuas
	for z: float in [z0, z1]:
		_caixa_visivel(Vector3(0.38, 2.1, 0.04), Vector3(ESTANTE_X, 1.05, z) + eo, madeira.darkened(0.15)) # laterais
	_caixa_visivel(Vector3(1.6, 0.9, 0.03), Vector3(1.85, 1.35, -2.97) + po, madeira.lightened(0.1), false)  # painel


## r9: a arte da Noct para guardar (estante, painel, objetos) está ligada e presente?
static var _arte_guardar_cache := -1


## r39f: guardada em cache. Era chamada por objeto, por lugar e por quadro (local._checar_slot -> _forma_ok), com dois
## ResourceLoader.exists cada vez.
static func arte_guardar() -> bool:
	if _arte_guardar_cache < 0:
		_arte_guardar_cache = 1 if (bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists("res://assets/modelos/guardar/estante.glb") 			and ResourceLoader.exists("res://assets/modelos/guardar/painel_ferramentas.glb")) else 0
	return _arte_guardar_cache == 1


## Quantos lugares a classe tem (estante e painel da Noct: 10 livros, 3 panelas, 6 potes, 6 ferramentas).
static func n_lugares(cl: String) -> int:
	if arte_guardar():
		return {"livro": 10, "panela": 3, "pote": 6, "ferramenta": 6, "prata": 4, "bengala": 3, "pasta": 4, "bola": 7}.get(cl, 0)
	return (SLOTS.get(cl, []) as Array).size()


## Estante da Noct: pivô no chão, centro da face de trás, frente +Z. Encosta na parede leste da sala da mobília
## (gira -90° em Y: a frente olha -X). Os lugares saem dos nós lugar_<classe>_N.
func _estante_arte(eo: Vector3) -> void:
	var e := _arte("estante")
	add_child(e)
	e.position = Vector3(2.995, 0, -1.4) + eo
	e.rotation_degrees.y = -90.0
	var ep: Array = cen.get("estante_pos", [])
	if not ep.is_empty():
		# r21 (Torre): lugar e giro próprios (a frente olha o poço), fora da junta da galeria com a espiral
		e.position = Cenario.v3(ep)
		e.rotation_degrees.y = float(cen.get("estante_rot", -90.0))
	estante_frente = e.global_basis.z.normalized() if e.is_inside_tree() else Basis.from_euler(Vector3(0, deg_to_rad(e.rotation_degrees.y), 0)).z
	_ler_lugares(e, ["livro", "panela", "pote"])
	# colisão por peças (os objetos entram entre as prateleiras)
	var xf := e.global_transform
	var pecas := [[Vector3(1.15, 1.8, 0.03), Vector3(0, 0.9, 0.012)], [Vector3(0.05, 1.8, 0.42), Vector3(-0.575, 0.9, 0.21)],
		[Vector3(0.05, 1.8, 0.42), Vector3(0.575, 0.9, 0.21)], [Vector3(1.24, 0.06, 0.42), Vector3(0, 1.77, 0.21)]]
	for topo: float in [0.10, 0.52, 0.94, 1.36]:
		pecas.append([Vector3(1.1, 0.04, 0.37), Vector3(0, topo - 0.02, 0.2)])
	for p: Array in pecas:
		var t: Vector3 = p[0]
		caixa_colisao(Vector3(t.z, t.y, t.x), xf * (p[1] as Vector3))


## Painel da Noct: pivô na borda de baixo, centro da face de trás, base a 0,90 m, na parede norte (frente +Z).
func _painel_arte(po: Vector3) -> void:
	var p := _arte("painel")
	p.name = "painel_guardar"   # r24: o armário de ferramentas quebrado da Forja o substitui
	add_child(p)
	p.position = Vector3(1.85, 0.9, -3.0) + po
	if not Jogo.lab.has("painel-sem-encostar"):
		_encostar_na_parede(p)   # r37 (D075): no Porto ficava 14 cm dentro da parede da arte
	_ler_lugares(p, ["ferramenta"])
	caixa_colisao(Vector3(1.3, 0.8, 0.05), p.global_transform * Vector3(0, 0.4, 0.025))


## r37 (D075): leva o fundo de uma peça de parede (frente +Z local, fundo em z 0) até a face da parede que está
## atrás ou na frente dele, 5 mm para fora. A face é a de triângulo grande virado para +Z mais à frente,
## medida em 6 raios na área da peça (x ±0,5, y 0,1–0,7). Devolve o quanto andou (m).
func _encostar_na_parede(p: Node3D) -> float:
	var inv := p.global_transform.affine_inverse()
	var raios: Array = []
	for rx: float in [-0.62, -0.3, 0.0, 0.3, 0.62]:
		for ry: float in [0.15, 0.6]:
			raios.append(Vector2(rx, ry))
	var hits: Array = []
	var zona := AABB(Vector3(-0.7, 0.0, -0.45), Vector3(1.4, 0.8, 0.9))
	for c: Node in find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		if mi.mesh == null or p.is_ancestor_of(mi) or not mi.is_visible_in_tree():
			continue
		var xf := inv * mi.global_transform
		if not (xf * mi.get_aabb()).intersects(zona):
			continue
		var f: PackedVector3Array = mi.mesh.get_faces()
		for t in range(0, f.size(), 3):
			var a := xf * f[t]
			var b := xf * f[t + 1]
			var d := xf * f[t + 2]
			var cr := (b - a).cross(d - a)
			if cr.length() * 0.5 < 0.05:
				continue   # peça pequena (suporte de vela, prego): não é a parede
			var nrm := cr.normalized()
			if absf(nrm.z) < 0.7:
				continue
			for rp: Vector2 in raios:
				var h: Variant = Geometry3D.segment_intersects_triangle(Vector3(rp.x, rp.y, -0.45), Vector3(rp.x, rp.y, 0.45), a, b, d)
				if h != null:
					hits.append((h as Vector3).z)
	if hits.is_empty():
		return 0.0
	hits.sort()
	var zf: float = hits[hits.size() - 1]   # a face mais à frente (a da parede que o jogador vê)
	var dz := zf + 0.005
	p.global_position += p.global_basis.z.normalized() * dz
	return dz


func _ler_lugares(raiz: Node3D, classes: Array) -> void:
	for cl: String in classes:
		slots[cl] = []
	var nos: Array = raiz.find_children("lugar_*", "", true, false)
	nos.sort_custom(func(a: Node, b: Node) -> bool: return int(_extra(a, "n", 0)) < int(_extra(b, "n", 0)))
	for n: Node in nos:
		var cl := str(_extra(n, "classe", str(n.name).split("_")[1]))
		if slots.has(cl) and classes.has(cl):
			(slots[cl] as Array).append({"xf": (n as Node3D).global_transform, "forma": str(_extra(n, "forma", cl)), "base": true})


static func _extra(n: Node, chave: String, padrao: Variant) -> Variant:
	var ex: Variant = n.get_meta("extras", {})
	return (ex as Dictionary).get(chave, padrao) if ex is Dictionary else padrao


## r8: arte por nome (cen.pecas). Só troca o greybox quando Feel "arte_noct" estiver ligado e o arquivo existir.
func _arte(nome: String) -> Node3D:
	var cam := str((cen.get("pecas", {}) as Dictionary).get(nome, ""))
	if cam == "" or not bool(Feel.FEEL.get("arte_noct", false)) or not ResourceLoader.exists(cam):
		return null
	return _glb(cam)


var _roda: Node3D
var _roda_vel := 0.35
var _agua_mats: Array = []


func _process(delta: float) -> void:
	_t += delta
	if _roda:
		_roda.rotation.z -= _roda_vel * delta   # r17: a roda d'água gira devagar (a água empurra as pás de cima)
	if _engrenagem and _roda:
		_engrenagem.rotation.z = _roda.rotation.z   # o mesmo eixo: a engrenagem de dentro gira junto
	for m: StandardMaterial3D in _agua_mats:
		m.uv1_offset.x = float(int(_t / 0.2) % 3) / 3.0   # 3 quadros, um a cada 0,2 s
	for rf: Array in _reflexos:
		# r26: o reflexo tremula e desliza pouco, no passo da água (0,2 s), em degraus de 2 cm
		var q: MeshInstance3D = rf[0]
		var fase: float = rf[2] + float(int(_t / 0.2))
		(rf[1] as StandardMaterial3D).emission_energy_multiplier = 0.4 * (0.7 + 0.3 * sin(fase * 1.3))
		q.scale.x = 0.8 + 0.2 * absf(sin(fase * 0.9))
	if fogo:
		fogo.light_energy = 3.4 * (0.9 + 0.08 * sin(_t * 11.0) + 0.05 * sin(_t * 23.0 + 1.3))


const CEU_TORRE := "res://assets/modelos/torre/ceu_estrelas.png"
# r26 (D054, rodada 1): água do canal mais viva (cor e brilho) e reflexos de sol na parede
const AGUA_COR := Color("#3a7e88")
const AGUA_BRILHO := Color("#68b4b8")
var _reflexos: Array = []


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
	var fundo: Dictionary = cen.get("fundo", {})
	if not fundo.is_empty() and bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(str(fundo.get("ceu", ""))):
		# r15: céu pintado (equiretangular, nearest) e névoa por distância 18 -> 160 m
		var sky2 := Sky.new()
		var pmat := PanoramaSkyMaterial.new()
		pmat.panorama = load(str(fundo["ceu"]))
		pmat.filter = false
		sky2.sky_material = pmat
		env.background_mode = Environment.BG_SKY
		env.sky = sky2
		env.fog_mode = Environment.FOG_MODE_DEPTH
		var nv: Array = fundo.get("nevoa", [18.0, 160.0])
		env.fog_depth_begin = float(nv[0])
		env.fog_depth_end = float(nv[1])
		env.fog_density = 0.55   # névoa máxima a 160 m: 55% (com 100% o morro do moinho sumia no céu)
		env.fog_light_color = Color(0.55, 0.5, 0.56)
		if fundo.has("nevoa_cor"):
			var nc: Array = fundo["nevoa_cor"]
			env.fog_light_color = Color(float(nc[0]), float(nc[1]), float(nc[2]))   # r17: bruma clara da manhã
			env.ambient_light_color = Color(0.62, 0.66, 0.74)
			env.ambient_light_energy = 0.55
			if str(cen.get("id", "")) == "moinho":
				# r26 (D054, rodada 1 de arte): ambiente mais baixo e mais frio; a luz vem com direção (sol em feixes)
				env.ambient_light_color = Color(0.78, 0.84, 1.0)
				env.ambient_light_energy = 0.35
		env.fog_sky_affect = 0.0
		if Jogo.lab.has("sem-nevoa"):
			env.fog_enabled = false
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	elif str(cen.get("luz", "")) == "noite":
		# r20 (Torre): noite limpa, lua fria (~7.500 K), índigo; poucas luzes reais, velas emissivas, glow
		var skyn := Sky.new()
		if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(CEU_TORRE) and not Jogo.lab.has("ceu-cor"):
			# r26 (D054, rodada 1): o céu de estrelas em pixel art (panorama, nearest), a ~0,6 de energia para a
			# nebulosa não clarear no tonemap; o ambiente continua em cor (o céu não ilumina)
			var pst := PanoramaSkyMaterial.new()
			pst.panorama = load(CEU_TORRE)
			pst.filter = false
			skyn.sky_material = pst
			env.background_energy_multiplier = 0.6
			env.fog_sky_affect = 0.0
		else:
			var smn := ProceduralSkyMaterial.new()
			smn.sky_top_color = Color(0.03, 0.04, 0.12)
			smn.sky_horizon_color = Color(0.14, 0.12, 0.3)
			smn.ground_horizon_color = Color(0.08, 0.07, 0.16)
			smn.ground_bottom_color = Color(0.02, 0.02, 0.05)
			smn.sun_angle_max = 6.0
			skyn.sky_material = smn
		env.background_mode = Environment.BG_SKY
		env.sky = skyn
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.36, 0.38, 0.7)
		env.ambient_light_energy = 0.45
		env.fog_light_color = Color(0.08, 0.08, 0.2)
		env.fog_density = 0.02
		env.glow_intensity = 0.9
		env.glow_bloom = 0.12
	elif str(cen.get("luz", "")) == "gala":
		# r29 (Mansão): noite de gala; o fogo da lareira e o ouro das velas sobre verde-garrafa e madeira nobre
		var skg := Sky.new()
		var ceu_g := "res://assets/modelos/mansao/ceu_noite_mansao.png"
		if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(ceu_g) and not Jogo.lab.has("ceu-cor"):
			# r34 (M1): o céu de gala da arte (lua, mata e ciprestes em silhueta, brilho da cidade), nearest, ~0,6
			var pg := PanoramaSkyMaterial.new()
			pg.panorama = load(ceu_g)
			pg.filter = false
			skg.sky_material = pg
			env.background_energy_multiplier = 0.6
			env.fog_sky_affect = 0.0
		else:
			var smg := ProceduralSkyMaterial.new()
			smg.sky_top_color = Color(0.03, 0.04, 0.1)
			smg.sky_horizon_color = Color(0.12, 0.12, 0.22)
			smg.ground_horizon_color = Color(0.08, 0.08, 0.12)
			smg.ground_bottom_color = Color(0.02, 0.02, 0.04)
			skg.sky_material = smg
		env.background_mode = Environment.BG_SKY
		env.sky = skg
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.5, 0.44, 0.4)
		env.ambient_light_energy = 0.5
		env.fog_density = 0.01
		env.glow_intensity = 0.7
	elif str(cen.get("luz", "")) == "verao":
		# r28 (Porto, D066): dia de verão ao meio-dia: céu azul limpo, ambiente claro e levemente azulado, quase sem névoa.
		# O glow fica baixo e com limiar alto (a cal e o mar claro estouravam no tonemap).
		var skp := Sky.new()
		var ceu_p := "res://assets/modelos/porto/fundo/ceu_porto.png"
		var smp: Material = ProceduralSkyMaterial.new()
		if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(ceu_p):
			var pp := PanoramaSkyMaterial.new()   # r28: panorama de meio-dia da arte (o mar cai em −Z sem girar)
			pp.panorama = load(ceu_p)
			pp.filter = false
			smp = pp
		else:
			smp.sky_top_color = Color(0.26, 0.52, 0.86)
			smp.sky_horizon_color = Color(0.72, 0.86, 0.95)
			smp.ground_horizon_color = Color(0.62, 0.8, 0.82)
			smp.ground_bottom_color = Color(0.2, 0.5, 0.55)
			smp.sun_angle_max = 8.0
		skp.sky_material = smp
		env.background_mode = Environment.BG_SKY
		env.sky = skp
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.9, 0.92, 0.97)   # levemente azulado (menos: a cal saía azul)
		env.ambient_light_energy = 0.42
		env.fog_light_color = Color(0.78, 0.88, 0.95)
		env.fog_density = 0.003
		env.fog_sky_affect = 0.2
		env.glow_intensity = 0.25
		env.glow_hdr_threshold = 1.4
		env.tonemap_exposure = 0.85   # r29: o piso de cal do cais estourava no branco (a textura some)
	elif str(cen.get("luz", "")) == "fim_de_tarde":
		# r8 (G): céu nublado de fim de tarde, frio; a tocha do quintal é o quente
		var sky := Sky.new()
		var sm := ProceduralSkyMaterial.new()
		sm.sky_top_color = Color(0.20, 0.24, 0.36)
		sm.sky_horizon_color = Color(0.52, 0.46, 0.50)
		sm.ground_horizon_color = Color(0.30, 0.26, 0.28)
		sm.ground_bottom_color = Color(0.10, 0.09, 0.10)
		sm.sun_angle_max = 20.0
		sky.sky_material = sm
		env.background_mode = Environment.BG_SKY
		env.sky = sky
		env.fog_light_color = Color(0.32, 0.32, 0.42)
		env.fog_density = 0.035
		env.fog_sky_affect = 0.4
	if str(cen.get("ceu_fora", "")) == "fim_de_tarde" and str(cen.get("luz", "")) == "":
		# r36: Forja P/M: o céu de fim de tarde do G lá fora, sem mexer na luz de dentro (ambiente e névoa do r34)
		var skf := Sky.new()
		var smf := ProceduralSkyMaterial.new()
		smf.sky_top_color = Color(0.20, 0.24, 0.36)
		smf.sky_horizon_color = Color(0.52, 0.46, 0.50)
		smf.ground_horizon_color = Color(0.30, 0.26, 0.28)
		smf.ground_bottom_color = Color(0.10, 0.09, 0.10)
		smf.sun_angle_max = 20.0
		skf.sky_material = smf
		env.background_mode = Environment.BG_SKY
		env.sky = skf
		env.fog_sky_affect = 0.0
	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)


## Carrega um modelo: a cena importada (funciona no export Web) ou, sem import, o GLB cru em runtime.
func _glb(caminho: String) -> Node3D:
	if ResourceLoader.exists(caminho):
		var ps: PackedScene = load(caminho)
		if ps != null:
			var inst: Node3D = ps.instantiate()
			_nearest(inst)
			return inst
	var doc := GLTFDocument.new()
	var st := GLTFState.new()
	if doc.append_from_file(caminho, st) != OK:
		push_error("ASSET faltando: " + caminho)
		var falta := MeshInstance3D.new()
		falta.mesh = BoxMesh.new()
		return falta
	var n: Node3D = doc.generate_scene(st)
	_nearest(n)
	return n


## r39g (desempenho): a cópia ajustada de cada material da arte fica em cache e é compartilhada por todas as cópias
## da mesma peça (antes cada instância ganhava materiais próprios: nada de instanciamento, troca de estado a cada
## malha e nada para juntar em MultiMesh). Quem precisar mudar o material de uma cópia duplica antes (_sem_luz).
static var _mat_cache := {}


func _nearest(root: Node) -> void:
	for c: Node in root.find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		for i in mi.mesh.get_surface_count():
			var m := mi.mesh.surface_get_material(i)
			if m is BaseMaterial3D:
				var k := m.get_instance_id()
				var bm: BaseMaterial3D = _mat_cache.get(k)
				if bm == null:
					bm = (m as BaseMaterial3D).duplicate() as BaseMaterial3D
					bm.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
					bm.roughness = 1.0
					bm.metallic = 0.0
					bm.metallic_specular = 0.2
					_mat_cache[k] = bm
				mi.set_surface_override_material(i, bm)


func _peca(nome: String, pos: Vector3, rot_y: float, pai: Node = self) -> Node3D:
	var cam := _kit.path_join(nome + ".glb")
	if not ResourceLoader.exists(cam):
		cam = "res://assets/modelos/kit".path_join(nome + ".glb")   # r17: o kit do moinho não tem canto, viga, porta...
	var n := _glb(cam)
	pai.add_child(n)
	n.position = pos
	n.rotation_degrees.y = rot_y
	return n


## Rodapé e sujeira junto da parede (r05), filhos da peça de parede, mesma rotação.
## Na parede da porta, só os trechos fora do vão (local x 0–0,525 e 1,5–2).
func _rodape(parede: Node3D, porta := false) -> void:
	var trechos: Array = [[0.0, 2.0]] if not porta else [[0.0, 0.525], [1.5, 2.0]]
	for t: Array in trechos:
		var x0: float = t[0]
		var largura: float = float(t[1]) - x0
		var r := _peca("rodape_2m", Vector3(x0, 0, 0.2875), 0, parede)
		r.scale.x = largura / 2.0
		# r38 (z-fighting): nas quinas as faixas de duas paredes se cruzam no mesmo plano; cada orientação 0,8 mm acima
		var giro_k := int(round(fposmod(parede.rotation_degrees.y, 360.0) / 90.0)) % 4
		var s := _peca("piso_sujeira_borda", Vector3(x0, 0.0008 * giro_k, 0.3475), 0, parede)
		s.scale.x = largura / 2.0
		_sem_sombra(s)


func _sem_sombra(n: Node) -> void:
	for c: Node in n.find_children("*", "GeometryInstance3D", true, false):
		(c as GeometryInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _sala_kit() -> void:
	for xi in [-3.0, -1.0, 1.0]:
		for zi in [-3.0, -1.0, 1.0]:
			var nome := "piso_2x2_b" if (xi == -1.0 and zi == -1.0) else "piso_2x2"
			_peca(nome, Vector3(xi, 0, zi), 0)
	var i := 0
	for x0 in [-3.0, -1.0, 1.0]:
		_kit_parede((_peca(["parede_2x3", "parede_2x3_b", "parede_2x3_c"][i % 3], Vector3(x0, 0, -3.3), 0)))
		i += 1
	for z0 in [-1.0, 1.0, 3.0]:
		var pw := _peca("parede_janela_2x3" if z0 == 1.0 else ("parede_2x3_c" if z0 == -1.0 else "parede_2x3_b"), Vector3(-3.3, 0, z0), 90)
		_rodape(pw)
		_casca(pw, false, z0 == 1.0)   # r36: a casca da janela tem o vão da janelinha do kit
	for z0 in [-3.0, -1.0, 1.0]:
		if z0 == 1.0 and _tem_deposito:
			# r8 (M/G): passagem para o depósito (vão em z 1,525–2,5), sem folha de porta
			_rodape(_peca("parede_porta_2x3", Vector3(3.3, 0, z0), -90), true)
			continue
		var pl2 := _peca(["parede_2x3_c", "parede_2x3", "parede_2x3_b"][int(z0 + 3.0) / 2], Vector3(3.3, 0, z0), -90)
		_rodape(pl2)
		if not _tem_deposito:
			_casca(pl2)   # r38 (z-fighting): com o depósito, a face leste é parede de dentro dele (a casca de fora brigava com ela)
	for x0 in [3.0, 1.0, -1.0]:
		if x0 == 1.0 + _porta_dx:
			var pp := _peca("parede_porta_2x3", Vector3(x0, 0, 3.3), 180)
			_rodape(pp, true)
			_casca(pp, true)
			var porta := _peca("porta", Vector3(0.525, 0, 0.0875), 0, pp)
			porta.rotation_degrees.y = 100.0  # aberta para fora
		else:
			_kit_parede((_peca("parede_2x3", Vector3(x0, 0, 3.3), 180)))
	# r34 (F1, arte placeholder): o telhado de 2 águas da oficina e, no M/G, a meia-água do depósito
	if _casca_arte() and str(cen.get("id", "")) == "forja":
		var tof := _glb(DIR_MODELOS + "oficina_fora/telhado_oficina.glb")
		add_child(tof)
		tof.position = Vector3(0, 3.0, 0)
		if _tem_deposito and ResourceLoader.exists(DIR_MODELOS + "oficina_fora/telhado_deposito.glb"):
			var tdp := _glb(DIR_MODELOS + "oficina_fora/telhado_deposito.glb")
			add_child(tdp)
			tdp.position = Vector3(3.3, 3.0, 1.0)
	for xi in [-3.0, -1.0, 1.0]:
		for zi in [-3.0, -1.0, 1.0]:
			_peca("teto_2x2", Vector3(xi, 3.0, zi), 0)
	for zv in [-1.4, 1.0]:
		_peca("teto_viga", Vector3(-2.0, 2.7, zv), 0)
	# pilar r05 na quina: 3,75 cm para fora do canto, cobrindo as pontas das paredes
	for cx: float in [-3.0, 3.0]:
		for cz: float in [-3.0, 3.0]:
			var px := cx - 0.0375 if cx < 0.0 else cx - 0.3125
			var pz := cz - 0.0375 if cz < 0.0 else cz - 0.3125
			_peca("canto", Vector3(px, 0, pz), 0)
	var jan := SpotLight3D.new()
	jan.light_color = Color(0.55, 0.68, 1.0)
	jan.light_energy = 5.0
	var lj: Dictionary = cen.get("luz_janela", {})
	if not lj.is_empty():
		var cj: Array = lj["cor"]
		jan.light_color = Color(float(cj[0]), float(cj[1]), float(cj[2]))
		jan.light_energy = float(lj.get("energia", 5.0))
		jan.shadow_enabled = true   # as frestas da veneziana viram riscos de luz no chão
	jan.spot_range = 9.0
	jan.spot_angle = 22.0
	add_child(jan)
	jan.position = Vector3(-3.6, 1.9, 0.0)
	jan.look_at(Vector3(-0.6, 0.0, 0.9))


## r34 (F1, arte placeholder): a casca de fora da parede do kit da Forja (reboco, enxaimel, embasamento), no mesmo
## transform da peça de dentro (ela fica atrás, de z local −0,10 a 0, virada para fora).
func _casca_arte() -> bool:
	if not bool(Feel.FEEL.get("arte_noct", false)):
		return false
	match str(cen.get("id", "")):
		"forja":
			return ResourceLoader.exists(DIR_MODELOS + "oficina_fora/parede_fora_2x3.glb")
		"moinho":   # r36: a casca do Moinho (moinho/r2/casca_2x3), mesmo contrato da Forja
			return ResourceLoader.exists(DIR_MODELOS + "moinho/r2/casca_2x3.glb")
	return false


func _kit_parede(peca: Node3D) -> void:
	_rodape(peca)
	_casca(peca)


func _casca(peca: Node3D, porta := false, janela := false) -> void:
	if peca == null or not _casca_arte():
		return
	if str(cen.get("id", "")) == "moinho":
		# r36: o Moinho não tem casca de porta nem de janela (taparia a veneziana): ali fica o módulo do kit
		if porta or janela:
			return
		var cm := _glb(DIR_MODELOS + "moinho/r2/casca_2x3.glb")
		peca.get_parent().add_child(cm)
		cm.transform = peca.transform
		return
	var nome := "parede_fora_porta_2x3" if porta else "parede_fora_2x3"
	if janela and ResourceLoader.exists(DIR_MODELOS + "oficina_fora/parede_fora_janela_2x3.glb"):
		nome = "parede_fora_janela_2x3"
	var c := _glb(DIR_MODELOS + "oficina_fora/" + nome + ".glb")
	peca.get_parent().add_child(c)
	c.transform = peca.transform


func _modelos(sem: Array = []) -> void:
	var dir := "res://assets/modelos"
	for nome: String in MODELOS.keys():
		if sem.has(nome):
			continue
		var n := _glb(dir.path_join(nome + ".glb"))
		add_child(n)
		n.position = MODELOS[nome][0]
		n.rotation_degrees.y = MODELOS[nome][1]
		if nome == "fornalha":
			n.scale = Vector3.ONE * ESCALA_FORNALHA


func _luzes() -> void:
	fogo = OmniLight3D.new()
	fogo.light_color = Color(1.0, 0.55, 0.22)
	fogo.omni_range = 5.0
	fogo.omni_attenuation = 1.3
	fogo.shadow_enabled = true
	fogo.position = Vector3(0.0, 0.55, -1.55)
	add_child(fogo)
	var lua := DirectionalLight3D.new()
	lua.light_color = Color(0.55, 0.65, 0.95)
	lua.light_energy = 0.15
	lua.rotation_degrees = Vector3(-50, 35, 0)
	add_child(lua)


## r9: colisão da carroça (grupo "carroca": bater nela não quebra o artefato, ela é o destino).
func caixa_colisao_carroca(tam: Vector3, pos: Vector3) -> void:
	caixa_colisao(tam, pos).add_to_group("carroca")


## Caixa de colisão estática (camada 1 = mundo).
func caixa_colisao(tam: Vector3, pos: Vector3, rot_y := 0.0, pai: Node = self) -> StaticBody3D:
	var sb := StaticBody3D.new()
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = tam
	cs.shape = bs
	sb.add_child(cs)
	pai.add_child(sb)
	sb.position = pos
	sb.rotation_degrees.y = rot_y
	return sb


func _colisoes(sem_bigorna := false) -> void:
	caixa_colisao(Vector3(7.0 + 2.0 * absf(_porta_dx), 0.2, 9.0), Vector3(0, -0.1, 1.0))   # chão (dentro e fora da porta)
	caixa_colisao(Vector3(6.6, 0.2, 6.6), Vector3(0, 3.1, 0))              # teto
	caixa_colisao(Vector3(6.6, 3.0, 0.3), Vector3(0, 1.5, -3.15))          # norte (fornalha)
	caixa_colisao(Vector3(0.3, 3.0, 6.6), Vector3(-3.15, 1.5, 0))          # oeste (janela)
	if _tem_deposito:
		caixa_colisao(Vector3(0.3, 3.0, 4.825), Vector3(3.15, 1.5, -0.8875))  # leste até o vão do depósito
		caixa_colisao(Vector3(0.3, 3.0, 0.8), Vector3(3.15, 1.5, 2.9))        # leste depois do vão
		caixa_colisao(Vector3(0.3, 0.91, 0.975), Vector3(3.15, 2.545, 2.0125)) # sobre o vão
	else:
		caixa_colisao(Vector3(0.3, 3.0, 6.6), Vector3(3.15, 1.5, 0))           # leste
	var dx := _porta_dx
	var esq := -3.3
	var e1 := dx - 0.5
	var d0 := dx + 0.47
	var dir := 3.3
	if e1 > esq:
		caixa_colisao(Vector3(e1 - esq, 3.0, 0.3), Vector3((esq + e1) * 0.5, 1.5, 3.15))   # sul, à esquerda da porta
	if dir > d0:
		caixa_colisao(Vector3(dir - d0, 3.0, 0.3), Vector3((d0 + dir) * 0.5, 1.5, 3.15))   # sul, à direita
	caixa_colisao(Vector3(0.97, 0.91, 0.3), Vector3(dx - 0.015, 2.545, 3.15))  # sobre a porta
	# móveis
	var f: Vector3 = MODELOS["fornalha"][0]
	caixa_colisao(Vector3(1.26, 1.8, 1.3), f + Vector3(0, 0.9, 0.08))
	if not sem_bigorna:
		var b: Vector3 = MODELOS["bigorna"][0]
		caixa_colisao(Vector3(0.75, 0.6, 0.53), b + Vector3(0.125, 0.3, 0.0), 25.0)
	var sb := StaticBody3D.new()
	var cs := CollisionShape3D.new()
	var cil := CylinderShape3D.new()
	cil.radius = 0.33
	cil.height = 0.9
	cs.shape = cil
	sb.add_child(cs)
	add_child(sb)
	sb.position = MODELOS["barril"][0] + Vector3(0, 0.45, 0)


func _exterior() -> void:
	# chão lá fora (kit) e paredes invisíveis em volta da carroça
	var dx := _porta_dx
	for xi in [-2.0, 0.0]:
		_peca("piso_2x2", Vector3(xi + dx, 0, 3.3), 0)
		_peca("piso_2x2", Vector3(xi + dx, 0, 5.3), 0)
	caixa_colisao(Vector3(0.2, 3.0, 4.2), Vector3(-2.1 + dx, 1.5, 5.3))
	caixa_colisao(Vector3(0.2, 3.0, 4.2), Vector3(2.1 + dx, 1.5, 5.3))
	caixa_colisao(Vector3(4.4, 3.0, 0.2), Vector3(dx, 1.5, 7.3))


## Carroça no lugar do tamanho (fora da porta no P/M, no quintal no G). PLACEHOLDER: carroca (arte por nome).
## r38 (CR-11, D080/D081): a trava de uma porta fechada neste tamanho. Sólida (colisão de 2,4 m na frente do
## vão), lida de longe, sem verbo. "carrinho": a carroça está estacionada na porta (cen.carroca) e a parede fica
## atrás dela, do lado travado, para quem subir na carroça não passar. A arte entra por nome em
## modelos/travas/<tipo>.glb (pivô no centro do vão, no chão; frente +Z para o lado aberto); sem ela, um greybox.
func _trava(tv: Dictionary) -> void:
	var pos: Vector2 = tv["pos"]
	var nrm: Vector2 = (tv["normal"] as Vector2).normalized()
	var tipo := str(tv["tipo"])
	var larg := float(tv.get("largura", 1.2))
	var y0 := float(tv.get("y", 0.0))
	# o lado aberto: o da sala que não está travada
	var sa: Dictionary = cen["salas"].get(str(tv["a"]), {})
	var lado := 1.0
	var ca: Vector2 = (sa["rect"] as Rect2).get_center() if not sa.is_empty() else pos
	if bool(sa.get("travada", false)):
		lado = -1.0
	var aberto := (ca - pos).normalized() * lado
	if tv.get("aberto", Vector2.INF) != Vector2.INF:
		aberto = ((tv["aberto"] as Vector2) - pos).normalized()
	if aberto.dot(nrm) < 0.0:
		nrm = -nrm
	# nrm agora aponta para o lado aberto
	var ang := atan2(nrm.x, nrm.y)   # giro Y que leva +Z para o lado aberto
	var base := Vector3(pos.x, y0, pos.y)
	var raiz := Node3D.new()
	raiz.name = "trava_" + tipo
	add_child(raiz)
	raiz.position = base
	raiz.rotation.y = ang
	var cam := DIR_MODELOS + "travas/" + tipo + ".glb"
	var arte := bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(cam)
	# r38 (arte do passeio): as peças de isolamento que já chegaram, por tipo: [glb, posição local, giro Y local]
	var pecas_t: Dictionary = {
		"tabuas": [["isolamento/tabuas_porta_1m", Vector3(0, 0, 0.0), 0.0], ["isolamento/cavalete_forja", Vector3(0, 0, 0.6), 0.0]],
		"fita": [["mansao/isolamento_reforma", Vector3(0, 0, 0.3), 0.0]],
		# r38b (auditoria r38): à altura da cintura, num vão largo, quem joga tenta pular: duas camadas até ~1,8 m
		"sacos": [["moinho/props/barreira_sacos", Vector3(0, 0, 0.2), 0.0], ["moinho/props/barreira_sacos", Vector3(0.05, 0.86, 0.22), 7.0]],
		# r38b (arte, adendo 2): grade com selo (1,3 × 2,0 m, selo em +Z para quem joga) e cordão com boia (1,6 × 1,05 m)
		"grade": [["torre/barreira_grade_selo", Vector3(0, 0, 0), 0.0]],
		"cordao": [["porto/barreira_cordao", Vector3(0, 0, 0.1), 0.0]],
	}
	if tipo == "carrinho":
		var atras := raiz.global_transform * Vector3(0, 1.2, -2.0)
		caixa_colisao(Vector3(maxf(larg + 1.0, 2.4), 2.4, 0.2), atras, rad_to_deg(ang))
		return
	caixa_colisao(Vector3(larg + 0.1, 2.4, 0.2), raiz.global_transform * Vector3(0, 1.2, -0.05), rad_to_deg(ang))
	if arte:
		raiz.add_child(_glb(cam))
		return
	if bool(Feel.FEEL.get("arte_noct", false)) and pecas_t.has(tipo):
		var achou := false
		for pt: Array in pecas_t[tipo]:
			var cp := DIR_MODELOS + str(pt[0]) + ".glb"
			if ResourceLoader.exists(cp):
				var pn := _glb(cp)
				raiz.add_child(pn)
				pn.position = pt[1]
				pn.rotation_degrees.y = float(pt[2])
				var giro_a := float(tv.get("arte_giro", 0.0))
				if giro_a != 0.0:
					# r38b (auditoria r38): a peça vai para o outro lado do vão e vira de frente para ele
					# (o cavalete do pé da escada da Mansão olhava para a lareira e parecia interditar o fogo)
					pn.position = pn.position.rotated(Vector3.UP, deg_to_rad(giro_a))
					pn.rotation_degrees.y += giro_a
				achou = true
		if achou:
			if tipo == "grade":
				# r38b (auditoria r38): no escuro do terraço a grade mal se via: uma luz fria baixa na frente dela
				var lga := OmniLight3D.new()
				lga.light_color = Color(0.7, 0.78, 1.0)
				lga.light_energy = 0.6
				lga.omni_range = 2.6
				raiz.add_child(lga)
				lga.position = Vector3(0, 1.9, 0.6)
			return
	var cor_madeira := Color(0.42, 0.29, 0.18)
	match tipo:
		"tabuas":   # Forja: tábuas pregadas atravessando o vão e um cavalete na frente
			for k in 3:
				var tb := _caixa_no(raiz, Vector3(larg + 0.2, 0.16, 0.04), Vector3(0, 0.5 + 0.6 * k, 0.05), cor_madeira.darkened(0.1 * k))
				tb.rotation_degrees.z = [11.0, -8.0, 6.0][k]
			_cavalete(raiz, Vector3(0, 0, 0.55), cor_madeira)
		"sacos":    # Moinho: sacos de grão empilhados no vão (3-2-1)
			var cs := Color(0.78, 0.7, 0.52)
			for fila in 3:
				var n := 3 - fila
				for k in n:
					var x := (float(k) - (n - 1) * 0.5) * 0.42
					var sc := _caixa_no(raiz, Vector3(0.46, 0.32, 0.36), Vector3(x, 0.17 + 0.3 * fila, 0.12), cs.darkened(0.06 * ((k + fila) % 2)))
					sc.rotation_degrees.y = [6.0, -9.0, 3.0][(k + fila) % 3]
		"grade":    # Torre: grade de ferro com selo violeta
			var fe := Color(0.18, 0.19, 0.24)
			var nb := int(larg / 0.15)
			for k in nb + 1:
				_caixa_no(raiz, Vector3(0.03, 2.2, 0.03), Vector3(-larg * 0.5 + k * larg / nb, 1.1, 0.0), fe)
			for yb: float in [0.15, 1.1, 2.05]:
				_caixa_no(raiz, Vector3(larg, 0.05, 0.04), Vector3(0, yb, 0.0), fe)
			# r38b (auditoria r38): no escuro do terraço a grade mal se via e o selo violeta lia como um quadradinho
			# magenta: selo de lacre vermelho-escuro e uma luz fria baixa na grade
			var selo := _caixa_no(raiz, Vector3(0.22, 0.22, 0.05), Vector3(0, 1.1, 0.04), Color(0.45, 0.1, 0.08))
			for mi_g: Node in raiz.find_children("*", "MeshInstance3D", true, false):
				var mg := (mi_g as MeshInstance3D).material_override as StandardMaterial3D
				if mg:
					mg.emission_enabled = true
					mg.emission = Color(0.45, 0.5, 0.65)
					mg.emission_energy_multiplier = 0.25
			var lg := OmniLight3D.new()
			lg.light_color = Color(0.7, 0.78, 1.0)
			lg.light_energy = 0.6
			lg.omni_range = 2.6
			lg.shadow_enabled = false
			raiz.add_child(lg)
			lg.position = Vector3(0, 1.9, 0.6)
			var ms := selo.material_override as StandardMaterial3D
			ms.emission_enabled = true
			ms.emission = Color(0.6, 0.12, 0.06)
			ms.emission_energy_multiplier = 0.3
		"cordao":   # Porto: dois postes, cordão com boia e a placa
			for sx: float in [-larg * 0.5, larg * 0.5]:
				_caixa_no(raiz, Vector3(0.1, 1.0, 0.1), Vector3(sx, 0.5, 0.2), Color(0.3, 0.25, 0.2))
			_caixa_no(raiz, Vector3(larg, 0.04, 0.04), Vector3(0, 0.9, 0.2), Color(0.85, 0.78, 0.6))
			_caixa_no(raiz, Vector3(larg, 0.04, 0.04), Vector3(0, 0.55, 0.2), Color(0.85, 0.78, 0.6))
			_caixa_no(raiz, Vector3(0.28, 0.28, 0.12), Vector3(0, 0.72, 0.22), Color(0.9, 0.2, 0.15))
			_caixa_no(raiz, Vector3(0.6, 0.35, 0.03), Vector3(0, 1.25, 0.2), Color(0.9, 0.85, 0.7))
		"fita":     # Mansão: fita em X e cavalete "em reforma"
			var fi := Color(0.95, 0.8, 0.15)
			for sgn: float in [1.0, -1.0]:
				var f := _caixa_no(raiz, Vector3(sqrt(larg * larg + 1.8 * 1.8), 0.08, 0.01), Vector3(0, 1.1, 0.04), fi)
				f.rotation.z = sgn * atan2(1.8, larg)
			_cavalete(raiz, Vector3(0, 0, 0.6), Color(0.85, 0.85, 0.82))
		_:
			_caixa_no(raiz, Vector3(larg, 2.2, 0.08), Vector3(0, 1.1, 0), cor_madeira)


func _caixa_no(pai: Node3D, tam: Vector3, pos: Vector3, cor: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = tam
	mi.mesh = bm
	var m := StandardMaterial3D.new()
	m.albedo_color = cor
	m.roughness = 1.0
	mi.material_override = m
	pai.add_child(mi)
	mi.position = pos
	return mi


func _cavalete(pai: Node3D, pos: Vector3, cor: Color) -> void:
	_caixa_no(pai, Vector3(1.1, 0.08, 0.1), pos + Vector3(0, 0.9, 0), cor)
	for sx: float in [-0.45, 0.45]:
		for sz: float in [-0.18, 0.18]:
			var p := _caixa_no(pai, Vector3(0.06, 0.95, 0.06), pos + Vector3(sx, 0.45, sz), cor.darkened(0.15))
			p.rotation_degrees.x = 10.0 if sz > 0.0 else -10.0


func _carroca() -> void:
	var arte := _arte("carroca")
	if arte != null:
		# r9: carroça da Noct; gira 180° para o brasão olhar a porta. Colisão: base maciça, leito e as 4 tábuas.
		add_child(arte)
		arte.position = carroca
		arte.rotation_degrees.y = 180.0
		caixa_colisao_carroca(Vector3(1.56, 0.44, 1.0), carroca + Vector3(0, 0.22, 0))
		for sz: float in [-0.48, 0.48]:
			caixa_colisao_carroca(Vector3(1.56, 0.5, 0.06), carroca + Vector3(0, 0.69, sz))
		for sx: float in [-0.76, 0.76]:
			caixa_colisao_carroca(Vector3(0.06, 0.5, 1.0), carroca + Vector3(sx, 0.69, 0))
		var lz := OmniLight3D.new()
		lz.light_color = Color(0.6, 0.7, 1.0)
		lz.light_energy = 0.8
		lz.omni_range = 3.0
		lz.position = carroca + Vector3(0, 2.0, 0)
		add_child(lz)
		return
	var corpo := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3(1.6, 0.5, 1.0)
	corpo.mesh = bm
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(0.45, 0.28, 0.15)
	corpo.material_override = m
	add_child(corpo)
	corpo.position = carroca + Vector3(0, 0.6, 0)
	for sx in [-0.85, 0.85]:
		var roda := MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.top_radius = 0.35
		cm.bottom_radius = 0.35
		cm.height = 0.08
		roda.mesh = cm
		roda.material_override = m
		add_child(roda)
		roda.position = carroca + Vector3(sx, 0.35, 0)
		roda.rotation_degrees.z = 90
	caixa_colisao_carroca(Vector3(1.6, 0.85, 1.0), carroca + Vector3(0, 0.42, 0))
	var luz := OmniLight3D.new()
	luz.light_color = Color(0.6, 0.7, 1.0)
	luz.light_energy = 0.8
	luz.omni_range = 3.0
	luz.position = carroca + Vector3(0, 2.0, 0)
	add_child(luz)


# ---------- r8: depósito 4x4 m (M/G), a leste da oficina, pelo vão da parede leste ----------
const DEP := Rect2(3.3, -1.0, 4.0, 4.0)


func _deposito(sid := "deposito") -> void:
	var x0 := DEP.position.x
	var z0 := DEP.position.y
	for xi: float in [x0, x0 + 2.0]:
		for zi: float in [z0, z0 + 2.0]:
			_peca("piso_2x2", Vector3(xi, 0, zi), 0)
			_peca("teto_2x2", Vector3(xi, 3.0, zi), 0)
	# soleira do vão (a parede da oficina tem 30 cm)
	var sol := _peca("piso_2x2", Vector3(3.0, 0, 1.5), 0)
	sol.scale = Vector3(0.15, 1, 0.5)
	var nomes := ["parede_2x3_b", "parede_2x3_c", "parede_2x3"]
	for k in 2:
		_kit_parede(_peca(nomes[k % 3], Vector3(x0 + k * 2.0, 0, z0 - 0.3), 0))            # norte
		var jp: Dictionary = (cen["salas"][sid] as Dictionary).get("janela_parede", {})
		var nome_l: String = "parede_janela_2x3" if (k == 1 and str(jp.get("lado", "")) == "leste") else nomes[(k + 1) % 3]
		var pl := _peca(nome_l, Vector3(x0 + 4.3, 0, z0 + k * 2.0), -90)     # leste (r15: com janela para a rua)
		_rodape(pl)
		_casca(pl, false, nome_l == "parede_janela_2x3")   # r36: a casca não tapa a janela
		_kit_parede(_peca(nomes[(k + 2) % 3], Vector3(x0 + 2.0 + k * 2.0, 0, z0 + 4.3), 180)) # sul
	# r35 (B4, Moinho M): o celeiro ganha a meia-água do depósito da Forja (a mesma planta de 4 x 4 m encostada).
	# r36: a meia-água própria do celeiro (moinho/r2/telhado_celeiro), com os 2 oitões; a da Forja só sem ela
	var tc_arq := DIR_MODELOS + "moinho/r2/telhado_celeiro.glb"
	if not ResourceLoader.exists(tc_arq):
		tc_arq = DIR_MODELOS + "oficina_fora/telhado_deposito.glb"
	if sid == "celeiro" and bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(tc_arq):
		var tc := _glb(tc_arq)
		add_child(tc)
		tc.position = Vector3(x0, 3.0, z0 + 2.0)
	for c: Vector3 in [Vector3(x0 + 4.0 - 0.3125, 0, z0 - 0.0375), Vector3(x0 + 4.0 - 0.3125, 0, z0 + 4.0 - 0.3125),
			Vector3(x0 - 0.0375, 0, z0 - 0.0375), Vector3(x0 - 0.0375, 0, z0 + 4.0 - 0.3125)]:
		_peca("canto", c, 0)
	_peca("teto_viga", Vector3(x0, 2.7, z0 + 2.0), 0)
	# colisões
	caixa_colisao(Vector3(4.6, 0.2, 4.6), Vector3(x0 + 2.0, -0.1, z0 + 2.0))
	caixa_colisao(Vector3(4.6, 0.2, 4.6), Vector3(x0 + 2.0, 3.1, z0 + 2.0))
	caixa_colisao(Vector3(4.6, 3.0, 0.3), Vector3(x0 + 2.0, 1.5, z0 - 0.15))
	caixa_colisao(Vector3(0.3, 3.0, 4.6), Vector3(x0 + 4.15, 1.5, z0 + 2.0))
	caixa_colisao(Vector3(4.6, 3.0, 0.3), Vector3(x0 + 2.0, 1.5, z0 + 4.15))
	# r11 (lote 3 da Noct): com a arte, a mobília do depósito vem da lista "props" do cenário
	if sid != "deposito":
		if not _props_sala(sid):   # r17: com a arte do lote 6, os props; sem ela, as caixas do greybox
			_greybox_sala(sid)
		return
	if _props_sala("deposito"):
		return
	# prateleiras altas na parede sul, caixotes e sacos (greybox). PLACEHOLDER: prateleira_alta, caixote, saco
	var madeira := Color(0.34, 0.21, 0.12)
	var pz := z0 + 3.72
	_caixa_visivel(Vector3(2.2, 2.3, 0.04), Vector3(6.0, 1.15, pz + 0.2), madeira.darkened(0.35), false)
	for y: float in [0.1, 0.8, 1.5, 2.2]:
		_caixa_visivel(Vector3(2.2, 0.04, 0.45), Vector3(6.0, y, pz), madeira, false)
	for x: float in [4.9, 7.1]:
		_caixa_visivel(Vector3(0.05, 2.3, 0.45), Vector3(x, 1.15, pz), madeira.darkened(0.15), false)
	caixa_colisao(Vector3(2.25, 2.3, 0.5), Vector3(6.0, 1.15, pz))
	var rng := RandomNumberGenerator.new()
	rng.seed = 33
	for y: float in [0.12, 0.82, 1.52]:
		var x := 5.05
		while x < 6.9:
			var w := rng.randf_range(0.22, 0.42)
			var h := rng.randf_range(0.2, 0.5)
			_caixa_visivel(Vector3(w, h, 0.32), Vector3(x + w * 0.5, y + h * 0.5 + 0.02, pz), Color(0.42, 0.33, 0.24).lerp(Color(0.3, 0.32, 0.4), rng.randf()), false)
			x += w + rng.randf_range(0.05, 0.2)
	var caixote := Color(0.5, 0.34, 0.18)
	_caixa_visivel(Vector3(0.62, 0.62, 0.62), Vector3(3.85, 0.31, -0.45), caixote)
	_caixa_visivel(Vector3(0.46, 0.46, 0.46), Vector3(3.88, 0.85, -0.47), caixote.darkened(0.15))
	for k in 2:
		var saco := MeshInstance3D.new()
		var cm := CapsuleMesh.new()
		cm.radius = 0.2
		cm.height = 0.62
		saco.mesh = cm
		var ms := StandardMaterial3D.new()
		ms.albedo_color = Color(0.62, 0.55, 0.42)
		ms.roughness = 1.0
		saco.material_override = ms
		saco.position = Vector3(3.7 + k * 0.12, 0.3, 0.2 + k * 0.38)
		saco.rotation_degrees = Vector3(0, 30 * k, 8)
		add_child(saco)
	caixa_colisao(Vector3(0.45, 0.6, 0.8), Vector3(3.76, 0.3, 0.39))
	# luz: um lampião fraco e quente pendurado no meio
	var lamp := OmniLight3D.new()
	lamp.light_color = Color(1.0, 0.7, 0.4)
	lamp.light_energy = 1.4
	lamp.omni_range = 4.5
	lamp.shadow_enabled = true
	lamp.position = Vector3(x0 + 2.0, 2.45, z0 + 1.6)
	add_child(lamp)
	var lm := MeshInstance3D.new()
	var lb := BoxMesh.new()
	lb.size = Vector3(0.14, 0.2, 0.14)
	lm.mesh = lb
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(1.0, 0.75, 0.4)
	mat.emission_enabled = true
	mat.emission = Color(1.0, 0.65, 0.3)
	mat.emission_energy_multiplier = 2.0
	lm.material_override = mat
	lm.position = lamp.position + Vector3(0, 0.12, 0)
	add_child(lm)


# ---------- r8: quintal 8x6 m (G) de terra, cerca baixa, carroça, lenha e uma tocha quente ----------
const QUI := Rect2(-4.0, 3.3, 8.0, 6.0)


# ---------- r16 (D037): o Moinho em greybox ----------
## Caixas de greybox descritas no cenário ("greybox": [{caixa, centro, cor}]), com colisão. E uma luz fraca.
func _greybox_sala(sid: String) -> void:
	var sl: Dictionary = cen["salas"][sid]
	for g: Dictionary in sl.get("greybox", []):
		var cor: Array = g.get("cor", [0.6, 0.5, 0.4])
		_caixa_visivel(Cenario.v3(g["caixa"]), Cenario.v3(g["centro"]), Color(float(cor[0]), float(cor[1]), float(cor[2])))
	var r: Array = sl["ret"]
	var lamp := OmniLight3D.new()
	lamp.light_color = Color(1.0, 0.78, 0.5)
	lamp.light_energy = 1.3
	lamp.omni_range = 4.8
	lamp.position = Vector3((float(r[0]) + float(r[2])) * 0.5, 2.5, (float(r[1]) + float(r[3])) * 0.5)
	add_child(lamp)


## Moenda: a mó no centro (obstáculo grande), o eixo que sobe ao teto e a engrenagem na parede oeste.
## PLACEHOLDER: mo, eixo, engrenagem (a arte vem em moinho/kit e moinho/props).
## r16: a mó fica a oeste do eixo porta → forno (de pé a 2,4 m do forno, o arremesso passa livre).
## r17: a engrenagem grande fica na parede sul, no eixo da roda d'água (x −1,0; y 1,9); o eixo atravessa a parede.
const MO := Vector3(-1.2, 0.0, 0.6)
const EIXO_RODA := Vector3(-1.0, 1.9, 3.3)


func _moenda() -> void:
	var dp := DIR_MODELOS + "moinho/props/"
	var arte := bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(dp + "moenda.glb")
	var sb := StaticBody3D.new()
	var cs := CollisionShape3D.new()
	var cil := CylinderShape3D.new()
	cil.radius = 0.88
	cil.height = 1.8
	cs.shape = cil
	sb.add_child(cs)
	add_child(sb)
	sb.position = MO + Vector3(0, 0.9, 0)
	# engrenagem grande (cubo no eixo da roda) e o eixo que atravessa a parede sul
	var zg := 2.62
	caixa_colisao(Vector3(2.5, 2.5, 0.4), Vector3(EIXO_RODA.x, EIXO_RODA.y, zg))
	if arte:
		var mo := _glb(dp + "moenda.glb")
		add_child(mo)
		mo.position = MO
		var eg := _glb(dp + "engrenagem_grande.glb")
		add_child(eg)
		eg.position = Vector3(EIXO_RODA.x, EIXO_RODA.y, zg)
		eg.set_meta("gira", true)
		_engrenagem = eg
		var ex := _glb(dp + "eixo_horizontal.glb")
		add_child(ex)
		ex.position = EIXO_RODA + Vector3(0, 0, 0.4)
		ex.scale.z = (EIXO_RODA.z + 0.4 - zg) / 4.0   # do cubo da roda até o cubo da engrenagem
		_props_sala("moenda")
		for fb: Array in cen["salas"]["moenda"].get("farinha_borda", []):
			var f := _peca("farinha_borda", Vector3(float(fb[0]), 0.004, float(fb[1])), float(fb[2]))
			_sem_sombra(f)
		return
	var pedra := Color(0.55, 0.53, 0.5)
	for k in 2:
		var mo := MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.top_radius = 0.85 - k * 0.08
		cm.bottom_radius = 0.88 - k * 0.08
		cm.height = 0.5 if k == 0 else 0.3
		mo.mesh = cm
		var mt := StandardMaterial3D.new()
		mt.albedo_color = pedra.lightened(0.15 * k)
		mo.material_override = mt
		mo.position = MO + Vector3(0, 0.25 if k == 0 else 0.65, 0)
		add_child(mo)
	var madeira := Color(0.42, 0.28, 0.16)
	_caixa_visivel(Vector3(0.18, 2.2, 0.18), MO + Vector3(0, 1.9, 0), madeira, false)
	var eng := MeshInstance3D.new()
	var rm := CylinderMesh.new()
	rm.top_radius = 1.25
	rm.bottom_radius = 1.25
	rm.height = 0.2
	eng.mesh = rm
	var mr := StandardMaterial3D.new()
	mr.albedo_color = madeira.lightened(0.1)
	eng.material_override = mr
	eng.rotation_degrees.x = 90
	eng.position = Vector3(EIXO_RODA.x, EIXO_RODA.y, zg)
	add_child(eng)


var _engrenagem: Node3D


## Exterior do moinho (G), r17 (lote 6): o riacho corre rente à parede sul da moenda (canal de 2 m); a porta
## abre direto na ponte; a roda d'água gira na mesma parede, a oeste; o terreiro cercado fica do outro lado.
## Sem a arte, o mesmo traçado em greybox (PLACEHOLDER: água, ponte, roda).
func _exterior_moinho() -> void:
	var sl: Dictionary = cen["salas"]["terreiro"]
	var ri: Dictionary = sl.get("riacho", {})
	var zr := float(ri.get("z", 4.3))
	var xr: Array = ri.get("x", [-16, 16])
	var rect: Rect2 = sl["rect"]
	var arte := bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_MODELOS + "moinho/exterior/margem_riacho_4m.glb")
	# chão andável: terreiro e ponte (o jogador anda em y = 0)
	caixa_colisao(Vector3(rect.size.x + 1.0, 0.2, rect.size.y + 1.0), Vector3(rect.get_center().x, -0.1, rect.get_center().y))
	var px := float(ri.get("ponte_x", 0.0))
	caixa_colisao(Vector3(1.3, 0.2, 3.2), Vector3(px, -0.1, zr + 0.3))
	# o canal é obstáculo dos dois lados da ponte (vão livre px ± 0,6)
	var xl := float(xr[0])
	var xd := float(xr[1])
	caixa_colisao(Vector3(px - 0.6 - xl, 1.2, 2.6), Vector3((xl + px - 0.6) * 0.5, 0.6, zr + 0.3))
	caixa_colisao(Vector3(xd - px - 0.6, 1.2, 2.6), Vector3((xd + px + 0.6) * 0.5, 0.6, zr + 0.3))
	# cerca: colisão de 1,2 m nos três lados livres do terreiro
	var x0 := rect.position.x
	var x1 := rect.end.x
	var z0 := rect.position.y
	var z1 := rect.end.y
	var madeira := Color(0.45, 0.3, 0.17)
	for lado: Array in [[Vector2(x0, z0), Vector2(x0, z1)], [Vector2(x0, z1), Vector2(x1, z1)], [Vector2(x1, z1), Vector2(x1, z0)]]:
		var a: Vector2 = lado[0]
		var b: Vector2 = lado[1]
		var m := (a + b) * 0.5
		var comp := a.distance_to(b)
		var ao_x := absf(b.x - a.x) > absf(b.y - a.y)
		caixa_colisao(Vector3(comp + 0.2, 1.2, 0.2) if ao_x else Vector3(0.2, 1.2, comp + 0.2), Vector3(m.x, 0.6, m.y))
		if not arte:
			for y: float in [0.45, 0.85]:
				_caixa_visivel(Vector3(comp, 0.08, 0.04) if ao_x else Vector3(0.04, 0.08, comp), Vector3(m.x, y, m.y), madeira, false)
	# água: plano de 2 m x comprimento a y = −0,25, 3 quadros na textura (UV 1/3 x comp/3 m), troca a cada 0,2 s
	var comp_r := xd - xl
	var agua := MeshInstance3D.new()
	var pa := PlaneMesh.new()
	pa.size = Vector2(2.0, comp_r)   # U atravessa o canal, V corre ao longo dele
	agua.mesh = pa
	var ma := StandardMaterial3D.new()
	var tex_agua := DIR_MODELOS + "moinho/exterior/agua_quadros.png"
	if arte and ResourceLoader.exists(tex_agua):
		ma.albedo_texture = load(tex_agua)
		ma.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
		ma.texture_repeat = true
		ma.uv1_scale = Vector3(1.0 / 3.0, comp_r / 3.0, 1.0)
		ma.roughness = 0.35
		_agua_mats.append(ma)
	else:
		ma.albedo_color = Color(0.25, 0.42, 0.62)
	agua.material_override = ma
	agua.rotation_degrees.y = 90.0
	agua.position = Vector3((xl + xd) * 0.5, -0.25 if arte else 0.012, zr)
	agua.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(agua)
	# roda d'água: origem no eixo, na face externa da parede, a 1,9 m do chão; gira em Z
	var rp: Array = ri.get("roda", [-1.0, 1.9, 3.3])
	_roda_vel = float(ri.get("roda_vel", 0.35))
	var roda_pos := Vector3(float(rp[0]), float(rp[1]), float(rp[2]))
	if arte:
		var x := xl
		while x < xd - 0.01:
			var mg := _glb(DIR_MODELOS + "moinho/exterior/margem_riacho_4m.glb")
			add_child(mg)
			mg.position = Vector3(x, -0.08, zr)   # 8 cm abaixo: o plano das margens some sob o chão da moenda e do terreiro
			x += 4.0
		var pt := _glb(DIR_MODELOS + "moinho/exterior/ponte.glb")
		add_child(pt)
		pt.position = Vector3(px, 0, zr + 0.3)
		pt.rotation_degrees.y = 90.0
		_roda = _glb(DIR_MODELOS + "moinho/exterior/roda_agua.glb")
		add_child(_roda)
		_roda.position = roda_pos
		_chao_tiles(sl["chao"])
		var cm: Dictionary = sl.get("caminho", {})
		if not cm.is_empty() and ResourceLoader.exists(DIR_MODELOS + str(cm["glb"]) + ".glb"):
			var zc := float(cm["z"][0])
			while zc < float(cm["z"][1]) - 0.01:
				var c := _glb(DIR_MODELOS + str(cm["glb"]) + ".glb")
				add_child(c)
				c.position = Vector3(float(cm["x"]), 0.004, zc)
				_sem_sombra(c)
				zc += 2.0
		_props_sala("terreiro")
		_mato(sl.get("mato", {}), "terreiro")
	else:
		var chao := MeshInstance3D.new()
		var pc := PlaneMesh.new()
		pc.size = rect.size
		chao.mesh = pc
		var mc := StandardMaterial3D.new()
		mc.albedo_color = Color(0.36, 0.3, 0.22)
		chao.material_override = mc
		chao.position = Vector3(rect.get_center().x, 0.0, rect.get_center().y)
		add_child(chao)
		_caixa_visivel(Vector3(1.2, 0.08, 2.8), Vector3(px, 0.04, zr + 0.3), madeira, false)   # ponte
		_roda = Node3D.new()
		_roda.position = roda_pos
		add_child(_roda)
		var rm := MeshInstance3D.new()
		var cy := CylinderMesh.new()
		cy.top_radius = 2.0
		cy.bottom_radius = 2.0
		cy.height = 0.3
		rm.mesh = cy
		var mr := StandardMaterial3D.new()
		mr.albedo_color = madeira
		rm.material_override = mr
		rm.rotation_degrees.x = 90
		rm.position = Vector3(0, 0, 0.75)
		_roda.add_child(rm)
	# luz da manhã
	var sol := DirectionalLight3D.new()
	sol.light_color = Color(1.0, 0.93, 0.82) if str(cen.get("luz", "")) == "manha" else Color(0.66, 0.72, 0.92)
	sol.light_energy = 0.9 if str(cen.get("luz", "")) == "manha" else 0.35
	sol.shadow_enabled = true
	sol.rotation_degrees = Vector3(-42, 150, 0)
	add_child(sol)



# ---------- r18 (D038): o Moinho r2, a Casa da Roda ----------
const MADEIRA := Color(0.45, 0.3, 0.17)
const PEDRA := Color(0.5, 0.49, 0.46)


## Salão comprido (x −3..3, z −9..3) cortado pelo canal; mezanino das mós com escada; estufa no fundo.
## A arte nova (moinho/r2) ainda não chegou: kit do moinho nas paredes e no piso, o resto em caixas (PLACEHOLDER).
func _casa_da_roda() -> void:
	var sl: Dictionary = cen["salas"]["moenda"]
	var r: Rect2 = sl["rect"]
	var z0 := r.position.y
	var z1 := r.end.y
	var tem_fundo := (cen["salas"] as Dictionary).has("terreiro")   # G: porta dos fundos para o terreiro
	# piso das duas margens
	for xi: float in [-3.0, 1.0]:
		var z := z0
		while z < z1 - 0.01:
			_peca("piso_2x2_b" if int(z) % 4 == 0 else "piso_2x2", Vector3(xi, 0, z), 0)
			z += 2.0
	# paredes altas do lote moinho/r2 (4,2 m: o mezanino fica a 1,8 m); sem a arte, o kit em duas fiadas
	var alta := _r2_existe("parede_alta")
	for x0: float in [-3.0, -1.0, 1.0]:   # norte
		if x0 == -1.0:
			continue   # arco do canal: a água sai para a roda
		var porta_n := x0 == 1.0 and tem_fundo
		_parede_alta("parede_alta_porta" if porta_n else "parede_alta", Vector3(x0, 0, z0 - 0.3), 0, alta, porta_n)
	for x0: float in [3.0, 1.0, -1.0]:    # sul
		if x0 == 1.0:
			continue   # arco do canal: a água entra
		var porta_s := x0 == 1.0 + _porta_dx
		var pp := _parede_alta("parede_alta_porta" if porta_s else "parede_alta", Vector3(x0, 0, z1 + 0.3), 180, alta, porta_s)
		if porta_s:
			var folha := _peca("porta", Vector3(0.525, 0, 0.0875), 0, pp)
			folha.rotation_degrees.y = 100.0   # aberta para fora
	var zw := z0 + 2.0
	while zw <= z1 + 0.01:                 # oeste (painel z−2..z); duas janelas de veneziana
		var jan := int(zw) == -3 or int(zw) == 3
		if jan:
			_peca("parede_janela_2x3", Vector3(-3.3, 0, zw), 90)
			if _r2_existe("sobre_janela"):
				_r2("sobre_janela", Vector3(-3.15, 3.0, zw - 1.0), 90)   # r34 (arte placeholder): o pano sobre a veneziana
			else:
				_caixa_visivel(Vector3(0.3, 1.2, 2.0), Vector3(-3.15, 3.6, zw - 1.0), Color(0.42, 0.3, 0.2), false)
		else:
			_parede_alta("parede_alta", Vector3(-3.3, 0, zw), 90, alta, false)
		zw += 2.0
	zw = z0
	while zw < z1 - 0.01:                  # leste (painel z..z+2)
		var vao := absf(zw - 1.0) < 0.01 and _tem_deposito
		# r28 (lote 2): a parede caiada no trecho do leste onde bate o sol (3 módulos seguidos)
		var cal := not vao and zw in [-7.0, -5.0, -3.0] and _r2_existe("parede_alta_cal")
		_parede_alta("parede_alta_porta" if vao else ("parede_alta_cal" if cal else "parede_alta"), Vector3(3.3, 0, zw), -90, alta, vao)
		zw += 2.0
	if alta:
		for cx: float in [-3.0, 3.0]:
			for cz: float in [z0, z1]:
				var c := _glb(DIR_MODELOS + "moinho/r2/coluna_alta.glb")   # (r38: esteios por fora logo abaixo)
				add_child(c)
				c.position = Vector3(cx - 0.0375 if cx < 0.0 else cx - 0.3125, 0, cz - 0.0375 if cz < 0.0 else cz - 0.3125)
	var teto_y := 4.2 if alta else 6.0
	for xi: float in [-3.0, -1.0, 1.0]:
		var zt := z0
		while zt < z1 - 0.01:
			_peca("teto_2x2", Vector3(xi, teto_y, zt), 0)
			zt += 2.0
	# lintéis dos arcos do canal. r33 (O1/O3): eram placas de pedra lisas (cinza-azuladas por fora e por dentro); com
	# a arte, o módulo de parede alta encurtado em cima do arco, uma face para dentro e outra para fora
	if alta and _r2_existe("arco_canal"):
		# r34 (O1, arte placeholder): o arco de tábua sobre o canal (frente e fundos), no lugar dos lintéis
		_r2("arco_canal", Vector3(0, 0, z0 - 0.15), 0)
		_r2("arco_canal", Vector3(0, 0, z1 + 0.15), 0)
	elif alta:
		var esc := (teto_y - 1.0) / 4.2
		for li: Array in [[Vector3(-1.0, 1.0, z0 - 0.3), 0.0], [Vector3(1.0, 1.0, z0 - 0.3), 180.0],
				[Vector3(1.0, 1.0, z1 + 0.3), 180.0], [Vector3(-1.0, 1.0, z1 + 0.3), 0.0]]:
			var ln := _r2("parede_alta", li[0], float(li[1]))
			ln.scale.y = esc
	else:
		_caixa_visivel(Vector3(2.0, teto_y - 1.0, 0.3), Vector3(0, 1.0 + (teto_y - 1.0) * 0.5, z0 - 0.15), PEDRA.darkened(0.2), false)
		_caixa_visivel(Vector3(2.0, teto_y - 1.0, 0.3), Vector3(0, 1.0 + (teto_y - 1.0) * 0.5, z1 + 0.15), PEDRA.darkened(0.2), false)
	# r34 (O1/O5, arte placeholder): a casa ganha telhado de telha (6 módulos de 2,1 m) e as 2 empenas
	if alta and _r2_existe("telhado_2m"):
		for kt in 6:
			_r2("telhado_2m", Vector3(0, teto_y, z0 - 0.3 + 2.1 * kt), 0)
		if _r2_existe("empena_moinho"):
			_r2("empena_moinho", Vector3(0, teto_y, z0 - 0.15), 0)
			_r2("empena_moinho", Vector3(0, teto_y, z1 + 0.15), 0)
	# colisões: chão das margens, paredes, teto
	caixa_colisao(Vector3(2.3, 0.2, r.size.y + 0.6), Vector3(-2.15, -0.1, r.get_center().y))
	caixa_colisao(Vector3(2.3, 0.2, r.size.y + 0.6), Vector3(2.15, -0.1, r.get_center().y))
	caixa_colisao(Vector3(6.6, 0.2, r.size.y + 0.6), Vector3(0, teto_y + 0.1, r.get_center().y))
	caixa_colisao(Vector3(0.3, 6.0, r.size.y + 0.6), Vector3(-3.15, 3.0, r.get_center().y))
	if _tem_deposito:
		caixa_colisao(Vector3(0.3, 6.0, 1.525 - z0 + 0.3), Vector3(3.15, 3.0, (z0 - 0.3 + 1.525) * 0.5))
		caixa_colisao(Vector3(0.3, 6.0, 0.8), Vector3(3.15, 3.0, 2.9))
		caixa_colisao(Vector3(0.3, 3.5, 0.975), Vector3(3.15, 4.25, 2.0125))
	else:
		caixa_colisao(Vector3(0.3, 6.0, r.size.y + 0.6), Vector3(3.15, 3.0, r.get_center().y))
	var dx := _porta_dx
	caixa_colisao(Vector3(dx - 0.5 + 3.3, 6.0, 0.3), Vector3((dx - 0.5 - 3.3) * 0.5, 3.0, z1 + 0.15))
	caixa_colisao(Vector3(3.3 - dx - 0.47, 6.0, 0.3), Vector3((dx + 0.47 + 3.3) * 0.5, 3.0, z1 + 0.15))
	caixa_colisao(Vector3(0.97, 3.9, 0.3), Vector3(dx - 0.015, 4.05, z1 + 0.15))
	if tem_fundo:
		caixa_colisao(Vector3(1.5 + 3.3, 6.0, 0.3), Vector3((1.5 - 3.3) * 0.5, 3.0, z0 - 0.15))
		caixa_colisao(Vector3(3.3 - 2.47, 6.0, 0.3), Vector3((2.47 + 3.3) * 0.5, 3.0, z0 - 0.15))
		caixa_colisao(Vector3(0.97, 3.9, 0.3), Vector3(1.985, 4.05, z0 - 0.15))
	else:
		caixa_colisao(Vector3(6.6, 6.0, 0.3), Vector3(0, 3.0, z0 - 0.15))
	# o barril da Forja fica (o tesouro do roubo mora em cima dele): só ele, sem fornalha nem bigorna
	_modelos(["fornalha", "bigorna"])
	var sbb := StaticBody3D.new()
	var csb := CollisionShape3D.new()
	var cib := CylinderShape3D.new()
	cib.radius = 0.33
	cib.height = 0.9
	csb.shape = cib
	sbb.add_child(csb)
	add_child(sbb)
	sbb.position = MODELOS["barril"][0] + Vector3(0, 0.45, 0)
	caixa_colisao(Vector3(4.6, 0.2, 4.6), Vector3(_porta_dx, -0.1, z1 + 2.3))   # chão de fora da porta (P/M: a carroça)
	_canal_dentro(z0, z1, sl.get("tabuas", []))
	_mezanino(sl["mezanino"])
	_estufa(sl["estufa"])
	_props_sala("moenda")
	_lote2_moinho(sl)
	_riacho_fora(z0)
	_fundo_moinho(z0, z1)
	# luz: lampiões quentes ao longo do salão e o sol da manhã pelas janelas oeste
	for zl: float in [1.0, -3.0, -7.0]:
		var o := OmniLight3D.new()
		o.light_color = Color(1.0, 0.78, 0.5)
		o.light_energy = 1.4
		o.omni_range = 5.5
		o.position = Vector3(0, 3.2, zl)
		add_child(o)
	# r26 (D054, rodada 1): sol da manhã com direção, entrando em feixes pelas venezianas do oeste (as paredes e o
	# teto fazem a sombra; só as frestas deixam passar), e os reflexos da água na parede leste
	var sol_m := DirectionalLight3D.new()
	sol_m.name = "sol_feixes"
	sol_m.light_color = Color(1.0, 0.9, 0.74)
	sol_m.light_energy = 1.2
	sol_m.shadow_enabled = true
	sol_m.rotation_degrees = Vector3(-32, -90, 0)   # do oeste para o leste, descendo
	add_child(sol_m)
	_reflexos_agua([-5.0, -1.2, 1.6])
	for zj: float in [-4.0, 2.0]:
		var jan := SpotLight3D.new()
		jan.light_color = Color(1.0, 0.86, 0.62)
		jan.light_energy = 6.0
		jan.spot_range = 9.0
		jan.spot_angle = 24.0
		jan.shadow_enabled = true
		add_child(jan)
		jan.position = Vector3(-3.6, 1.9, zj)
		jan.look_at(Vector3(-0.8, 0.0, zj + 0.6))


## r28 (identidade visual, rodada 2): sacos, cortina azul, bandeirolas e polia na Casa da Roda.
func _lote2_moinho(sl: Dictionary) -> void:
	if _r2_existe("sacos_pilha"):
		var sc := _r2("sacos_pilha", Vector3(2.92, 0, -7.6), -90)   # contra a parede leste do fundo, ao lado da moenda
		sc.name = "sacos_pilha"
		caixa_colisao(Vector3(0.44, 0.78, 2.35), Vector3(2.92 - 0.0, 0.39, -7.6))
	if _r2_existe("cortina_azul") and (cen["salas"] as Dictionary).has("celeiro"):
		var ct := _r2("cortina_azul", Vector3(3.36, 0, 2.0), 90)   # no vão da porta do celeiro, 5 cm para dentro
		ct.name = "cortina_azul"
	if _r2_existe("bandeirolas"):
		for zb: float in [-2.0, -6.0]:
			_r2("bandeirolas", Vector3(0.0, 3.85, zb), 0)   # embaixo das vigas do teto
	if _r2_existe("polia_corrente"):
		var mz: Dictionary = sl.get("mezanino", {})
		var mo: Array = mz.get("mo", [2.3, -5.6])
		_r2("polia_corrente", Vector3(float(mo[0]) - 0.9, 4.15, float(mo[1])), 0)   # pendurada na viga, ao lado da mó


## r28 (identidade visual, rodada 2): velas na parede do térreo (emissivo, 1 omni só), estandarte e tapete do poço, ânfora.
func _lote2_torre() -> void:
	if not _tem_peca("vela_parede") and not ResourceLoader.exists(DIR_TORRE + "vela_parede.glb"):
		return
	var cor := Color("#ffb83a")
	var k := 0
	for th: float in ([] if Jogo.lab.has("sem-velas") else [30.0, 150.0, 210.0, 270.0, 330.0]):
		# r37 (D075): a de θ 270 subia por dentro do quadro de ferramentas (que vai de 0,9 a 1,7 m): sobe para 2,0 m
		var p := _pol(4.42, th, 2.0 if th == 270.0 else 1.5)
		var v := _glb(DIR_TORRE + "vela_parede.glb")
		add_child(v)
		v.position = p
		var d := -Vector3(p.x, 0, p.z).normalized()
		v.rotation.y = atan2(d.x, d.z)   # a frente +Z olha o eixo da torre
		for nm: String in ([] if Jogo.lab.has("sem-chama") else ["chama_0", "chama_1", "chama_2"]):
			var ch := v.find_child(nm, true, false)
			if ch is MeshInstance3D:
				var m := StandardMaterial3D.new()
				m.albedo_color = cor
				m.emission_enabled = true
				m.emission = cor
				m.emission_energy_multiplier = 2.0
				(ch as MeshInstance3D).set_surface_override_material(0, m)   # (material_override dava erro no renderizador dummy)
		if k == 3:   # uma omni só no andar, no candelabro mais central (θ 270, de frente para a porta)
			var o := OmniLight3D.new()
			o.light_color = cor
			o.light_energy = 0.6
			o.omni_range = 2.5
			o.shadow_enabled = false
			o.position = p + d * 0.4 + Vector3(0, 0.4, 0)
			add_child(o)
		k += 1
	if ResourceLoader.exists(DIR_TORRE + "estandarte.glb") and not Jogo.lab.has("sem-estandarte"):
		var es := _glb(DIR_TORRE + "estandarte.glb")
		add_child(es)
		es.position = _pol(4.4, 270.0, 7.8)   # na parede, θ 270 (no vão do poço atrapalharia a subida dos restos)
		var de := -Vector3(es.position.x, 0, es.position.z).normalized()
		es.rotation.y = atan2(de.x, de.z)
	if ResourceLoader.exists(DIR_TORRE + "tapete_poco.glb") and not Jogo.lab.has("sem-tapete"):
		var tp := _glb(DIR_TORRE + "tapete_poco.glb")
		add_child(tp)
		tp.position = Vector3(0, 0.004, 0)
	if ResourceLoader.exists(DIR_TORRE + "anfora.glb") and not Jogo.lab.has("sem-anfora"):
		var an := _glb(DIR_TORRE + "anfora.glb")
		add_child(an)
		an.position = _pol(4.05, 200.0, 0.0)
		var cs := CollisionShape3D.new()
		var cy := CylinderShape3D.new()
		cy.radius = 0.24
		cy.height = 0.7
		cs.shape = cy
		var sb := StaticBody3D.new()
		sb.add_child(cs)
		add_child(sb)
		sb.position = an.position + Vector3(0, 0.35, 0)


func _r2_existe(nome: String) -> bool:
	return bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_MODELOS + "moinho/r2/" + nome + ".glb")


func _r2(nome: String, pos: Vector3, rot_y: float) -> Node3D:
	var n := _glb(DIR_MODELOS + "moinho/r2/" + nome + ".glb")
	add_child(n)
	n.position = pos
	n.rotation_degrees.y = rot_y
	return n


## Painel de parede alta (r2) ou, sem a arte, duas fiadas do kit.
func _parede_alta(nome: String, pos: Vector3, rot_y: float, alta: bool, porta_p: bool) -> Node3D:
	if alta:
		var pa := _r2(nome, pos, rot_y)
		# r36: a casca de fora (base de pedra, tábua clara) nas paredes altas lisas; nunca na de porta
		if nome in ["parede_alta", "parede_alta_cal"] and _r2_existe("casca_alta"):
			_r2("casca_alta", pos, rot_y)
		return pa
	var n := _peca("parede_porta_2x3" if porta_p else "parede_2x3", pos, rot_y)
	_peca("parede_2x3_b", pos + Vector3(0, 3.0, 0), rot_y)
	return n


## O canal por dentro: água 1,2 m, bordas de pedra até ±1,0, fundo a −0,6 (os restos caem; o jogador não:
## barreira na camada 16). Tábuas de travessia nos z da lista.
func _canal_dentro(z0: float, z1: float, tabuas: Array) -> void:
	var comp := z1 - z0 + 0.6
	var zc := (z0 + z1) * 0.5
	var arte := _r2_existe("canal_trecho")
	_agua(Vector3(0, -0.1 if arte else -0.25, zc), Vector2(1.2, comp), "agua_canal")
	if arte:
		# o módulo corre em X: girado 90° em Y, corre em −Z a partir do pivô (canto de entrada, altura do piso)
		_r2("canal_fim", Vector3(0, 0, z1), 90)
		var zt := z1 - 2.0
		while zt > z0 + 1.99:
			_r2("canal_trecho", Vector3(0, 0, zt), 90)
			zt -= 2.0
		_r2("canal_saida", Vector3(0, 0, zt), 90)   # 3 m: a bica passa 1 m da parede do fundo
		for sx: float in [-1.0, 1.0]:   # faixa de pedra entre o meio-fio (0,92) e o piso (1,0)
			_caixa_visivel(Vector3(0.1, 0.02, comp), Vector3(sx * 0.96, -0.01, zc), PEDRA.darkened(0.1), false)
	for sx: float in [-1.0, 1.0]:
		if not arte:
			_caixa_visivel(Vector3(0.4, 0.4, comp), Vector3(sx * 0.8, -0.2, zc), PEDRA)
		else:
			caixa_colisao(Vector3(0.4, 0.4, comp), Vector3(sx * 0.8, -0.2, zc))   # borda rente ao piso (colide)
	caixa_colisao(Vector3(1.2, 0.2, comp), Vector3(0, -0.5, zc))                                   # leito a −0,4 (para os restos)
	if not arte:
		_caixa_visivel(Vector3(1.2, 0.05, comp), Vector3(0, -0.42, zc), Color(0.2, 0.24, 0.22), false)
	# barreira do jogador nas duas bordas, aberta nas tábuas
	barreira = true
	var cortes: Array = []
	for t: float in tabuas:
		cortes.append([float(t) - 0.55, float(t) + 0.55])
		for sz: float in [-0.6, 0.6]:   # guarda das laterais da tábua (não se cai na água pela ponta)
			caixa_colisao(Vector3(1.6, 2.0, 0.1), Vector3(0, 1.0, float(t) + sz)).collision_layer = 16
	cortes.sort_custom(func(a: Array, b: Array) -> bool: return float(a[0]) < float(b[0]))
	var ini := z0 - 0.3
	var trechos: Array = []
	for c: Array in cortes:
		trechos.append([ini, float(c[0])])
		ini = float(c[1])
	trechos.append([ini, z1 + 0.3])
	for sx: float in [-0.75, 0.75]:
		for tr: Array in trechos:
			var a := float(tr[0])
			var b := float(tr[1])
			if b - a < 0.05:
				continue
			var sb := caixa_colisao(Vector3(0.1, 2.0, b - a), Vector3(sx, 1.0, (a + b) * 0.5))
			sb.collision_layer = 16
	for t: float in tabuas:
		caixa_colisao(Vector3(2.2, 0.2, 1.2), Vector3(0, -0.1, float(t)))
		if _r2_existe("tabua_travessia"):
			_r2("tabua_travessia", Vector3(0, 0, float(t)), 90)   # 0,9 x 1,6 m: girada para cruzar o canal em X
		else:
			_caixa_visivel(Vector3(2.2, 0.06, 1.2), Vector3(0, 0.03, float(t)), MADEIRA, false)   # tábua (andável)


## r26 (D054): a textura da água recolorida pela ordem de valor: o tom mais escuro (o corpo) vira #3a7e88 e o
## mais claro (o brilho) #68b4b8; os do meio, no caminho entre os dois. Os 3 quadros da animação continuam.
var _agua_tex: Texture2D = null


func _agua_viva(t: Texture2D) -> Texture2D:
	if _agua_tex != null:
		return _agua_tex
	var img := t.get_image()
	if img == null:
		return t
	img = img.duplicate()
	if img.is_compressed():
		img.decompress()
	img.convert(Image.FORMAT_RGBA8)
	var cores := {}
	for y in img.get_height():
		for x in img.get_width():
			var c := img.get_pixel(x, y)
			cores[c.to_html(false)] = c.get_luminance()
	var ordem: Array = cores.keys()
	ordem.sort_custom(func(a: String, b: String) -> bool: return float(cores[a]) < float(cores[b]))
	var mapa := {}
	for i in ordem.size():
		var k := float(i) / maxf(1.0, ordem.size() - 1.0)
		mapa[ordem[i]] = AGUA_COR.lerp(AGUA_BRILHO, k)
	for y in img.get_height():
		for x in img.get_width():
			var c := img.get_pixel(x, y)
			var n: Color = mapa[c.to_html(false)]
			img.set_pixel(x, y, Color(n.r, n.g, n.b, c.a))
	_agua_tex = ImageTexture.create_from_image(img)
	return _agua_tex


## r26: 2–3 reflexos de sol da água na parede leste da Casa da Roda (quad emissivo fraco, ~0,4, animado).
func _reflexos_agua(zs: Array) -> void:
	for i in zs.size():
		var q := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(0.6, 0.08)
		q.mesh = qm
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.albedo_color = Color(AGUA_BRILHO, 0.25)
		m.emission_enabled = true
		m.emission = AGUA_BRILHO
		m.emission_energy_multiplier = 0.4
		q.material_override = m
		q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		q.position = Vector3(3.12, 1.3 + 0.25 * (i % 2), float(zs[i]))   # rente à face interna da parede leste (x ≈ 3,14)
		q.rotation_degrees.y = -90.0   # olha para o oeste (para dentro)
		q.name = "reflexo_agua_%d" % i
		add_child(q)
		_reflexos.append([q, m, float(i) * 1.7])


## Plano de água de largura x comprimento (o comprimento corre em Z) com a textura animada do lote 6.
func _agua(centro: Vector3, tam: Vector2, nome := "agua_riacho") -> void:
	var agua := MeshInstance3D.new()
	var pa := PlaneMesh.new()
	pa.size = tam
	agua.mesh = pa
	var ma := StandardMaterial3D.new()
	var tex := DIR_MODELOS + "moinho/exterior/agua_quadros.png"
	if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(tex):
		ma.albedo_texture = _agua_viva(load(tex))
		ma.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
		ma.texture_repeat = true
		ma.uv1_scale = Vector3(tam.x / 2.0 / 3.0, tam.y / 3.0, 1.0)
		_agua_mats.append(ma)
	else:
		ma.albedo_color = Color(0.25, 0.42, 0.62)
	ma.roughness = 0.35
	agua.material_override = ma
	agua.position = centro
	agua.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	agua.name = nome
	add_child(agua, true)


## Mezanino das mós: bloco maciço (não se passa por baixo), guarda-corpo, escada de N degraus (rampa de colisão),
## a mó e a tremonha (segundo ralo, só restos pequenos).
func _mezanino(mz: Dictionary) -> void:
	var rr: Array = mz["ret"]
	var y := float(mz["y"])
	var a := Vector2(float(rr[0]), float(rr[1]))
	var b := Vector2(float(rr[2]), float(rr[3]))
	var c := (a + b) * 0.5
	var t := b - a
	var arte_m := _r2_existe("mezanino")
	if arte_m:
		_r2("mezanino", Vector3(a.x, 0, a.y), 0)   # módulo 2 x 2 m, piso a 1,8 m
		caixa_colisao(Vector3(t.x, y, t.y), Vector3(c.x, y * 0.5, c.y))
	else:
		_caixa_visivel(Vector3(t.x, y, t.y), Vector3(c.x, y * 0.5, c.y), MADEIRA.darkened(0.25))
		_caixa_visivel(Vector3(t.x + 0.1, 0.08, t.y + 0.1), Vector3(c.x, y + 0.04, c.y), MADEIRA.lightened(0.1), false)
	# guarda-corpo: lado do canal, fundo e a frente (menos a boca da escada)
	var es: Array = mz["escada"]
	var ex0 := float(es[0])
	var gc := MADEIRA.darkened(0.15)
	for g: Array in [[Vector3(0.08, 1.0, t.y), Vector3(a.x + 0.04, y + 0.5, c.y)],
			[Vector3(t.x, 1.0, 0.08), Vector3(c.x, y + 0.5, a.y + 0.04)],
			[Vector3(ex0 - a.x, 1.0, 0.08), Vector3((a.x + ex0) * 0.5, y + 0.5, b.y - 0.04)]]:
		if not arte_m:
			_caixa_visivel(Vector3((g[0] as Vector3).x, 0.08, (g[0] as Vector3).z), (g[1] as Vector3) + Vector3(0, 0.46, 0), gc, false)
		caixa_colisao(g[0], g[1])
	if _r2_existe("guarda_corpo"):
		_r2("guarda_corpo", Vector3(a.x, y, a.y), -90)                       # lado do canal (z a.y..b.y)
		_r2("guarda_corpo", Vector3(a.x, y, a.y), 0)                         # fundo
		var gf := _r2("guarda_corpo", Vector3(a.x, y, b.y - 0.08), 0)
		gf.scale.x = (ex0 - a.x) / 2.0   # frente, até a escada
	# escada: rampa de colisão + degraus visuais
	var e0 := Vector2(float(es[0]), float(es[1]))   # x0, z do pé
	var e1 := Vector2(float(es[2]), float(es[3]))   # x1, z do topo
	var run := absf(e1.y - e0.y)
	var ang := atan2(y, run)
	var lr := sqrt(run * run + y * y)
	var rampa := StaticBody3D.new()
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(e1.x - e0.x, 0.1, lr)
	cs.shape = bs
	rampa.add_child(cs)
	rampa.collision_layer = 32   # r18: rampa numa camada própria (o jogador e os restos pisam; a grade do robô a vê como livre)
	add_child(rampa)
	rampa.position = Vector3((e0.x + e1.x) * 0.5, y * 0.5 - 0.05, (e0.y + e1.y) * 0.5)
	rampa.rotation.x = ang if e1.y < e0.y else -ang
	var n := int(mz.get("degraus", 8))
	if _r2_existe("escada_moinho"):
		# visual: sobe 1,8 m em 1,4 m (topo no mezanino); a colisão é uma rampa mais longa (37°), que o corpo sobe
		_r2("escada_moinho", Vector3((e0.x + e1.x) * 0.5, 0, e1.y + 1.4), 0)
		n = 0
	for k in n:
		var f := (k + 0.5) / n
		_caixa_visivel(Vector3(e1.x - e0.x, 0.06, run / n + 0.02), Vector3((e0.x + e1.x) * 0.5, y * (k + 1) / n - 0.03, lerpf(e0.y, e1.y, f)), MADEIRA.lightened(0.05), false)
	if _r2_existe("escada_fecho") and _r2_existe("escada_moinho"):
		_r2("escada_fecho", Vector3(e0.x - 0.04, 0, e1.y), 0)   # r34 (O4): o fecho da escada da arte (a colisão fica)
	else:
		_caixa_visivel(Vector3(0.08, y, run), Vector3(e0.x - 0.04, y * 0.5, (e0.y + e1.y) * 0.5), MADEIRA.darkened(0.3), _r2_existe("escada_moinho") == false)   # lateral: não se passa por baixo
	if _r2_existe("escada_moinho"):
		caixa_colisao(Vector3(0.08, y, run), Vector3(e0.x - 0.04, y * 0.5, (e0.y + e1.y) * 0.5))
	# mó e tremonha
	var mo: Array = mz["mo"]
	var pm := Vector3(float(mo[0]), y, float(mo[1]))
	var dp := DIR_MODELOS + "moinho/props/"
	var arte := bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(dp + "moenda.glb")
	var sb := StaticBody3D.new()
	var cs2 := CollisionShape3D.new()
	var cil := CylinderShape3D.new()
	cil.radius = 0.62
	cil.height = 1.26
	cs2.shape = cil
	sb.add_child(cs2)
	add_child(sb)
	sb.position = pm + Vector3(0, 0.63, 0)
	var tp: Array = mz["tremonha"]
	tremonha = Vector3(float(tp[0]), float(tp[1]), float(tp[2]))
	if arte:
		var m := _glb(dp + "moenda.glb")
		add_child(m)
		m.position = pm
		m.scale = Vector3.ONE * 0.7
		if ResourceLoader.exists(dp + "tremonha.glb"):
			var tr := _glb(dp + "tremonha.glb")
			add_child(tr)
			tr.position = pm + Vector3(0, 1.26, 0)
			tr.scale = Vector3.ONE * 0.8   # r34: a tremonha refeita lê melhor em 0,8 (a arte a fez para 1,0)
	else:
		_caixa_visivel(Vector3(1.2, 1.26, 1.2), pm + Vector3(0, 0.63, 0), PEDRA, false)
		_caixa_visivel(Vector3(0.6, 0.8, 0.6), pm + Vector3(0, 1.66, 0), MADEIRA, false)


## Estufa de secar grão: fogo baixo no fundo, longe do canal. É aqui que se queima (o mesmo fole).
func _estufa(es: Dictionary) -> void:
	var p := Cenario.v3(es["pos"])
	boca = Cenario.v3(es["boca"])
	if _r2_existe("estufa_grao"):
		var e := _r2("estufa_grao", p, 0)   # 1,6 x 0,73 x 1,1 m, boca em +Z
		var nb: Node3D = e.find_child("boca", true, false) as Node3D
		if nb:
			boca = nb.global_position if nb.is_inside_tree() else p + Vector3(0, 0.39, 0.54)
		caixa_colisao(Vector3(1.6, 0.73, 1.1), p + Vector3(0, 0.365, 0))
		fogo = OmniLight3D.new()
		fogo.light_color = Color(1.0, 0.55, 0.22)
		fogo.omni_range = 4.0
		fogo.shadow_enabled = true
		fogo.position = boca + Vector3(0, 0.15, 0.4)
		add_child(fogo)
		return
	_caixa_visivel(Vector3(1.2, 0.9, 1.0), p + Vector3(0, 0.45, 0), Color(0.55, 0.3, 0.22))
	_caixa_visivel(Vector3(1.3, 0.12, 1.1), p + Vector3(0, 0.96, 0), Color(0.4, 0.22, 0.16), false)
	_caixa_visivel(Vector3(0.3, 1.6, 0.3), p + Vector3(0.35, 1.8, -0.25), Color(0.45, 0.25, 0.2), false)   # chaminé
	var bm := MeshInstance3D.new()
	var bb := BoxMesh.new()
	bb.size = Vector3(0.6, 0.35, 0.05)
	bm.mesh = bb
	var mm := StandardMaterial3D.new()
	mm.albedo_color = Color(1.0, 0.45, 0.15)
	mm.emission_enabled = true
	mm.emission = Color(1.0, 0.45, 0.12)
	mm.emission_energy_multiplier = 1.6
	bm.material_override = mm
	bm.position = Vector3(boca.x, 0.45, p.z + 0.51)
	add_child(bm)
	fogo = OmniLight3D.new()
	fogo.light_color = Color(1.0, 0.55, 0.22)
	fogo.omni_range = 4.0
	fogo.shadow_enabled = true
	fogo.position = boca + Vector3(0, 0.1, 0.4)
	add_child(fogo)


## Lá fora, atrás da casa: o canal passa sob a roda e segue como riacho (sempre visível pelo arco).
func _riacho_fora(z0: float) -> void:
	var zr := z0 - 2.5   # roda: eixo 2,5 m depois da parede do fundo
	var piv := Node3D.new()
	piv.position = Vector3(-0.75, 1.9, zr)
	piv.rotation_degrees.y = 90.0
	add_child(piv)
	var cam := DIR_MODELOS + "moinho/exterior/roda_agua.glb"
	if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(cam):
		_roda = _glb(cam)
	else:
		_roda = Node3D.new()
		var rm := MeshInstance3D.new()
		var cy := CylinderMesh.new()
		cy.top_radius = 2.0
		cy.bottom_radius = 2.0
		cy.height = 0.8
		rm.mesh = cy
		var mr := StandardMaterial3D.new()
		mr.albedo_color = MADEIRA
		rm.material_override = mr
		rm.rotation_degrees.x = 90
		rm.position = Vector3(0, 0, 0.75)
		_roda.add_child(rm)
	piv.add_child(_roda)
	_agua(Vector3(0, -0.25, z0 - 10.5), Vector2(2.0, 21.0))
	if _r2_existe("roda_cuspe"):
		_r2("roda_cuspe", Vector3(0, -0.1, zr - 2.2), 90)   # o respingo onde a roda devolve o lixo ao riacho
	var mg := DIR_MODELOS + "moinho/exterior/margem_riacho_4m.glb"
	if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(mg):
		var z := z0 - 0.3
		while z > z0 - 21.0:
			var n := _glb(mg)
			add_child(n)
			n.position = Vector3(0, -0.08, z)
			n.rotation_degrees.y = 90.0   # o módulo corre em −Z
			z -= 4.0
	# chão de fora (visual) e a barreira das duas margens do riacho (aberta na ponte, no G)
	# r42c: 60 x 40 m em 3 peças, aberto no riacho (|x| < 1,3) enquanto há água (até z0 − 21); antes o plano a
	# y −0,12 cobria a água (y −0,25) e o rio aparecia como um canal verde liso
	var campo := Node3D.new()
	campo.name = "campo_fora"   # r42: a noite troca pela grama HD
	campo.position = Vector3(0, -0.12, z0 - 20.0)
	add_child(campo)
	var mc := StandardMaterial3D.new()
	mc.albedo_color = Color(0.3, 0.36, 0.22)
	mc.roughness = 1.0
	for r: Rect2 in [Rect2(-30, -20, 28.7, 40), Rect2(1.3, -20, 28.7, 40), Rect2(-1.3, -20, 2.6, 19)]:
		var pmi := MeshInstance3D.new()
		var pc := PlaneMesh.new()
		pc.size = r.size
		pmi.mesh = pc
		pmi.material_override = mc
		pmi.position = Vector3(r.position.x + r.size.x * 0.5, 0, r.position.y + r.size.y * 0.5)
		campo.add_child(pmi)
	var ponte_z := -15.0
	var tem_g := (cen["salas"] as Dictionary).has("ponte")
	for sx: float in [-1.35, 1.35]:
		for tr: Array in ([[z0 - 0.3, ponte_z + 0.6], [ponte_z - 0.6, z0 - 21.0]] if tem_g else [[z0 - 0.3, z0 - 21.0]]):
			var a := float(tr[0])
			var b := float(tr[1])
			caixa_colisao(Vector3(0.1, 2.0, absf(a - b)), Vector3(sx, 1.0, (a + b) * 0.5)).collision_layer = 16
	caixa_colisao(Vector3(2.6, 0.2, 21.0), Vector3(0, -0.75, z0 - 10.5))   # leito: os restos caem
	if tem_g:
		var cp := DIR_MODELOS + "moinho/exterior/ponte.glb"
		if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(cp):
			var pt := _glb(cp)
			add_child(pt)
			pt.position = Vector3(0, 0, ponte_z)
		else:
			_caixa_visivel(Vector3(3.2, 0.08, 1.2), Vector3(0, 0.04, ponte_z), MADEIRA, false)
		caixa_colisao(Vector3(3.2, 0.2, 1.2), Vector3(0, -0.1, ponte_z))


## Terreiro e margem do G (atrás da casa): chão, cerca com colisão, props e mato.
func _area_externa(sid: String) -> void:
	var sl: Dictionary = cen["salas"][sid]
	var r: Rect2 = sl["rect"]
	caixa_colisao(Vector3(r.size.x + 0.4, 0.2, r.size.y + 0.4), Vector3(r.get_center().x, -0.1, r.get_center().y))
	if bool(Feel.FEEL.get("arte_noct", false)) and sl.has("chao"):
		_chao_tiles(sl["chao"])
	else:
		_caixa_visivel(Vector3(r.size.x, 0.02, r.size.y), Vector3(r.get_center().x, -0.01, r.get_center().y), Color(0.36, 0.3, 0.22), false)
	# cerca nos lados de fora (o lado do riacho tem a barreira; o lado da casa, a parede)
	var xs := r.end.x if sid == "terreiro" else r.position.x
	var lados: Array = [[Vector2(xs, r.position.y), Vector2(xs, r.end.y)], [Vector2(r.position.x, r.position.y), Vector2(r.end.x, r.position.y)]]
	var xn0 := 3.3 if sid == "terreiro" else r.position.x
	var xn1 := r.end.x if sid == "terreiro" else -3.3
	lados.append([Vector2(xn0, r.end.y), Vector2(xn1, r.end.y)])
	for l: Array in lados:
		var a: Vector2 = l[0]
		var b: Vector2 = l[1]
		var m := (a + b) * 0.5
		var comp := a.distance_to(b)
		var ao_x := absf(b.x - a.x) > absf(b.y - a.y)
		caixa_colisao(Vector3(comp + 0.2, 1.2, 0.2) if ao_x else Vector3(0.2, 1.2, comp + 0.2), Vector3(m.x, 0.6, m.y))
		if not _props_existem(sid):
			_caixa_visivel(Vector3(comp, 0.08, 0.04) if ao_x else Vector3(0.04, 0.08, comp), Vector3(m.x, 0.8, m.y), MADEIRA, false)
	_props_sala(sid)
	_mato(sl.get("mato", {}), sid)
	if sid == "terreiro" and get_node_or_null("sol_feixes") == null:   # r26: o sol da casa já ilumina fora
		var sol := DirectionalLight3D.new()
		sol.light_color = Color(1.0, 0.93, 0.82)
		sol.light_energy = 0.9
		sol.shadow_enabled = true
		sol.rotation_degrees = Vector3(-42, 30, 0)
		add_child(sol)


func _props_existem(sid: String) -> bool:
	return _arte_sala(sid)



# ---------- r20: A Torre do Mago (a coluna) ----------
const R_TORRE := 4.5
const PEDRA_T := Color(0.32, 0.36, 0.48)
const MADEIRA_T := Color(0.26, 0.19, 0.16)
const LATAO := Color(0.62, 0.5, 0.26)


static func _pol(r: float, graus: float, y := 0.0) -> Vector3:
	var a := deg_to_rad(graus)
	return Vector3(r * cos(a), y, r * sin(a))


static func _ang(p: Vector3) -> float:
	return fposmod(rad_to_deg(atan2(p.z, p.x)), 360.0)


## Laje em faixas de 0,5 m: onde cond(x, z) é verdade vira chão (colisão + visual), em y.
func _laje(y: float, cor: Color, cond: Callable) -> void:
	var passo := 0.2   # fino o bastante para a borda não invadir a faixa da espiral
	var z := -R_TORRE
	while z < R_TORRE - 0.01:
		var zc := z + passo * 0.5
		var x := -R_TORRE
		var ini := INF
		while x <= R_TORRE + 0.01:
			var ok: bool = x < R_TORRE - 0.01 and bool(cond.call(x + passo * 0.5, zc))
			if ok and ini == INF:
				ini = x
			if (not ok) and ini != INF:
				var w := x - ini
				_caixa_visivel(Vector3(w, 0.15, passo), Vector3(ini + w * 0.5, y - 0.075, zc), cor)
				ini = INF
			x += passo
		z += passo


## Guarda-corpo em arco (r, de a até b graus), altura h, em y.
func _arco(r: float, a: float, b: float, y: float, h: float, cor: Color, espessura := 0.12) -> void:
	var n := maxi(2, int(ceil(absf(b - a) / 12.0)))
	for k in n:
		var t0 := lerpf(a, b, float(k) / n)
		var t1 := lerpf(a, b, float(k + 1) / n)
		var p0 := _pol(r, t0, y)
		var p1 := _pol(r, t1, y)
		var c := (p0 + p1) * 0.5 + Vector3(0, h * 0.5, 0)
		var comp := p0.distance_to(p1) + 0.05
		var sb := caixa_colisao(Vector3(comp, h, espessura), c, -rad_to_deg(atan2(p1.z - p0.z, p1.x - p0.x)))
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		# r23 (crítica D3, z-fighting): a malha não passa da corda (a colisão segue 5 cm mais longa); segmentos alternados
		# sobem 4 mm, para o tampo e a base da cunha de encontro não disputarem profundidade com o vizinho
		var alt := 0.004 * float(k % 2)
		bm.size = Vector3(p0.distance_to(p1), h, espessura)
		mi.mesh = bm
		var m := StandardMaterial3D.new()
		m.albedo_color = cor
		mi.material_override = m
		mi.transform = sb.transform
		mi.position.y += alt   # tampo e base do segmento ímpar 4 mm acima (base e tampo das cunhas não ficam coplanares)
		add_child(mi)


## Espiral: rampa em segmentos retos ao longo da parede (colisão na camada 32, como a escada do moinho).
func _espiral(e: Dictionary) -> void:
	var t0 := float(e["t0"])
	var t1 := float(e["t1"])
	var y0 := float(e["y0"])
	var y1 := float(e["y1"])
	var r := float(e["r"])
	var larg := float(e["largura"])
	var n := 18
	var pat: Array = e.get("patamar", [])   # [θ, meia-largura em graus, y]: trecho plano rente à galeria
	var yf := func(t: float) -> float:
		if pat.is_empty():
			return lerpf(y0, y1, (t - t0) / (t1 - t0))
		var tp := float(pat[0])
		var mp := float(pat[1])
		var yp := float(pat[2])
		if t <= tp - mp:
			return lerpf(y0, yp, (t - t0) / (tp - mp - t0))
		if t >= tp + mp:
			if absf(t1 - tp - mp) < 0.01:
				return yp
			return lerpf(yp, y1, (t - tp - mp) / (t1 - tp - mp))
		return yp
	for k in n:
		var a := lerpf(t0, t1, float(k) / n)
		var b := lerpf(t0, t1, float(k + 1) / n)
		var p0 := _pol(r, a, float(yf.call(a)))
		var p1 := _pol(r, b, float(yf.call(b)))
		var c := (p0 + p1) * 0.5
		var dir := (p1 - p0).normalized()
		var bas := Basis.looking_at(dir, Vector3.UP)
		var sb := StaticBody3D.new()
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = Vector3(larg, 0.12, p0.distance_to(p1) + 0.06)
		cs.shape = bs
		sb.add_child(cs)
		sb.collision_layer = 32
		add_child(sb)
		sb.transform = Transform3D(bas, c - bas.y * 0.06)
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = bs.size
		mi.mesh = bm
		var m := StandardMaterial3D.new()
		m.albedo_color = PEDRA_T.lightened(0.15)
		mi.material_override = m
		mi.transform = sb.transform
		if not (_arte_t and e.has("modulo")):
			add_child(mi)   # r22: com a arte, os módulos da escada cobrem a rampa (a colisão continua aqui)
		else:
			mi.free()
		# guarda-corpo do lado de dentro (menos na junção com a galeria e nos patamares)
		var meio := (a + b) * 0.5
		var junta := absf(meio - float(e.get("junta", 179.0))) < 8.0 or k >= n - 2 or k == 0
		if not junta:
			var pi := _pol(r - larg * 0.5 - 0.05, meio, c.y + 0.5)
			var sbg := caixa_colisao(Vector3(0.08, 1.0, p0.distance_to(p1) + 0.05), pi, -rad_to_deg(atan2(p1.z - p0.z, p1.x - p0.x)) + 90.0)
			sbg.collision_layer = 16
			# r23 (D047): a mureta de dentro da espiral passa a aparecer (antes só existia a colisão, e parecia faltar parede)
			if _arte_t and e.has("modulo") and _tem_peca(str((e["modulo"] as Dictionary)["nome"]) + "_mureta"):
				continue   # r23: o módulo com mureta da arte já mostra o lado de dentro
			var mg := MeshInstance3D.new()
			var bmg := BoxMesh.new()
			bmg.size = Vector3(0.12, 1.0, p0.distance_to(p1) + 0.05)
			mg.mesh = bmg
			mg.material_override = mmx_cor(PEDRA_T.lightened(0.05))
			mg.transform = sbg.transform
			add_child(mg)
		# a escada não guarda provas: o resto parado nela volta ao pé (Resto.lugar_valido)
	# patamar de chegada: 0,5 m plano no fim, um pouco acima do piso de cima (sem degrau na emenda)
	if not bool(e.get("patamar_fim", false)):
		return
	var pf := _pol(r - 0.15, t1, y1 + 0.01)
	var tg := Vector3(-sin(deg_to_rad(t1)), 0, cos(deg_to_rad(t1)))
	var sbf := caixa_colisao(Vector3(larg + 0.4, 0.12, 0.9), pf + tg * 0.4 - Vector3(0, 0.06, 0), 90.0 - rad_to_deg(atan2(tg.z, tg.x)))
	_caixa_visivel(Vector3(larg + 0.4, 0.05, 0.9), pf + tg * 0.4 - Vector3(0, 0.02, 0), PEDRA_T.lightened(0.1), false)
	sbf.collision_layer = 32


## r22: a arte da Torre (lote 1, jardim e Meshy) está ligada e presente?
func _arte_torre_ok() -> bool:
	return bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_TORRE + "parede_curva.glb") 		and ResourceLoader.exists(DIR_TORRE + "escada_espiral.glb")


const DIR_TORRE := "res://assets/modelos/torre/"
var _arte_t := false


## r22: esconde as malhas de greybox (filhos MeshInstance3D criados de i0 a i1); a colisão fica.
func _esconder_malhas(i0: int, i1: int) -> void:
	if not _arte_t:
		return
	for k in range(i0, mini(i1, get_child_count())):
		var c := get_child(k)
		if c is MeshInstance3D:
			(c as MeshInstance3D).visible = false


## r23: malha de greybox no mesmo lugar de uma colisão (parede invisível não).
func _malha_de(sb: Node3D, tam: Vector3, cor: Color) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = tam
	mi.mesh = bm
	mi.material_override = mmx_cor(cor)
	mi.transform = sb.transform
	add_child(mi)


func _tem_peca(nome: String) -> bool:
	return _arte_t and ResourceLoader.exists(DIR_TORRE + nome + ".glb")


func _peca_torre(nome: String, pos: Vector3, rot_graus: float, escala := Vector3.ONE) -> Node3D:
	var n := _glb(DIR_TORRE + nome + ".glb")
	add_child(n)
	n.position = pos
	n.rotation_degrees.y = rot_graus
	n.scale = escala
	return n


func _torre() -> void:
	var g := (cen["salas"] as Dictionary).has("terraco")
	var m := (cen["salas"] as Dictionary).has("laboratorio")
	var topo := 8.0
	_arte_t = _arte_torre_ok()
	var i_par := get_child_count()
	# paredes (24 faces), com a porta ao sul (θ 90°)
	var nseg := 24
	for k in nseg:
		var a := 360.0 * k / nseg
		var b := 360.0 * (k + 1) / nseg
		var meio := (a + b) * 0.5
		if absf(meio - 90.0) < 8.0:
			_caixa_visivel(Vector3(1.3, topo - 2.2, 0.4), _pol(R_TORRE + 0.2, 90.0, 2.2 + (topo - 2.2) * 0.5), PEDRA_T.darkened(0.1))
			continue
		var p0 := _pol(R_TORRE + 0.2, a)
		var p1 := _pol(R_TORRE + 0.2, b)
		var c := (p0 + p1) * 0.5 + Vector3(0, topo * 0.5, 0)
		var sb := caixa_colisao(Vector3(p0.distance_to(p1) + 0.08, topo, 0.4), c, -rad_to_deg(atan2(p1.z - p0.z, p1.x - p0.x)))
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(p0.distance_to(p1) + 0.08, topo, 0.4)
		mi.mesh = bm
		var mm := StandardMaterial3D.new()
		mm.albedo_color = PEDRA_T.darkened(0.05 * (k % 3))
		mi.material_override = mm
		mi.transform = sb.transform
		add_child(mi)
	_esconder_malhas(i_par, get_child_count())
	# chão do térreo e o poço (parapeito 0,9 m; o poço é ralo em coluna)
	var i_chao := get_child_count()
	_caixa_visivel(Vector3(9.8, 0.2, 9.8), Vector3(0, -0.1, 0), PEDRA_T.darkened(0.35))
	_arco(1.15, 0.0, 360.0, 0.0, 0.9, PEDRA_T.lightened(0.2), 0.2)
	var fundo := MeshInstance3D.new()
	var cf := CylinderMesh.new()
	cf.top_radius = 1.05
	cf.bottom_radius = 1.05
	cf.height = 0.02
	fundo.mesh = cf
	var mf := StandardMaterial3D.new()
	mf.albedo_color = Color(0.02, 0.02, 0.06)
	mf.emission_enabled = true
	mf.emission = Color(0.12, 0.1, 0.35)
	fundo.material_override = mf
	fundo.position = Vector3(0, 0.02, 0)
	add_child(fundo)
	_esconder_malhas(i_chao, get_child_count())
	_poeira_poco(topo + 4.0)
	# galeria (2,4 m): faixa interna r 2,6..3,5 de θ 0 a 175, guarda-corpo do lado do poço
	var i_gal := get_child_count()
	_laje(2.4, MADEIRA_T, func(x: float, z: float) -> bool:
		var r := Vector2(x, z).length()
		var t := fposmod(rad_to_deg(atan2(z, x)), 360.0)
		var r_fora := 3.42 if ((t >= 177.0 and t <= 182.0) or t >= 352.0 or t <= 12.0) else 3.3   # r21: só toca a espiral nas duas juntas (oeste, que vem do térreo; leste, que sobe ao laboratório)
		return r >= 1.7 and r <= r_fora and (t >= 354.0 or t <= 182.0))
	_arco(1.65, -6.0, 144.0, 2.4, 1.0, MADEIRA_T.lightened(0.1))
	_arco(3.5, 12.0, 166.0, 2.4, 1.0, MADEIRA_T)   # borda de fora (o ar sobre o térreo e a espiral)
	if _arte_t and _tem_peca("laje_galeria"):
		_esconder_malhas(i_gal, get_child_count())   # r23: a laje de pedra da arte (com as muretas) cobre o greybox
	for ta: float in [10.5, 184.5]:   # r21: fim dos patamares da galeria (do lado de fora, o ar)
		var a0 := _pol(3.5, ta, 2.4)
		var a1 := _pol(4.45, ta, 2.4)
		var sbt := caixa_colisao(Vector3(0.1, 1.0, a0.distance_to(a1)), (a0 + a1) * 0.5 + Vector3(0, 0.5, 0), -ta + 90.0)
		_malha_de(sbt, Vector3(0.12, 1.0, a0.distance_to(a1)), PEDRA_T.lightened(0.05))   # r23 (D6): sem parede invisível
	var g0 := _pol(1.7, -6.0, 2.4)
	var g1 := _pol(3.5, -6.0, 2.4)
	var sbg0 := caixa_colisao(Vector3(0.1, 1.0, g0.distance_to(g1)), (g0 + g1) * 0.5 + Vector3(0, 0.5, 0), 96.0)   # r21: girada no raio (antes ficava em pé ao longo de z)
	_malha_de(sbg0, Vector3(0.12, 1.0, g0.distance_to(g1)), MADEIRA_T.lightened(0.1))
	# laboratório (4 m): metade norte, com o vão do poço e o vão da 1ª espiral
	var i_lab := get_child_count()
	_laje(4.0, PEDRA_T.darkened(0.15), func(x: float, z: float) -> bool:
		var r := Vector2(x, z).length()
		var t := fposmod(rad_to_deg(atan2(z, x)), 360.0)
		if z > -0.4 or r > 4.45 or r < 1.35:
			return false
		return not ((r > 3.25 and t >= 175.0 and not (t >= 235.0 and t <= 245.0)) or (r > 1.5 and r < 2.8 and t >= 178.0 and t <= 208.0)))
	_arco(1.35, 180.0, 360.0, 4.0, 0.9, PEDRA_T.lightened(0.2), 0.2)
	_arco(2.85, 186.0, 207.0, 4.0, 1.0, MADEIRA_T)   # bordas do vão da escadinha
	_arco(1.47, 186.0, 207.0, 4.0, 1.0, MADEIRA_T)
	for bx: Array in [[-2.975, 0.55], [-1.475, 0.25], [2.275, 1.85]]:   # (o vão da escadinha e o da espiral ficam abertos)   # borda reta do laboratório (o oeste para antes da faixa da espiral)
		caixa_colisao(Vector3(float(bx[1]), 1.0, 0.1), Vector3(float(bx[0]), 4.5, -0.4))
		_caixa_visivel(Vector3(float(bx[1]), 1.0, 0.12), Vector3(float(bx[0]), 4.5, -0.4), PEDRA_T.lightened(0.05), false)   # r23 (D6): mureta de pedra, não régua solta
	_arco(3.2, 182.0, 231.0, 4.0, 1.0, MADEIRA_T)   # r21: bordas do vão das espirais (o patamar 235..245 e as pontas das rampas ficam abertos)
	_arco(3.2, 246.5, 352.0, 4.0, 1.0, MADEIRA_T)
	if _arte_t and _tem_peca("laje_laboratorio"):
		_esconder_malhas(i_lab, get_child_count())   # r23: laje, muretas e borda reta vêm da arte
	for e: Dictionary in cen["espirais"]:
		if not bool(e.get("so_g", false)):
			_espiral(e)
	# o barril (o tesouro do roubo mora em cima dele), no térreo, sob o laboratório
	if _tem_peca("bau_ferro"):
		_modelos(["fornalha", "bigorna", "barril"])
		_peca_torre("bau_ferro", barril_pos(cen), MODELOS["barril"][1])   # r23 (D046): baú de ferro no lugar do barril
	else:
		_modelos(["fornalha", "bigorna"])
	var sbb := StaticBody3D.new()
	var csb := CollisionShape3D.new()
	var cib := CylinderShape3D.new()
	cib.radius = 0.33
	cib.height = 0.9
	csb.shape = cib
	sbb.add_child(csb)
	add_child(sbb)
	sbb.position = barril_pos(cen) + Vector3(0, 0.45, 0)
	# atanor (queimar): no laboratório, θ 250°; o brilho dele aparece do térreo pelo poço
	var at := Cenario.v3((cen["atanor"] as Dictionary)["pos"])
	var para_centro := Vector3(-at.x, 0, -at.z).normalized()
	if (cen["atanor"] as Dictionary).has("frente"):
		para_centro = Cenario.v3((cen["atanor"] as Dictionary)["frente"]).normalized()   # r21: a boca olha ao longo do anel do laboratório
	boca_frente = para_centro
	var i_at := get_child_count()
	_caixa_visivel(Vector3(1.0, 1.1, 1.0), at + Vector3(0, 0.55, 0), Color(0.45, 0.32, 0.25))
	_caixa_visivel(Vector3(0.5, 0.9, 0.5), at + Vector3(0, 1.55, 0), LATAO.darkened(0.2), false)
	_esconder_malhas(i_at, get_child_count())
	boca = at + para_centro * 0.55 + Vector3(0, 0.6, 0)
	var bmi := MeshInstance3D.new()
	var bb := BoxMesh.new()
	bb.size = Vector3(0.45, 0.35, 0.05)
	bmi.mesh = bb
	var bmm := StandardMaterial3D.new()
	bmm.albedo_color = Color(1.0, 0.5, 0.15)
	bmm.emission_enabled = true
	bmm.emission = Color(1.0, 0.45, 0.12)
	bmm.emission_energy_multiplier = 2.5
	bmi.material_override = bmm
	bmi.position = at + para_centro * 0.51 + Vector3(0, 0.55, 0)
	bmi.look_at_from_position(bmi.position, bmi.position + para_centro)
	add_child(bmi)
	fogo = OmniLight3D.new()
	fogo.light_color = Color(1.0, 0.55, 0.22)
	fogo.omni_range = 5.0
	fogo.position = boca + para_centro * 0.6
	add_child(fogo)
	# atalho do M: escadinha galeria → laboratório, atrás da estante-selo
	if m:
		var lig: Array = cen.get("ligacoes", [])
		for l: Dictionary in lig:
			if str(l.get("tipo", "")) == "atalho":
				var vias: Array = (l["via"] as Array).slice(int(l.get("via_rampa_ini", 0)))   # r45c: os pontos de aproximação da rota não são degrau
				var pts: Array = []
				for v: Array in vias:
					pts.append(Vector3(float(v[0]), 0, float(v[1])))
				# a altura cresce pelo comprimento andado (um trecho curto no fim virava degrau de 65°)
				var acum: Array = [0.0]
				for k in pts.size() - 1:
					acum.append(float(acum[k]) + (pts[k] as Vector3).distance_to(pts[k + 1]))
				var total: float = maxf(0.01, float(acum[acum.size() - 1]))
				for k in pts.size() - 1:
					var p0: Vector3 = pts[k]
					var p1: Vector3 = pts[k + 1]
					p0.y = lerpf(2.4, 4.0, float(acum[k]) / total)
					p1.y = lerpf(2.4, 4.0, float(acum[k + 1]) / total)
					var cc := (p0 + p1) * 0.5
					var bas := Basis.looking_at((p1 - p0).normalized(), Vector3.UP)
					var sbr := StaticBody3D.new()
					var csr := CollisionShape3D.new()
					var bsr := BoxShape3D.new()
					bsr.size = Vector3(0.7, 0.1, p0.distance_to(p1) + 0.05)
					csr.shape = bsr
					sbr.add_child(csr)
					sbr.collision_layer = 0   # r21: a escadinha só passa a existir para o corpo quando a estante-selo gira (antes dava para subir pelo lado)
					_escadinha_col.append(sbr)
					add_child(sbr)
					sbr.transform = Transform3D(bas, cc - bas.y * 0.05)
					# r45c: rodapé sólido sob a escadinha, do piso da galeria até o degrau (por baixo dos degraus baixos o
					# jogador, ou o que ele carrega, entrava e prendia); existe com o atalho fechado também (a arte está lá)
					var h_sob := minf(p0.y, p1.y) - 2.4 - 0.12
					if h_sob > 0.25:
						var sbb2 := StaticBody3D.new()
						sbb2.name = "escadinha_rodape"
						var cs2 := CollisionShape3D.new()
						var bs2 := BoxShape3D.new()
						bs2.size = Vector3(0.7, h_sob, Vector2(p1.x - p0.x, p1.z - p0.z).length() + 0.05)
						cs2.shape = bs2
						sbb2.add_child(cs2)
						add_child(sbb2, true)
						var dirh := Vector3(p1.x - p0.x, 0, p1.z - p0.z).normalized()
						sbb2.transform = Transform3D(Basis.looking_at(dirh, Vector3.UP), Vector3(cc.x, 2.4 + h_sob * 0.5, cc.z))
					var mr := MeshInstance3D.new()
					var bmr := BoxMesh.new()
					bmr.size = bsr.size
					mr.mesh = bmr
					mr.set_meta("escadinha", true)
					var mmr := StandardMaterial3D.new()
					mmr.albedo_color = MADEIRA_T.lightened(0.2)
					mr.material_override = mmr
					mr.transform = sbr.transform
					add_child(mr)
				if _tem_peca("escadinha_atalho_arco"):
					# r23c: a escadinha em arco da arte (pivô no eixo, piso da galeria); a rampa de greybox some
					for mr_k: Node in get_children():
						if mr_k is MeshInstance3D and mr_k.has_meta("escadinha"):
							(mr_k as MeshInstance3D).visible = false
					_peca_torre("escadinha_atalho_arco", Vector3(0, 2.4, 0), 0.0)
				# a estante que gira: tampa o pé da escadinha até o livro-selo ser guardado
				var pe := _pol(2.0, 146.0, 2.4)
				_estante_selo = Node3D.new()
				_estante_selo.position = pe
				add_child(_estante_selo)
				var est := MeshInstance3D.new()
				var giro := _arte_t and ResourceLoader.exists(DIR_TORRE + "estante_selo_giro.glb")
				if giro:
					# r36 (D1): a estante de duas faces da arte (nicho vazado em y 1,20–1,50 para o livro-selo)
					_estante_selo.add_child(_glb(DIR_TORRE + "estante_selo_giro.glb"))
					est.visible = false
				var be := BoxMesh.new()
				be.size = Vector3(0.3, 1.9, 0.7)
				est.mesh = be
				var me := StandardMaterial3D.new()
				me.albedo_color = MADEIRA_T.lightened(0.05)
				est.material_override = me
				est.position = Vector3(0, 0.95, 0)
				_estante_selo.add_child(est)
				var selo := MeshInstance3D.new()
				var bsel := BoxMesh.new()
				bsel.size = Vector3(0.32, 0.25, 0.25)
				selo.mesh = bsel
				var msel := StandardMaterial3D.new()
				msel.albedo_color = Color(0.55, 0.2, 0.85)
				msel.emission_enabled = true
				msel.emission = Color(0.5, 0.15, 0.9)
				msel.emission_energy_multiplier = 1.5
				selo.material_override = msel
				selo.position = Vector3(0, 1.4, 0)
				_estante_selo.add_child(selo)
				if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_MODELOS + "guardar/livro_vermelho.glb"):
					# r35 (D2): o selo era um bloco violeta chapado (cor de teste): um livro da arte, de lombada para fora,
					# com um brilho violeta leve (é o que gira a estante)
					selo.visible = false
					var lv := _glb(DIR_MODELOS + "guardar/livro_vermelho.glb")
					_estante_selo.add_child(lv)
					lv.position = Vector3(0, 1.28, 0)
					lv.scale = Vector3.ONE * 1.3
					for mlv: Node in lv.find_children("*", "MeshInstance3D", true, false):
						_emissivo_leve(mlv as MeshInstance3D, 0.25)   # r36: a 0,5 o livro lavava para rosa-branco no nicho
				_estante_selo.rotation_degrees.y = 90.0 - 147.0
				_estante_selo_col = caixa_colisao(Vector3(0.3, 1.9, 0.7), pe + Vector3(0, 0.95, 0), 90.0 - 147.0)
	# 2ª espiral, terraço e jardim (G)
	if g:
		for e: Dictionary in cen["espirais"]:
			if bool(e.get("so_g", false)):
				_espiral(e)
		_terraco()
	if _arte_t:
		_torre_arte(g, at, para_centro)
		_lote2_torre()
	if not g and _arte_t and ResourceLoader.exists(DIR_TORRE + "teto_laboratorio.glb"):
		# r36 (D3): a abóbada de nervuras do laboratório no P/M; a caixa vira só colisão
		var tl := _peca_torre("teto_laboratorio", Vector3(0, topo, 0), 0.0)
		tl.set_meta("sem_deco", true)   # as nervuras são malhas pequenas: no deco_dump viravam colunas do chão ao teto
		for mtl: Node in tl.find_children("*", "MeshInstance3D", true, false):
			_emissivo_leve(mtl as MeshInstance3D, float(Jogo.lab.get("teto-emissao", TETO_LAB_EMISSAO)))
		caixa_colisao(Vector3(9.8, 0.3, 9.8), Vector3(0, topo + 0.15, 0))
	elif not g:
		_caixa_visivel(Vector3(9.8, 0.3, 9.8), Vector3(0, topo + 0.15, 0), PEDRA_T.darkened(0.3))   # teto
	_luz_noite(g)


func _poeira_poco(altura: float) -> void:
	var pp := CPUParticles3D.new()
	pp.amount = 60
	pp.lifetime = altura / 0.2 * 0.25
	pp.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	pp.emission_sphere_radius = 0.8
	pp.direction = Vector3.UP
	pp.spread = 5.0
	pp.gravity = Vector3.ZERO
	pp.initial_velocity_min = 0.6
	pp.initial_velocity_max = 0.9
	var qm := QuadMesh.new()
	qm.size = Vector2(0.05, 0.05)
	var mpm := StandardMaterial3D.new()
	mpm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mpm.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mpm.albedo_color = Color(0.75, 0.85, 1.0)
	mpm.emission_enabled = true
	mpm.emission = Color(0.6, 0.75, 1.0)
	mpm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mpm.distance_fade_mode = BaseMaterial3D.DISTANCE_FADE_PIXEL_ALPHA
	mpm.distance_fade_min_distance = 1.2
	mpm.distance_fade_max_distance = 2.5
	qm.material = mpm
	pp.mesh = qm
	pp.position = Vector3(0, 0.3, 0)
	add_child(pp)


## r22: a arte da Torre por cima da colisão de greybox (paredes, chão do térreo, poço, atanor, espirais, telescópio, plantas).
func _torre_arte(g: bool, at: Vector3, frente: Vector3) -> void:
	# paredes: 12 setores de 30° (raio interno 4,5), em 2 alturas; a porta cobre 75..105°, janelas no alto
	for k in 12:
		var t0 := 15.0 + 30.0 * k
		for lvl in 2:
			var nome := "parede_curva"
			if lvl == 0 and k == 2:
				nome = "parede_curva_porta"
			elif lvl == 1 and k % 3 == 1:
				nome = "parede_curva_janela"
			_peca_torre(nome, Vector3(0, 4.0 * lvl, 0), -t0)
	# chão do térreo em setores (topo em 0) e o poço (boca a 0,9 m)
	if _tem_peca("piso_terreo"):
		_peca_torre("piso_terreo", Vector3.ZERO, 0.0)   # r23: piso inteiro, sem as linhas das cunhas
	else:
		for k in 12:
			_peca_torre("piso_setor", Vector3.ZERO, -30.0 * k)
	for nome_l: String in ["laje_galeria", "laje_laboratorio"]:
		if _tem_peca(nome_l):
			_peca_torre(nome_l, Vector3.ZERO, 0.0)   # r23: as lajes vêm no lugar (coordenadas do mundo)
	if g and _tem_peca("laje_terraco_vao"):
		_peca_torre("laje_terraco_vao", Vector3.ZERO, 0.0)   # r38 (D087): o vão de 1,4 m no parapeito sul para o disco
	elif g and _tem_peca("laje_terraco"):
		_peca_torre("laje_terraco", Vector3.ZERO, 0.0)
	_peca_torre("poco", Vector3.ZERO, 0.0)
	# atanor: a boca olha ao longo do anel do laboratório
	_peca_torre("atanor", at, rad_to_deg(atan2(frente.x, frente.z)))
	# espirais: módulos de 22,5° (o topo de um é a base do próximo); "sentido" -1 = sobe com θ caindo (espelhado)
	for e: Dictionary in cen["espirais"]:
		if bool(e.get("so_g", false)) and not g:
			continue
		var md: Dictionary = e.get("modulo", {})
		if md.is_empty():
			continue
		var sent := float(md.get("sentido", 1.0))
		for i in int(md["n"]):
			var th := float(md["t"]) + sent * 22.5 * i
			var y := float(md["y"]) + float(md["sobe"]) * i
			# r38b (arte, adendo 2): com os patamares da arte, as espirais "prontas" sem mureta
			var com_mureta := _tem_peca(str(md["nome"]) + "_mureta") and not _tem_peca("escada_patamar_s1_topo")
			var nome_m := str(md["nome"]) + ("_mureta" if com_mureta else "")
			_peca_torre(nome_m, Vector3(0, y, 0), -th, Vector3(1, 1, sent))
			if float(md["y"]) < 0.1 and _tem_peca("escada_enchimento"):
				# r23: o trecho que sai do térreo fecha o vão até o chão (blocos de 0,8 m embaixo de cada módulo)
				var yb := y - 0.8
				while yb > -0.79:
					_peca_torre("escada_enchimento", Vector3(0, yb, 0), -th, Vector3(1, 1, sent))
					yb -= 0.8
	# r38b (arte, adendo 2): os patamares das juntas das espirais (altura e ângulo já na peça; sem colisão própria)
	for nome_p: String in ["escada_patamar_s1_topo", "escada_patamar_s2_base", "escada_patamar_s2s3", "escada_patamar_s3_topo"]:
		if _tem_peca(nome_p):
			_peca_torre(nome_p, Vector3.ZERO, 0.0)
	if g:
		# r38 (D086): o telescópio novo (tubo sobe 38° para +X) é obstáculo e aponta para a lua: a lua está no azimute
		# oposto à luz da noite (giro −60°, elevação ~55°)
		var tel_nome := "jardim/telescopio" if ResourceLoader.exists(DIR_TORRE + "jardim/telescopio.glb") else "meshy/telescopio"
		var tel := _glb(DIR_TORRE + tel_nome + ".glb")
		add_child(tel)
		tel.position = Vector3(1.6, 8.0, -0.95)
		tel.rotation_degrees.y = -60.0 if tel_nome == "jardim/telescopio" else 30.0
		var stel := StaticBody3D.new()
		var ctel := CollisionShape3D.new()
		var cil := CylinderShape3D.new()
		cil.radius = 0.65
		cil.height = 1.3
		ctel.shape = cil
		stel.add_child(ctel)
		add_child(stel)
		stel.position = Vector3(1.6, 8.65, -0.95)
		# r38 (D085): o teto pontudo sobre 6 colunas (a planta do G vale para os 3 tamanhos, CR-11)
		if _tem_peca("teto_cone_colunas") and _tem_peca("teto_cone"):
			_peca_torre("teto_cone_colunas", Vector3(0, 8.0, 0), 0.0)
			_peca_torre("teto_cone", Vector3(0, 12.45, 0), 0.0)
		# plantas mágicas nos canteiros (Meshy: a, c, d; Forge: b e e)
		var plantas := ["meshy/planta_a", "jardim/planta_b", "meshy/planta_c", "meshy/planta_d", "jardim/planta_e"]
		var j := 0
		for ct: Dictionary in canteiros:
			var fx: Array = ct["faixa"]
			for q: float in [0.3, 0.7]:
				var tq := lerpf(float(fx[0]), float(fx[1]), q)
				var pl := _peca_torre(str(plantas[j % plantas.size()]), jardim_xf * _pol(4.05, tq, 8.0), -tq)   # r23: no pátio, se o jardim desceu
				pl.rotation.y += jardim_xf.basis.get_euler().y
				j += 1


## Terraço (8 m): parapeito, telescópio, boca do poço, calha de descida e o Relógio de Flores (4 canteiros).
## r38 (D087, torre-r4 §5): o disco no lugar da boca da calha, o anel de luz embaixo e o anel de pouso no pátio.
func _disco_montar() -> void:
	disco = _peca_torre("disco_magico", calha_boca + Vector3(0, 0.03, 0), 0.0)
	disco_estado("aceso")
	disco_anel = MeshInstance3D.new()
	var q := QuadMesh.new()
	q.size = Vector2(1.3, 1.3)
	q.orientation = PlaneMesh.FACE_Y
	disco_anel.mesh = q
	var m := StandardMaterial3D.new()
	# r39: o anel novo da arte é opaco ou vazio: sombreado, com o brilho vindo da própria textura (sem sombreamento
	# ele virava um disco branco de 1,3 m por cima da peça)
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	if ResourceLoader.exists(DIR_TORRE + "disco_anel_luz.png"):
		m.albedo_texture = load(DIR_TORRE + "disco_anel_luz.png")
		m.emission_texture = m.albedo_texture
	m.emission_enabled = true
	m.emission = Color(1.0, 0.8, 0.45)
	m.emission_energy_multiplier = 0.55   # r39: o anel novo da arte é opaco; com 1,5 virava uma mancha branca
	disco_anel.material_override = m
	var cr := disco.find_child("cristal", true, false) as MeshInstance3D
	if cr:
		_emissivo_leve(cr, 0.6)
	var lz := OmniLight3D.new()   # r39: o disco aceso ilumina o chão em volta (lê de longe no terraço escuro)
	lz.light_color = Color(1.0, 0.82, 0.5)
	lz.light_energy = 0.35
	lz.omni_range = 2.8
	lz.shadow_enabled = false
	disco.add_child(lz)
	lz.position = Vector3(0, 0.5, 0)
	disco_anel.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	disco.add_child(disco_anel)
	disco_anel.position = Vector3(0, -0.03, 0)
	if _tem_peca("disco_pouso"):
		_peca_torre("disco_pouso", calha_saida + Vector3(0, -0.01, 0), 0.0)


## Estados do disco (nós irmãos da arte): "apagado", "aceso" ou "nao" (runas vermelhas: quem carrega o artefato).
func disco_estado(qual: String) -> void:
	if disco == null:
		return
	for par: Array in [["estado_apagado", "apagado"], ["estado_aceso", "aceso"], ["runa_nao", "nao"]]:
		var n := disco.find_child(str(par[0]), true, false) as Node3D
		if n:
			n.visible = str(par[1]) == qual
			if str(par[1]) == qual and qual != "apagado" and not n.has_meta("brilho"):
				# r39: as runas acesas (e as vermelhas do "não") liam fraco à noite: 3,0 (era 0,9 só nas acesas)
				n.set_meta("brilho", true)
				for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
					_emissivo_leve(mi as MeshInstance3D, 0.7)
	if disco_anel:
		disco_anel.visible = qual != "apagado"


func _terraco() -> void:
	var y := 8.0
	var i_ter := get_child_count()
	_laje(y, PEDRA_T.darkened(0.25), func(x: float, z: float) -> bool:
		var r := Vector2(x, z).length()
		var t := fposmod(rad_to_deg(atan2(z, x)), 360.0)
		if r > 4.45 or r < 1.35:
			return false
		return not (r > 3.3 and t >= 144.5 and t <= 206.0))   # r21: a 2ª espiral chega em θ 146   # a rampa termina rente à 1ª faixa de piso depois de 0°   # o vão da 2ª espiral vai até 4° (o patamar de chegada cobre a emenda)
	_arco(1.35, 0.0, 360.0, y, 0.9, PEDRA_T.lightened(0.2), 0.2)
	if _tem_peca("laje_terraco_vao") and _tem_peca("disco_magico"):
		_arco(R_TORRE + 0.05, 89.8, 432.6, y, 1.0, PEDRA_T)   # r38 (D087): o vão de 72,6° a 89,8° para o disco sair
	else:
		_arco(R_TORRE + 0.05, 0.0, 360.0, y, 1.0, PEDRA_T)
	_arco(3.2, 154.0, 206.0, y, 1.0, MADEIRA_T)   # borda do vão da 2ª espiral
	if _arte_t and _tem_peca("laje_terraco"):
		_esconder_malhas(i_ter, get_child_count())
	if not _arte_t:   # r23 (D5): com o telescópio do Meshy, as caixas de greybox somem (antes ficavam as duas)
		_caixa_visivel(Vector3(0.25, 1.3, 0.25), Vector3(1.6, y + 0.65, -0.95), LATAO, false)   # telescópio (sem colisão: o anel de dentro fica livre)
		_caixa_visivel(Vector3(0.22, 0.22, 1.3), Vector3(1.6, y + 1.45, -0.55), LATAO.lightened(0.2), false)
	# calha (só desce): boca no anel de dentro, oeste; sai lá embaixo, ao lado da porta
	calha_boca = Vector3(-2.1, y, 0.0)   # r39b: em r 1,8 o disco (Ø 1,2) entrava 25 cm no parapeito do poço; em 2,1 a borda fica em 1,5, fora da guia rebaixada (r ≤ 1,48)
	calha_saida = Vector3(0.9, 0.0, 5.8)
	if _arte_t and _tem_peca("disco_magico"):
		_disco_montar()
	else:
		_caixa_visivel(Vector3(0.9, 0.05, 0.9), calha_boca + Vector3(0, 0.03, 0), Color(0.15, 0.12, 0.3), false)
		_caixa_visivel(Vector3(1.0, 0.6, 0.08), calha_boca + Vector3(0, 0.3, -0.5), LATAO.darkened(0.3), false)
	var i_jardim := get_child_count()   # r23 (D048): o jardim é montado aqui e depois descido para o pátio
	# jardim: corredor de chegada da espiral em θ 0; divisórias em 90/180/270; sebe de dentro em r 2,25 com 4 passagens
	var sebe_cor := Color(0.16, 0.36, 0.26)
	for t: float in [56.0, 236.0, 326.0]:
		var p0 := _pol(2.6, t, y)
		var p1 := _pol(4.45, t, y)
		_caixa_visivel(Vector3(p0.distance_to(p1), 1.15, 0.3), (p0 + p1) * 0.5 + Vector3(0, 0.575, 0), sebe_cor)
	var tc := 146.0   # r21: corredor de chegada da espiral, radial em θ 146
	var rad := _pol(1.0, tc)
	var tgc := Vector3(-rad.z, 0, rad.x)
	for sz: float in [-0.65, 0.65]:   # largura constante de 1,3 m
		var x1 := 3.45 if sz > 0.0 else 4.45   # o lado da espiral para antes da faixa dela (ela chega por baixo)
		var cxz := rad * ((2.6 + x1) * 0.5) + tgc * sz + Vector3(0, y + 0.575, 0)
		var sbx := caixa_colisao(Vector3(x1 - 2.6, 1.15, 0.3), cxz, -tc)
		var mx := MeshInstance3D.new()
		var bx := BoxMesh.new()
		bx.size = Vector3(x1 - 2.6, 1.15, 0.3)
		mx.mesh = bx
		var mmx := StandardMaterial3D.new()
		mmx.albedo_color = sebe_cor
		mx.material_override = mmx
		mx.transform = sbx.transform
		add_child(mx)
	var meios := [195.0, 281.0, 371.0, 97.0]   # r21: ordem horária a partir do corredor (θ 146)
	var faixas := [[161.0, 236.0], [236.0, 326.0], [326.0, 416.0], [56.0, 131.0]]
	for k in 4:
		var fx: Array = faixas[k]
		var meio: float = meios[k]
		# sebe de dentro, com a passagem de 1 m no meio
		_arco(2.6, float(fx[0]), meio - 11.0, y, 1.15, sebe_cor, 0.3)
		_arco(2.6, meio + 11.0, float(fx[1]), y, 1.15, sebe_cor, 0.3)
		var pas := _pol(2.6, meio, y)
		var sb := caixa_colisao(Vector3(1.05, 1.15, 0.3), pas + Vector3(0, 0.575, 0), -meio + 90.0)
		sb.collision_layer = 0   # aberta: a sebe sobe quando o canteiro dorme
		var sv := MeshInstance3D.new()
		var bsv := BoxMesh.new()
		bsv.size = Vector3(1.05, 1.15, 0.3)
		sv.mesh = bsv
		var msv := StandardMaterial3D.new()
		msv.albedo_color = sebe_cor.lightened(0.15)
		sv.material_override = msv
		sv.transform = sb.transform
		sv.position.y = y - 0.6   # baixada (aberta)
		add_child(sv)
		# folhas que fecham sobre o canteiro e as flores (pétalas dobram 3 s antes)
		var folhas := Node3D.new()
		add_child(folhas)
		var flores: Array = []
		for j in 5:
			var tj := lerpf(float(fx[0]) + 10.0, float(fx[1]) - 10.0, (j + 0.5) / 5.0)
			var rj := 3.0 + 0.9 * float(j % 2)
			var nome_fl := "jardim/flor_magenta" if j % 2 == 0 else "jardim/flor_ciano"
			if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_TORRE + nome_fl + ".glb"):
				# r34 (T3, arte placeholder): a flor da arte (caule, folhas, corola); o nó "petalas" é o que fecha
				var fg := _glb(DIR_TORRE + nome_fl + ".glb")
				add_child(fg)
				fg.position = _pol(rj, tj, y)
				fg.rotation.y = float(j) * 1.7
				var pt := fg.find_child("petalas", true, false) as Node3D
				for mi_f: Node in fg.find_children("*", "MeshInstance3D", true, false):
					_emissivo_leve(mi_f as MeshInstance3D, 0.35)   # de longe o canteiro acordado ainda lê (r38: 0,6 estourava a textura nova)
				var dorm := DIR_TORRE + nome_fl + "_dormindo.glb"
				if ResourceLoader.exists(dorm):
					# r38 (D085, "flores bugadas"): dormir troca a planta pela do botão fechado (não encolhe a corola)
					var fd := _glb(dorm)
					add_child(fd)
					fd.transform = fg.transform
					fd.visible = false
					for mi_d: Node in fd.find_children("*", "MeshInstance3D", true, false):
						_emissivo_leve(mi_d as MeshInstance3D, 0.2)
					fg.set_meta("dormindo", fd)
					flores.append(fg)
				else:
					flores.append(pt if pt else fg)
			else:
				var fl := MeshInstance3D.new()
				var bf := BoxMesh.new()
				bf.size = Vector3(0.22, 0.05, 0.22)
				fl.mesh = bf
				var mfl := StandardMaterial3D.new()
				var cfl := Color(0.95, 0.3, 0.85) if j % 2 == 0 else Color(0.3, 0.95, 0.95)
				mfl.albedo_color = cfl
				mfl.emission_enabled = true
				mfl.emission = cfl
				mfl.emission_energy_multiplier = 1.2
				fl.material_override = mfl
				fl.position = _pol(rj, tj, y + 0.45)
				add_child(fl)
				var caule := MeshInstance3D.new()
				var bc := BoxMesh.new()
				bc.size = Vector3(0.04, 0.45, 0.04)
				caule.mesh = bc
				caule.material_override = mmx_cor(Color(0.2, 0.5, 0.3))
				caule.position = _pol(rj, tj, y + 0.22)
				add_child(caule)
				flores.append(fl)
			var folha := MeshInstance3D.new()
			var bfo := BoxMesh.new()
			bfo.size = Vector3(0.9, 0.5, 0.9)
			folha.mesh = bfo
			folha.material_override = mmx_cor(Color(0.12, 0.3, 0.2, 0.85))
			folha.position = _pol(rj, tj, y + 0.25)
			folhas.add_child(folha)
		folhas.visible = false
		var sino := AudioStreamPlayer3D.new()
		sino.position = pas + Vector3(0, 1.0, 0)
		sino.max_distance = 14.0
		sino.unit_size = 3.0
		if Som.sons.has("sino"):
			sino.stream = Som.sons["sino"]
		add_child(sino)
		canteiros.append({"ang": meio, "faixa": fx, "passagem": pas, "sebe": sb, "sebe_vis": sv, "folhas": folhas, "flores": flores, "sino": sino})
	# ponteiro do relógio no chão, junto do poço
	ponteiro = MeshInstance3D.new()
	var bp := BoxMesh.new()
	bp.size = Vector3(0.7, 0.04, 0.12)
	ponteiro.mesh = bp
	var mp := StandardMaterial3D.new()
	mp.albedo_color = LATAO
	mp.emission_enabled = true
	mp.emission = Color(1.0, 0.8, 0.4)
	mp.emission_energy_multiplier = 0.2
	ponteiro.material_override = mp
	ponteiro.position = Vector3(0, y + 0.03, 0)
	add_child(ponteiro)
	# vaga-lumes
	var vl := CPUParticles3D.new()
	vl.amount = 30
	vl.lifetime = 6.0
	vl.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	vl.emission_box_extents = Vector3(4.0, 0.6, 4.0)
	vl.gravity = Vector3.ZERO
	vl.initial_velocity_min = 0.05
	vl.initial_velocity_max = 0.2
	vl.spread = 180.0
	var qv := QuadMesh.new()
	qv.size = Vector2(0.06, 0.06)
	var mv := StandardMaterial3D.new()
	mv.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mv.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mv.albedo_color = Color(0.85, 1.0, 0.5)
	mv.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mv.distance_fade_mode = BaseMaterial3D.DISTANCE_FADE_PIXEL_ALPHA   # r23 (D7): perto da câmera o vaga-lume some (antes virava um bloco de 60 px)
	mv.distance_fade_min_distance = 1.2
	mv.distance_fade_max_distance = 2.5
	qv.material = mv
	vl.mesh = qv
	vl.position = Vector3(0, y + 1.0, 0)
	add_child(vl)
	_mover_jardim(i_jardim)
	_observatorio(y)


## r23 (D048): o Relógio de Flores desce para o pátio murado ao pé da torre. O jardim é o mesmo (montado em volta
## do poço, a 8 m); um pivô o leva para o centro do pátio e o gira (o corredor de chegada olha para a porta).
var jardim_xf := Transform3D.IDENTITY
var jardim_centro := Vector3.ZERO


func _mover_jardim(i0: int) -> void:
	var jd: Dictionary = cen.get("jardim", {})
	if jd.is_empty():
		jardim_centro = Vector3(0, 8.0, 0)
		return
	var nos: Array = []
	for k in range(i0, get_child_count()):
		nos.append(get_child(k))
	var piv := Node3D.new()
	piv.name = "jardim"
	add_child(piv)
	piv.position = Cenario.v3(jd["pivo"])
	piv.rotation_degrees.y = -float(jd["rot"])
	for n: Node in nos:
		n.reparent(piv, false)
	jardim_xf = piv.transform
	jardim_centro = jardim_xf * Vector3(0, 8.0, 0)
	if _tem_peca("patio_canteiros") and _tem_peca("patio_sebes"):
		# r23: canteiros e sebes da arte (modelados em volta do centro, no referencial do jardim); o greybox das sebes some
		for k in range(piv.get_child_count()):
			var c := piv.get_child(k)
			if c is MeshInstance3D and (c as MeshInstance3D).material_override is StandardMaterial3D:
				var cor := ((c as MeshInstance3D).material_override as StandardMaterial3D).albedo_color
				if cor.is_equal_approx(Color(0.16, 0.36, 0.26)):
					(c as MeshInstance3D).visible = false
		for nome_j: String in ["patio_canteiros", "patio_sebes"]:
			var pj := _glb(DIR_TORRE + nome_j + ".glb")
			piv.add_child(pj)
			pj.position = Vector3(0, 8.0, 0)
		if _tem_peca("relogio_sol"):
			var rs := _glb(DIR_TORRE + "relogio_sol.glb")
			piv.add_child(rs)
			rs.position = Vector3(0, 8.0, 0)
			if ponteiro:
				ponteiro.position.y = 8.16
		if _tem_peca("patio_sebe_portao"):
			for ct: Dictionary in canteiros:
				var sv: MeshInstance3D = ct["sebe_vis"]
				sv.mesh = null
				var po := _glb(DIR_TORRE + "patio_sebe_portao.glb")
				sv.add_child(po)
				po.position = Vector3(0, -0.575, 0)
	for ct: Dictionary in canteiros:
		ct["passagem"] = jardim_xf * (ct["passagem"] as Vector3)


## r23 (D048): o alto da torre vira o Observatório (greybox): telescópio, mesa de cartas estelares, astrolábio.
func _observatorio(y: float) -> void:
	var mesa := _pol(3.0, 30.0, y)
	caixa_colisao(Vector3(1.2, 0.8, 0.7), mesa + Vector3(0, 0.4, 0), -30.0 + 90.0)
	var ast := _pol(2.9, 300.0, y)
	caixa_colisao(Vector3(0.5, 1.2, 0.5), ast + Vector3(0, 0.6, 0))
	if _tem_peca("mesa_cartas") and _tem_peca("astrolabio"):
		# r23 (D048): o Observatório da arte: mesa de cartas, suporte de lentes e astrolábio
		_peca_torre("mesa_cartas", mesa, -30.0 + 90.0)
		_peca_torre("astrolabio", ast + Vector3(0, 0.6, 0), 0.0)
		if _tem_peca("suporte_lentes"):
			_peca_torre("suporte_lentes", _pol(3.0, 60.0, y), -60.0 + 90.0)
		var pe_a := MeshInstance3D.new()
		var bp := BoxMesh.new()
		bp.size = Vector3(0.4, 0.6, 0.4)
		pe_a.mesh = bp
		pe_a.material_override = mmx_cor(PEDRA_T.lightened(0.1))
		pe_a.position = ast + Vector3(0, 0.3, 0)
		add_child(pe_a)
		return
	_caixa_visivel(Vector3(1.2, 0.05, 0.7), mesa + Vector3(0, 0.8, 0), Color(0.18, 0.2, 0.42), false)   # tampo de cartas (azul-noite)
	_caixa_visivel(Vector3(1.1, 0.75, 0.6), mesa + Vector3(0, 0.38, 0), MADEIRA_T.darkened(0.2), false)
	_caixa_visivel(Vector3(0.12, 0.9, 0.12), ast + Vector3(0, 0.45, 0), LATAO.darkened(0.2), false)
	for k in 3:
		var aro := MeshInstance3D.new()
		var tm := TorusMesh.new()
		tm.inner_radius = 0.26
		tm.outer_radius = 0.3
		aro.mesh = tm
		aro.material_override = mmx_cor(LATAO)
		aro.position = ast + Vector3(0, 1.05, 0)
		aro.rotation_degrees = Vector3(90.0 * float(k == 1), 60.0 * k, 90.0 * float(k == 2))
		add_child(aro)


## r34: emissivo leve com a própria textura (a flor do jardim da Torre lê de longe à noite).
func _emissivo_leve(mi: MeshInstance3D, energia: float) -> void:
	if mi == null or mi.mesh == null:
		return
	for i in mi.mesh.get_surface_count():
		var mat := mi.mesh.surface_get_material(i)
		if mat is StandardMaterial3D:
			var c := (mat as StandardMaterial3D).duplicate() as StandardMaterial3D
			c.emission_enabled = true
			c.emission = Color(1, 1, 1)
			c.emission_texture = c.albedo_texture
			c.emission_energy_multiplier = energia
			mi.set_surface_override_material(i, c)


func mmx_cor(c: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	if c.a < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	return m


## O canteiro k dorme (ou acorda): folhas fecham sobre as provas; a sebe sobe (quem chama espera o jogador sair).
func canteiro_sebe(k: int, fechada: bool) -> void:
	var ct: Dictionary = canteiros[k]
	(ct["sebe"] as StaticBody3D).collision_layer = 1 if fechada else 0
	var sv: Node3D = ct["sebe_vis"]
	var tw := create_tween()
	tw.tween_property(sv, "position:y", 8.0 + 0.575 if fechada else 8.0 - 0.6, 0.6)   # (local ao pivô do jardim)


func canteiro_folhas(k: int, fechada: bool) -> void:
	(canteiros[k]["folhas"] as Node3D).visible = fechada


func canteiro_aviso(k: int, on: bool) -> void:
	for fl: Node3D in canteiros[k]["flores"]:
		if fl.has_meta("dormindo"):
			fl.visible = not on
			(fl.get_meta("dormindo") as Node3D).visible = on
			continue
		var tw := create_tween()
		tw.tween_property(fl, "scale", Vector3(0.35, 1.0, 0.35) if on else Vector3.ONE, 0.5)
	if on:
		var sn: AudioStreamPlayer3D = canteiros[k]["sino"]
		if sn.stream:
			sn.play()
	if ponteiro:
		ponteiro.rotation.y = -deg_to_rad(float(canteiros[k]["ang"]))
		ponteiro.position = Vector3(0, ponteiro.position.y, 0) + _pol(1.75, float(canteiros[k]["ang"]))
		(ponteiro.material_override as StandardMaterial3D).emission_energy_multiplier = 2.5 if on else 0.2


## A estante-selo gira à vista e abre a escadinha.
func abrir_atalho() -> void:
	if atalho_aberto or _estante_selo == null:
		return
	atalho_aberto = true
	var tw := create_tween()
	tw.tween_property(_estante_selo, "rotation_degrees:y", _estante_selo.rotation_degrees.y + 90.0, 1.2)
	if _estante_selo_col:
		_estante_selo_col.collision_layer = 0
	for sb: StaticBody3D in _escadinha_col:
		sb.collision_layer = 32


## r23 (D048): o pátio-jardim murado ao pé da torre (greybox): chão de terra e pedra, muro de 2,2 m.
func _patio_torre() -> void:
	var r: Rect2 = cen["salas"]["patio"]["rect"]
	var c := r.get_center()
	var i_pc := get_child_count()
	_caixa_visivel(Vector3(r.size.x, 0.2, r.size.y), Vector3(c.x, -0.1, c.y), Color(0.24, 0.2, 0.16))   # terra
	_arte_t = _arte_torre_ok()
	if _tem_peca("patio_chao"):
		_esconder_malhas(i_pc, get_child_count())
		var pch := _peca_torre("patio_chao", Vector3.ZERO, 0.0)
		if pch:
			pch.position.y -= 0.002   # r38b (z-fighting): na soleira (z 4,9) o chão do pátio e o piso do térreo brigavam no mesmo plano
	var muro := PEDRA_T.darkened(0.2)
	var i_mu := get_child_count()
	_caixa_visivel(Vector3(0.3, 2.2, r.size.y), Vector3(r.position.x - 0.15, 1.1, c.y), muro)
	_caixa_visivel(Vector3(0.3, 2.2, r.size.y), Vector3(r.end.x + 0.15, 1.1, c.y), muro)
	_caixa_visivel(Vector3(r.size.x + 0.6, 2.2, 0.3), Vector3(c.x, 1.1, r.end.y + 0.15), muro)
	for lado: float in [-1.0, 1.0]:   # a frente encosta na torre; a porta da biblioteca abre aqui
		var x0 := 0.75 * lado
		var x1 := r.end.x * lado if lado > 0 else r.position.x
		_caixa_visivel(Vector3(absf(x1 - x0), 2.2, 0.3), Vector3((x0 + x1) * 0.5, 1.1, r.position.y - 0.15), muro)
	if _tem_peca("muro_patio_2m"):
		# r34 (T2, arte placeholder): o muro de cantaria com hera nas 5 caixas (a colisão continua a delas)
		_esconder_malhas(i_mu, get_child_count())
		for k in 6:
			_peca_torre("muro_patio_2m", Vector3(r.position.x - 0.15, 0, 5.75 + 1.9 * k), 90.0, Vector3(0.95, 1, 1))
			_peca_torre("muro_patio_2m", Vector3(r.end.x + 0.15, 0, 5.75 + 1.9 * k), -90.0, Vector3(0.95, 1, 1))
		for k2 in 5:
			_peca_torre("muro_patio_2m", Vector3(-4.4 + 2.2 * k2, 0, r.end.y + 0.15), 0.0, Vector3(1.1, 1, 1))
		for xf: float in [-4.09, -1.86, 1.86, 4.09]:
			_peca_torre("muro_patio_2m", Vector3(xf, 0, r.position.y - 0.15), 180.0, Vector3(1.11, 1, 1))
	var campo := MeshInstance3D.new()
	var pc := PlaneMesh.new()
	pc.size = Vector2(80, 80)
	campo.mesh = pc
	campo.material_override = mmx_cor(Color(0.08, 0.1, 0.14))
	campo.position = Vector3(0, -0.15, 0)
	add_child(campo)
	_fundo_torre(campo)


func _fora_torre() -> void:
	var i_fl := get_child_count()
	_caixa_visivel(Vector3(5.0, 0.2, 5.0), Vector3(0, -0.1, 6.8), Color(0.2, 0.22, 0.26))
	if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_MODELOS + "torre/fundo/chao_noite.png"):
		# r35 (D4): a laje lisa sob a carroça vira o mesmo chão de relva e pedra do campo, 1 cm acima
		_esconder_malhas(i_fl, get_child_count())
		var lj := MeshInstance3D.new()
		var pj := PlaneMesh.new()
		pj.size = Vector2(5.0, 5.0)
		lj.mesh = pj
		var mj := StandardMaterial3D.new()
		mj.albedo_texture = load(DIR_MODELOS + "torre/fundo/chao_noite.png")
		mj.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
		mj.texture_repeat = true
		mj.uv1_scale = Vector3(5.0 / 8.0, 5.0 / 8.0, 1)
		mj.roughness = 1.0
		lj.material_override = mj
		lj.position = Vector3(0, 0.001, 6.8)   # r37 (teste assentar): a 5 mm o que caía deitado afundava nele
		add_child(lj)
	caixa_colisao(Vector3(0.2, 3.0, 5.0), Vector3(-2.5, 1.5, 6.8))
	caixa_colisao(Vector3(0.2, 3.0, 5.0), Vector3(2.5, 1.5, 6.8))
	caixa_colisao(Vector3(5.0, 3.0, 0.2), Vector3(0, 1.5, 9.3))
	var campo := MeshInstance3D.new()
	var pc := PlaneMesh.new()
	pc.size = Vector2(80, 80)
	campo.mesh = pc
	campo.material_override = mmx_cor(Color(0.08, 0.1, 0.14))
	campo.position = Vector3(0, -0.15, 0)
	add_child(campo)
	_fundo_torre(campo)


## r34 (D071, arte placeholder): o chão de relva e pedra de noite e o anel de cartões (floresta, penhasco, serra).
func _fundo_torre(campo: MeshInstance3D) -> void:
	if not bool(Feel.FEEL.get("arte_noct", false)):
		return
	var dirf := DIR_MODELOS + "torre/fundo/"
	if ResourceLoader.exists(dirf + "chao_noite.png"):
		var m := StandardMaterial3D.new()
		m.albedo_texture = load(dirf + "chao_noite.png")
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
		m.texture_repeat = true
		m.uv1_scale = Vector3(10, 10, 1)
		m.roughness = 1.0
		campo.material_override = m
	_anel_cartoes(dirf + "floresta_noite.png", 64.0, 16.0, 42.0, 0.0, 5, Vector2.ZERO)
	_anel_cartoes(dirf + "penhasco_noite.png", 128.0, 40.0, 90.0, -4.0, 6, Vector2.ZERO)
	_anel_cartoes(dirf + "serra_noite.png", 512.0, 96.0, 320.0, -10.0, 5, Vector2.ZERO)


## r34 (D071, arte placeholder): o horizonte do Moinho em cartões (trigal, arvoredo, colinas) e o rio que continua
## o riacho deitado além das margens.
func _fundo_moinho(z0: float, z1: float) -> void:
	if not bool(Feel.FEEL.get("arte_noct", false)):
		return
	var dirf := DIR_MODELOS + "moinho/fundo/"
	var cc := Vector2(0, (z0 + z1) * 0.5)
	_anel_cartoes(dirf + "campo_trigal.png", 32.0, 3.0, 24.0, 0.0, 6, cc)
	_anel_cartoes(dirf + "arvoredo.png", 64.0, 12.0, 50.0, 0.0, 6, cc)
	_anel_cartoes(dirf + "colinas_longe.png", 256.0, 48.0, 140.0, -6.0, 5, cc)
	var ter: Dictionary = (cen["salas"] as Dictionary).get("terreiro", {})
	var ri: Dictionary = ter.get("riacho", {})
	if ri.is_empty() or not ResourceLoader.exists(dirf + "rio_longe.png"):
		return
	var zr := float(ri.get("z", 4.3))
	var xr: Array = ri.get("x", [-16, 16])
	for lado: float in [-1.0, 1.0]:
		var mi := MeshInstance3D.new()
		var pm := PlaneMesh.new()
		pm.size = Vector2(64, 8)
		mi.mesh = pm
		var m := StandardMaterial3D.new()
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		m.alpha_scissor_threshold = 0.5
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
		m.albedo_texture = load(dirf + "rio_longe.png")
		m.roughness = 0.6
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var xb := float(xr[1]) if lado > 0 else float(xr[0])
		mi.position = Vector3(xb + lado * 32.0, 0.01, zr)
		if lado < 0:
			mi.rotation.y = PI
		mi.name = "rio_longe"
		add_child(mi)


## r34 (D071): um anel de n cartões (sem luz, recorte de alpha, nearest) de largura w e altura h, a "dist" metros do
## centro, virados para dentro, com a base em y0; o U começa em outro ponto em cada cartão para não repetir.
func _anel_cartoes(cam: String, w: float, h: float, dist: float, y0: float, n: int, centro: Vector2) -> void:
	if not ResourceLoader.exists(cam):
		return
	var tex: Texture2D = load(cam)
	for k in n:
		var ang := TAU * float(k) / float(n)
		var mi := MeshInstance3D.new()
		var q := QuadMesh.new()
		q.size = Vector2(w, h)
		q.center_offset = Vector3(0, h * 0.5, 0)
		mi.mesh = q
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		m.alpha_scissor_threshold = 0.5
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		m.texture_repeat = true
		m.uv1_offset = Vector3(0.37 * k, 0, 0)
		m.albedo_texture = tex
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.name = "cartao_" + cam.get_file().get_basename()
		add_child(mi, true)   # r42: nome legível (cartao_x2…); sem isso os repetidos viravam @MeshInstance3D@N e a noite não os achava
		# a corda do polígono regular fica a "dist" do centro; o cartão cobre a corda (w ≥ 2·dist·tan(π/n) idealmente)
		mi.position = Vector3(centro.x + sin(ang) * dist, y0, centro.y + cos(ang) * dist)
		mi.rotation.y = ang + PI   # a frente (+Z do quad) para o centro


## Noite: lua fria, poucas luzes reais (atanor, 1 por andar), velas emissivas.
func _luz_noite(g: bool) -> void:
	var lua := DirectionalLight3D.new()
	lua.light_color = Color(0.72, 0.8, 1.0)
	lua.light_energy = 0.45 if g else 0.25
	lua.shadow_enabled = true
	lua.rotation_degrees = Vector3(-55, 30, 0)
	add_child(lua)
	for y: float in [1.8, 4.8]:
		var o := OmniLight3D.new()
		o.light_color = Color(0.6, 0.62, 1.0)
		o.light_energy = 0.9
		o.omni_range = 7.0
		o.position = Vector3(0, y + 1.0, 2.6 if y < 3.0 else -2.6)
		add_child(o)
	for k in 10:
		var vel := MeshInstance3D.new()
		var bv := BoxMesh.new()
		bv.size = Vector3(0.06, 0.18, 0.06)
		vel.mesh = bv
		var mv := StandardMaterial3D.new()
		mv.albedo_color = Color(1.0, 0.8, 0.45)
		mv.emission_enabled = true
		mv.emission = Color(1.0, 0.7, 0.35)
		mv.emission_energy_multiplier = 3.0
		vel.material_override = mv
		vel.position = _pol(4.25, 18.0 + 36.0 * k, 1.4 if k % 2 == 0 else 3.4)
		add_child(vel)


# ---------- r15 (lote 5 da Noct): vista das janelas e o anel da vila em volta do quintal ----------
## Cartão pintado atrás de cada janela (sem luz: a pintura já é a luz do fim de tarde).
func _janelas() -> void:
	if not bool(Feel.FEEL.get("arte_noct", false)):
		return
	for sid: String in cen["ordem"]:
		for j: Dictionary in (cen["salas"][sid] as Dictionary).get("janelas", []):
			var cam := DIR_MODELOS + str(j["glb"]) + ".glb"
			if not ResourceLoader.exists(cam):
				continue
			var n := _glb(cam)
			add_child(n)
			n.position = Cenario.v3(j["pos"])
			var r: Array = j.get("rot", [0, 0, 0])
			n.rotation_degrees = Vector3(float(r[0]), float(r[1]), float(r[2]))
			_sem_luz(n)


func _sem_luz(n: Node) -> void:
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		for i in m.mesh.get_surface_count():
			var mt := m.get_surface_override_material(i)
			if mt is BaseMaterial3D:
				mt = (mt as BaseMaterial3D).duplicate()   # r39g: o material da peça é compartilhado (cache do _nearest)
				(mt as BaseMaterial3D).shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
				m.set_surface_override_material(i, mt)
		m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


## O anel da vila (muro da rua, casas, árvores, morro com o moinho, campo): só no tamanho que tem "fundo".
## r38 (D079, arte da Forja): módulo de fundo repetido em grade (pivô no canto de baixo, cresce para +X e +Z),
## um MultiMeshInstance3D por malha do GLB (1 draw call por malha). {glb, x: [x0, x1], z: [z0, z1], passo, giros}
func _fundo_grade(gd: Dictionary) -> void:
	if Jogo.lab.has("sem-fundo-grade"):
		return   # r39e: lab, isola o custo da fazenda na medida de desempenho
	var cam := DIR_MODELOS + str(gd["glb"]) + ".glb"
	if not ResourceLoader.exists(cam):
		return
	var modelo := _glb(cam)
	add_child(modelo)
	var passo := float(gd.get("passo", 4.0))
	var xs: Array = gd["x"]
	var zs: Array = gd["z"]
	var pos: Array = []
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(str(gd["glb"]) + str(xs) + str(zs))
	var x := float(xs[0])
	while x < float(xs[1]) - 0.01:
		var z := float(zs[0])
		while z < float(zs[1]) - 0.01:
			# giro de 0 ou 180 (em volta do centro do módulo), para a fileira não repetir igual
			var gira := bool(gd.get("giros", true)) and rng.randf() < 0.5
			var t := Transform3D(Basis.IDENTITY, Vector3(x, 0, z))
			if gira:
				t = Transform3D(Basis(Vector3.UP, PI), Vector3(x + passo, 0, z + passo))
			pos.append(t)
			z += passo
		x += passo
	for c: Node in modelo.find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		if mi.mesh == null:
			continue
		var base := modelo.global_transform.affine_inverse() * mi.global_transform
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = mi.mesh
		mm.instance_count = pos.size()
		var xfs: Array = []
		for i in pos.size():
			var ti: Transform3D = (pos[i] as Transform3D) * base
			mm.set_instance_transform(i, ti)
			xfs.append(ti)
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = mm
		mmi.name = "grade_" + str(gd["glb"]).get_file()
		mmi.set_meta("xfs", xfs)
		mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if mi.get_surface_override_material_count() > 0 and mi.get_surface_override_material(0):
			mmi.material_override = mi.get_surface_override_material(0)
		add_child(mmi)
	modelo.queue_free()


func _fundo() -> void:
	var f: Dictionary = cen.get("fundo", {})
	if f.is_empty() or not bool(Feel.FEEL.get("arte_noct", false)):
		return
	for gd: Dictionary in f.get("grades", []):
		_fundo_grade(gd)   # r38 (D079): o trigal em módulos de 4 m num MultiMesh por malha
	for p: Dictionary in f.get("pecas", []):
		var cam := DIR_MODELOS + str(p["glb"]) + ".glb"
		if not ResourceLoader.exists(cam):
			continue
		var n := _glb(cam)
		add_child(n)
		n.position = Cenario.v3(p["pos"])
		var r: Array = p.get("rot", [0, 0, 0])
		n.rotation_degrees = Vector3(float(r[0]), float(r[1]), float(r[2]))
		n.set_meta("sem_deco", true)   # r38: o anel do fundo (vila, colinas) fica fora da geração de provas
		_sem_sombra(n)


func _quintal() -> void:
	# chão de terra (largo, some na névoa) e colisão
	var chao := MeshInstance3D.new()
	chao.visible = not cen.has("fundo") or not bool(Feel.FEEL.get("arte_noct", false))   # r15: o campo do lote 5 substitui
	var pm := PlaneMesh.new()
	pm.size = Vector2(40, 40)
	chao.mesh = pm
	var mt := StandardMaterial3D.new()
	mt.albedo_color = Color(0.2, 0.17, 0.14)
	mt.roughness = 1.0
	chao.material_override = mt
	chao.position = Vector3(0, -0.01, 12.0)
	add_child(chao)
	var arte := _arte_sala("quintal")
	if arte:
		_chao_tiles(cen["salas"]["quintal"]["chao"])
	var terra := MeshInstance3D.new()
	terra.visible = not arte
	var pt := PlaneMesh.new()
	pt.size = QUI.size
	terra.mesh = pt
	var mt2 := StandardMaterial3D.new()
	mt2.albedo_color = Color(0.27, 0.21, 0.16)
	mt2.roughness = 1.0
	terra.material_override = mt2
	terra.position = Vector3(QUI.get_center().x, 0.0, QUI.get_center().y)
	add_child(terra)
	caixa_colisao(Vector3(QUI.size.x + 1.0, 0.2, QUI.size.y + 1.0), Vector3(QUI.get_center().x, -0.1, QUI.get_center().y))
	# cerca baixa (postes e duas ripas) nos lados livres; colisão de 1,2 m
	var cerca := Color(0.36, 0.25, 0.16)
	var x0 := QUI.position.x
	var x1 := QUI.end.x
	var z0 := QUI.position.y
	var z1 := QUI.end.y
	for lado: Array in [[Vector2(x0, z0), Vector2(x0, z1)], [Vector2(x0, z1), Vector2(x1, z1)], [Vector2(x1, z1), Vector2(x1, 3.0)], [Vector2(x0, z0), Vector2(-3.3, z0)]]:
		var a: Vector2 = lado[0]
		var b: Vector2 = lado[1]
		var n := int(ceil(a.distance_to(b) / 1.2))
		for k in (0 if arte else n + 1):
			var p := a.lerp(b, float(k) / n)
			_caixa_visivel(Vector3(0.1, 1.0, 0.1), Vector3(p.x, 0.5, p.y), cerca.darkened(0.2), false)
		var m := (a + b) * 0.5
		var comp := a.distance_to(b)
		var ao_x := absf(b.x - a.x) > absf(b.y - a.y)
		for y: float in ([] if arte else [0.45, 0.85]):
			_caixa_visivel(Vector3(comp, 0.08, 0.04) if ao_x else Vector3(0.04, 0.08, comp), Vector3(m.x, y, m.y), cerca, false)
		caixa_colisao(Vector3(comp + 0.2, 1.2, 0.2) if ao_x else Vector3(0.2, 1.2, comp + 0.2), Vector3(m.x, 0.6, m.y))
	# luz fria do céu (r11: calibrada; o chão de terra ficava alaranjado)
	var ceu := DirectionalLight3D.new()
	ceu.light_color = Color(0.66, 0.72, 0.92)
	ceu.light_energy = 0.3
	ceu.shadow_enabled = true
	ceu.rotation_degrees = Vector3(-34, 210, 0)
	add_child(ceu)
	if arte:
		_props_sala("quintal")
		_mato(cen["salas"]["quintal"].get("mato", {}))
		return
	# lenha (greybox) e um poste com tocha quente perto da carroça
	for k in 3:
		_caixa_visivel(Vector3(0.9, 0.18, 0.18), Vector3(-3.2, 0.1 + k * 0.17, 4.4 + k * 0.05 + (k % 2) * 0.2), Color(0.45, 0.3, 0.18), false)
	caixa_colisao(Vector3(1.0, 0.55, 0.8), Vector3(-3.2, 0.27, 4.6))
	_caixa_visivel(Vector3(0.12, 2.0, 0.12), Vector3(3.6, 1.0, 6.6), cerca.darkened(0.3))
	var tocha := OmniLight3D.new()
	tocha.light_color = Color(1.0, 0.6, 0.28)
	tocha.light_energy = 2.2
	tocha.omni_range = 5.0
	tocha.shadow_enabled = true
	tocha.position = Vector3(3.6, 2.15, 6.6)
	add_child(tocha)
	var ch := MeshInstance3D.new()
	var cb := BoxMesh.new()
	cb.size = Vector3(0.16, 0.24, 0.16)
	ch.mesh = cb
	var mc := StandardMaterial3D.new()
	mc.albedo_color = Color(1.0, 0.7, 0.3)
	mc.emission_enabled = true
	mc.emission = Color(1.0, 0.55, 0.2)
	mc.emission_energy_multiplier = 3.0
	ch.material_override = mc
	ch.position = Vector3(3.6, 2.08, 6.6)
	add_child(ch)


# ---------- r11 (lote 3 da Noct): mobília das salas como dados ("props" no cenário) ----------
const DIR_MODELOS := "res://assets/modelos/"


func _arte_sala(sid: String) -> bool:
	if not bool(Feel.FEEL.get("arte_noct", false)):
		return false
	var props: Array = (cen["salas"].get(sid, {}) as Dictionary).get("props", [])
	return not props.is_empty() and ResourceLoader.exists(DIR_MODELOS + str((props[0] as Dictionary)["glb"]) + ".glb")


## Cada prop: {glb, pos [x,y,z], rot [graus x,y,z], col {caixa [sx,sy,sz] | cil [r,h], centro [x,y,z]}, luz {cor, energia, alcance}}.
## A luz fica pendurada no nó "luz" do modelo. Devolve false sem a arte (o greybox continua).
func _props_sala(sid: String) -> bool:
	if not _arte_sala(sid):
		return false
	for pr: Dictionary in cen["salas"][sid]["props"]:
		var cam := DIR_MODELOS + str(pr["glb"]) + ".glb"
		if not ResourceLoader.exists(cam):
			push_warning("ASSET faltando: " + cam)
			continue
		var n := _glb(cam)
		add_child(n)
		n.position = Cenario.v3(pr["pos"])
		var r: Array = pr.get("rot", [0, 0, 0])
		n.rotation_degrees = Vector3(float(r[0]), float(r[1]), float(r[2]))
		if pr.has("col"):
			var c: Dictionary = pr["col"]
			var centro := Cenario.v3(c["centro"])
			if c.has("cil"):
				var sb := StaticBody3D.new()
				var cs := CollisionShape3D.new()
				var cil := CylinderShape3D.new()
				cil.radius = float(c["cil"][0])
				cil.height = float(c["cil"][1])
				cs.shape = cil
				sb.add_child(cs)
				add_child(sb)
				sb.position = centro
			else:
				caixa_colisao(Cenario.v3(c["caixa"]), centro)
		if pr.has("luz"):
			var lz: Dictionary = pr["luz"]
			var no: Node3D = n.find_child("luz", true, false) as Node3D
			var o := OmniLight3D.new()
			var cc: Array = lz.get("cor", [1, 0.6, 0.3])
			o.light_color = Color(float(cc[0]), float(cc[1]), float(cc[2]))
			# r37 (D079, "a iluminação da lanterna está bugando"): colada na parede, a omni de alcance curto
			# desenhava um disco de borda dura. Agora a queda é mais longa e suave (atenuação 2, alcance +40%),
			# a luz sai 25 cm para a frente da peça e a sombra fica com borda macia.
			# r38 (arte do passeio, D079): o disco duro era a omni a 0,2 m da parede saturando no tonemap.
			# Energia do JSON (0,9 no lampião da Forja), queda suave (0,6), brilho especular baixo, 10 cm mais à frente
			o.light_energy = float(lz.get("energia", 1.5))
			o.omni_range = float(lz.get("alcance", 5.0))
			o.omni_attenuation = 0.6
			o.light_specular = 0.2
			o.shadow_enabled = true
			o.shadow_blur = 2.0
			_sem_sombra(n)   # o próprio lampião/tocha não pode fazer sombra na chama que está dentro dele
			# a luz fica na raiz da cena (o nó "luz" pode estar sob um pai escalado), na posição global do nó
			add_child(o)
			o.global_position = (no.global_position if no != null else n.global_position + Vector3(0, 1.0, 0)) + n.global_basis.z.normalized() * 0.1
			fogos_extra.append(o.global_position)
	return true


## Chão do quintal: módulos 2x2 (pivô no canto, topo em y = 0), terra e grama misturados por sorteio fixo.
## Sobrepõe 1 cm em cada emenda para não aparecer linha.
var _lama_pontos: Array = []


## r38 (D088, arte do passeio): esteios por fora da Casa da Roda, barrancos nas margens do riacho (G) e borbulhas
## na lama atrás do moinho.
func _moinho_r38() -> void:
	if _r2_existe("esteio_moinho"):
		for ez: Array in [[-3.6, -7.0, -90.0], [-3.6, -3.0, -90.0], [-3.6, 1.0, -90.0], [3.6, -7.0, 90.0], [3.6, -5.0, 90.0]]:
			_r2("esteio_moinho", Vector3(float(ez[0]), 0, float(ez[1])), float(ez[2]))
	if (cen["salas"] as Dictionary).has("ponte") and ResourceLoader.exists(DIR_MODELOS + "moinho/exterior/margem_barranco_4m.glb"):
		# pivô no meio do comprimento, na aresta da terra; +X para a água; corre ao longo de Z
		for lado: Array in [[-1.6, 0.0], [1.6, 180.0]]:
			for pz: Array in [["margem_barranco_4m", -11.7], ["margem_barranco_2m", -13.3], ["margem_barranco_2m", -16.65]]:
				var b := _glb(DIR_MODELOS + "moinho/exterior/" + str(pz[0]) + ".glb")
				add_child(b)
				b.position = Vector3(float(lado[0]), 0, float(pz[1]))
				b.rotation_degrees.y = float(lado[1])
				b.set_meta("sem_deco", true)
	_borbulhas()


## r38 (D088): borbulhas na lama: 4 quads deitados a 1 cm, 4 quadros em 0,6 s, uma a cada 2–5 s em ponto sorteado.
func _borbulhas() -> void:
	if _lama_pontos.is_empty() or not ResourceLoader.exists(DIR_MODELOS + "moinho/exterior/lama_borbulha_0.png"):
		return
	var qs: Array = []
	for k in 4:
		qs.append(load(DIR_MODELOS + "moinho/exterior/lama_borbulha_%d.png" % k))
	var rng := RandomNumberGenerator.new()
	rng.seed = 909
	for b in 4:
		var mi := MeshInstance3D.new()
		var q := QuadMesh.new()
		q.size = Vector2(0.3, 0.3)
		q.orientation = PlaneMesh.FACE_Y
		mi.mesh = q
		var m := StandardMaterial3D.new()
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		m.albedo_texture = qs[0]
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.visible = false
		mi.set_meta("sem_deco", true)
		add_child(mi)
		var tm := Timer.new()
		tm.one_shot = true
		tm.wait_time = rng.randf_range(0.5, 4.0)
		mi.add_child(tm)
		var estado := {"f": -1}
		tm.timeout.connect(func() -> void:
			estado["f"] = int(estado["f"]) + 1
			if int(estado["f"]) == 0:
				var p: Vector3 = _lama_pontos[rng.randi_range(0, _lama_pontos.size() - 1)]
				mi.position = p + Vector3(rng.randf_range(-0.8, 0.8), 0.01, rng.randf_range(-0.8, 0.8))
				mi.visible = true
			if int(estado["f"]) >= 4:
				mi.visible = false
				estado["f"] = -1
				tm.start(rng.randf_range(2.0, 5.0))
				return
			m.albedo_texture = qs[int(estado["f"])]
			tm.start(0.15))
		tm.autostart = true


func _chao_tiles(ch: Dictionary) -> void:
	# r15: a costura escura vinha da borda do atlas (o topo do módulo encosta nas laterais escuras na textura;
	# com nearest, a borda do UV pega a lateral). Agora o topo de cada GLB vira uma textura própria (recorte
	# exato do atlas) num plano 2x2 por módulo, lado a lado, sem sobreposição e sem sangrar a borda.
	var rng := RandomNumberGenerator.new()
	rng.seed = 77
	var mats := {}
	var lm: Dictionary = ch.get("lama", {})
	var nomes_m: Array = [str(ch["terra"]), str(ch["grama"])]
	if not lm.is_empty() and ResourceLoader.exists(DIR_MODELOS + str(lm["glb"]) + ".glb"):
		nomes_m.append_array([str(lm["glb"]), str(lm["seca"])])
	else:
		lm = {}
	for nome: String in nomes_m:
		mats[nome] = _topo_material(DIR_MODELOS + nome + ".glb")
	var x := float(ch["x"][0])
	while x < float(ch["x"][1]) - 0.01:
		var z := float(ch["z"][0])
		while z < float(ch["z"][1]) - 0.01:
			var nome := str(ch["grama"] if rng.randf() < float(ch.get("grama_frac", 0.4)) else ch["terra"])
			if not lm.is_empty():
				# r38 (D088, arte do passeio): a faixa de lama atrás do moinho, com a fiada de lama seca em volta
				var lz: Array = lm["z"]
				if z >= float(lz[0]) - 0.01 and z < float(lz[1]) - 0.01:
					nome = str(lm["glb"])
					_lama_pontos.append(Vector3(x + 1.0, 0.0, z + 1.0))
				elif z >= float(lz[0]) - 2.01 and z < float(lz[0]) - 0.01:
					nome = str(lm["seca"])
			var mt: Material = mats[nome]
			if mt == null:
				var t := _glb(DIR_MODELOS + nome + ".glb")
				add_child(t)
				t.position = Vector3(x, 0, z)
				_sem_sombra(t)
			else:
				var q := MeshInstance3D.new()
				var pm := PlaneMesh.new()
				pm.size = Vector2(2, 2)
				q.mesh = pm
				q.material_override = mt
				q.position = Vector3(x + 1.0, 0.0, z + 1.0)
				add_child(q)
			z += 2.0
		x += 2.0


## O topo do módulo de chão como material próprio: recorta do atlas o retângulo do UV das faces de cima.
func _topo_material(cam: String) -> Material:
	if not ResourceLoader.exists(cam):
		return null
	var inst: Node = (load(cam) as PackedScene).instantiate()
	var mat: StandardMaterial3D = null
	for c: Node in inst.find_children("*", "MeshInstance3D", true, false):
		var malha := (c as MeshInstance3D).mesh
		var m0 := malha.surface_get_material(0)
		if not (m0 is BaseMaterial3D) or (m0 as BaseMaterial3D).albedo_texture == null:
			continue
		var arr := malha.surface_get_arrays(0)
		var nrm: PackedVector3Array = arr[Mesh.ARRAY_NORMAL]
		var uvs: PackedVector2Array = arr[Mesh.ARRAY_TEX_UV]
		var r := Rect2()
		var primeiro := true
		for k in uvs.size():
			if nrm[k].y > 0.9:
				r = Rect2(uvs[k], Vector2.ZERO) if primeiro else r.expand(uvs[k])
				primeiro = false
		if primeiro:
			continue
		var img := (m0 as BaseMaterial3D).albedo_texture.get_image()
		if img.is_compressed():
			img.decompress()
		var sz := Vector2(img.get_width(), img.get_height())
		var ri := Rect2i(Vector2i((r.position * sz).round()), Vector2i((r.size * sz).round())).grow(-1)   # sem a fileira de borda escura
		var tex := ImageTexture.create_from_image(img.get_region(ri))
		mat = StandardMaterial3D.new()
		mat.albedo_texture = tex
		mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		mat.texture_repeat = false
		mat.roughness = 1.0
		break
	inst.free()
	return mat

## Mato em cartões (sem colisão: o jogador não prende), espalhado longe dos obstáculos e da porta.
func _mato(m: Dictionary, sid := "quintal") -> void:
	if m.is_empty():
		return
	var cam := DIR_MODELOS + str(m["glb"]) + ".glb"
	if not ResourceLoader.exists(cam):
		return
	var rng := RandomNumberGenerator.new()
	rng.seed = int(m.get("seed", 1))
	var s: Dictionary = cen["salas"][sid]
	var rc: Rect2 = (s["rect"] as Rect2).grow(-0.25)
	var postos := 0
	for tent in 200:
		if postos >= int(m.get("n", 12)):
			break
		var p := Vector2(rng.randf_range(rc.position.x, rc.end.x), rng.randf_range(rc.position.y, rc.end.y))
		# mais perto das bordas: o miolo é o caminho da carroça
		if rc.grow(-1.2).has_point(p) and rng.randf() < 0.8:
			continue
		var livre := true
		for o: Array in s["obst"]:
			if p.distance_to(o[0]) < float(o[1]) + 0.2:
				livre = false
				break
		if not livre or p.distance_to(Vector2(carroca.x, carroca.z)) < 1.3:
			continue
		var n := _glb(cam)
		add_child(n)
		n.position = Vector3(p.x, 0, p.y)
		n.rotation.y = rng.randf_range(0.0, TAU)
		n.scale = Vector3.ONE * rng.randf_range(0.8, 1.25)
		_sem_sombra(n)
		postos += 1


## r39g (desempenho do Moinho: 4 217 chamadas, ~960 malhas soltas das peças GLB): as malhas estáticas que se repetem
## (mesma malha e mesmos materiais em 4+ lugares) viram um MultiMeshInstance3D por malha. Ficam de fora: o que tem
## script no caminho (provas, portas, corpos que se mexem), o que a sala anima ou troca (roda, chamas, flores, folhas,
## sebes, disco, estados de dano) e o que está escondido. O original fica escondido (não sai da árvore: o código que
## guardou a referência continua valendo). Devolve [malhas juntadas, grupos].
const _JUNTAR_FORA := ["chama", "borbulha", "roda", "flor", "folha", "sebe", "disco", "estado_", "petala", "giro", "polia",
	"ponteiro", "agua", "espuma", "onda", "fumaca", "vela", "lampada", "porta", "trava", "sino", "relogio", "gaivota", "golfinho"]


func juntar_estaticos(minimo := 4) -> Array:
	var grupos := {}
	for mi: Node in find_children("*", "MeshInstance3D", true, false):
		var m := mi as MeshInstance3D
		if m.mesh == null or not m.is_visible_in_tree() or m.get_script() != null:
			continue
		var pula := false
		var no: Node = m
		while no != null and no != self:
			var nm := str(no.name).to_lower()
			if no.get_script() != null or no is PhysicsBody3D and not (no is StaticBody3D) or no is AnimationPlayer:
				pula = true
				break
			for f: String in _JUNTAR_FORA:
				if nm.contains(f):
					pula = true
					break
			if pula:
				break
			no = no.get_parent()
		if pula:
			continue
		var chave := "%d_%d_%d" % [m.mesh.get_instance_id(), m.material_override.get_instance_id() if m.material_override else 0, int(m.cast_shadow)]
		for i in m.mesh.get_surface_count():
			var so := m.get_surface_override_material(i)
			chave += "_%d" % (so.get_instance_id() if so else 0)
		if not grupos.has(chave):
			grupos[chave] = []
		(grupos[chave] as Array).append(m)
	var n := 0
	var g := 0
	for chave: String in grupos:
		var lista: Array = grupos[chave]
		if lista.size() < minimo:
			continue
		var m0: MeshInstance3D = lista[0]
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		# os materiais da peça (sobrepostos por superfície, compartilhados pelo cache do _nearest) vão para uma cópia
		# da malha: o MultiMesh não tem material por superfície
		var malha: Mesh = m0.mesh
		var tem_sobre := false
		for i in m0.mesh.get_surface_count():
			if m0.get_surface_override_material(i) != null:
				tem_sobre = true
		if tem_sobre and m0.mesh is ArrayMesh:
			malha = (m0.mesh as ArrayMesh).duplicate() as ArrayMesh
			for i in malha.get_surface_count():
				var so2 := m0.get_surface_override_material(i)
				if so2:
					(malha as ArrayMesh).surface_set_material(i, so2)
		elif tem_sobre:
			continue
		mm.mesh = malha
		mm.instance_count = lista.size()
		var xfs: Array = []
		for k in lista.size():
			var t := global_transform.affine_inverse() * (lista[k] as MeshInstance3D).global_transform
			mm.set_instance_transform(k, t)
			xfs.append(t)
			(lista[k] as MeshInstance3D).visible = false
		var mmi := MultiMeshInstance3D.new()
		mmi.name = "junto_" + str(g)
		mmi.multimesh = mm
		mmi.material_override = m0.material_override
		mmi.cast_shadow = m0.cast_shadow
		mmi.set_meta("xfs", xfs)   # (headless: o renderizador falso não guarda as transformações; o deco_dump lê daqui)
		add_child(mmi)
		n += lista.size()
		g += 1
	Jogo.log_lab("LAB juntar_estaticos malhas=%d grupos=%d candidatos=%d chaves=%d total=%d" % [n, g, grupos.values().reduce(func(a: int, l: Array) -> int: return a + l.size(), 0), grupos.size(), find_children("*", "MeshInstance3D", true, false).size()])
	return [n, g]
