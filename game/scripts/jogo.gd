extends Node
## Estado do jogo (semana, cota, cláusulas, economias, nós), navegação entre telas
## (Mapa da experiência do GDD §2), save simples, hitstop e argumentos de laboratório.

const SAVE := "user://frame_and_deny.json"
const CLAUSULAS := ["letra_miuda", "seguro_do_seguro", "fornalha_faminta", "botas_espuma", "martelo_leve", "contrato_relampago"]
# nó -> ramo e chave do custo no Feel (GDD §7)
# r12 (D034, árvore r2): cada nó destrava o seguinte no ramo (ordem desta lista)
# r25 (D057/D058): o ramo Almoxarifado (maleta) saiu da árvore e virou a loja de ferramentas (FERR, abaixo)
const NOS := {
	"lupa": ["labia", "custo_lupa"], "culpar_gato": ["labia", "custo_culpar_gato"], "relogio_bolso": ["labia", "custo_relogio_bolso"],
	"letra_dourada": ["labia", "custo_letra_dourada"], "carimbo_ouro": ["labia", "custo_carimbo_ouro"], "contrato_duplo": ["labia", "custo_contrato_duplo"],
	"cafe": ["contatos", "custo_cafe"], "rato": ["contatos", "custo_rato"], "juninho": ["contatos", "custo_juninho"],
	"corvo": ["contatos", "custo_corvo"], "primo": ["contatos", "custo_primo"], "lareira": ["contatos", "custo_lareira"],
	"comissao_11": ["rh", "custo_comissao_11"], "comissao_12": ["rh", "custo_comissao_12"],   # r31 (D067)
}
# r25 (D058): loja de ferramentas. Esfregão, martelo e fole vão sempre (nível 0 = o de hoje); balde e carrinho
# se compram (nível 0) e vão na maleta de 2 vagas. Cada uma tem 2 níveis de melhoria direta (sem troca), em coroas.
const FERR := ["esfregao", "martelo", "fole", "balde", "carrinho"]
const OPCIONAIS := ["balde", "carrinho"]
const MALETA_VAGAS := 2
# nó do ramo antigo -> [ferramenta, nível] (migração do save da árvore r2)
const NOS_MALETA := {"balde": ["balde", 0], "esfregao3": ["esfregao", 2], "carrinho": ["carrinho", 0],
	"martelo_pesado": ["martelo", 1], "fole_bolso": ["fole", 2], "balde_sem_fundo": ["balde", 2]}
# árvore antiga (r1): quem tinha esses nós recebe o valor de volta em economias (migração do save)
const NOS_ANTIGOS := {"espuma_teimosa": 300, "tapete": 500, "hora_do_cha": 375, "culpar_gato": 625, "corvo": 375, "goblin": 750}

# persistente
var economias := 0
var nos := {}
var ferr := {}          # r25: ferramenta -> nível (opcional ausente = não comprada)
var maleta: Array = []  # r25: opcionais que vão para o local (até MALETA_VAGAS)
var vales := 0          # r25: chave reservada (D059: a moeda extra virou o Banco de Horas, `horas`)
# r27 (Amarração A, D060/D061): coroas = saldo da comissão (gasto na Venda da Edna); horas = Banco de Horas
# (sobra do turno com laudo limpo + metas do Coach Max), gasto só no Plano de Carreira (a árvore, com a Rhonda/Rosana)
var horas := 0
var metas_ativas: Array = []   # até 3 ids de Feel.FEEL["metas"]
var metas_prog := {}           # id -> quanto já fez (acumulado, só enquanto ativa)
var metas_pago := {}           # id -> horas já pagas por essa meta
var metas_alvo := {}           # id -> alvo atual (o Coach triplica a cada 100%)
var troca_usada := false       # 1 troca por semana
var coach_relato: Array = []   # falas do Coach a mostrar no escritório (fatia e 100%)
const EMPRESA_X := 10          # r27: a tela mostra o dinheiro da empresa; a comissão (o que cai no bolso) é 1/10
var abertos: Array = [] # r25 (M1): cenários já abertos pelo capítulo (continuam no quadro de chamados)
var volume := 0.8
var fov := 80.0
var sens := 0.12
var balanco := true
var modo_ajuda := true   # r4: dicas contextuais sempre (o dono pediu o botão "modo ajuda")
# run
var semana := 1
var cota := 450
var dia := 0
var comissoes: Array = []
var clausulas: Array = []
var run_seed := 0
var contrato: Dictionary = {}
var contrato_novo := true
var run_contratos := 0           # contratos jogados nesta run (o 1º tem dicas)
var resultado: Dictionary = {}   # do último contrato (laudo)
var fim: Dictionary = {}         # do fim da semana
# telas
var tela: Node = null
var lab := {}
var vis := {}   # r45 (D104): o visual (look, noite, aa, mip): padrão look=1 e noite=1; ?look=0 / ?noite=0 desligam
const BUILD := "r45d"
var _hitstop := 0.0


func _ready() -> void:
	print("BUILD " + BUILD)
	process_mode = Node.PROCESS_MODE_ALWAYS
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--lab-"):
			var kv: PackedStringArray = a.substr(6).split("=", true, 1)
			lab[kv[0]] = kv[1] if kv.size() > 1 else "true"
	# r22b: no Web, ?cenario=torre na URL faz o dono jogar direto num cenário (só esta chave)
	if OS.has_feature("web"):
		var q: Variant = JavaScriptBridge.eval("new URLSearchParams(window.location.search).get('cenario') || ''", true)
		if typeof(q) == TYPE_STRING and Cenario.existe(str(q)):
			lab["cenario"] = str(q)
			print("CENARIO pela URL: ", q)
		# r34b (D074): ?passeio=1 abre o modo passeio (sem relógio, sem laudo, sem gravar); combina com ?cenario=
		var qp: Variant = JavaScriptBridge.eval("new URLSearchParams(window.location.search).get('passeio') || ''", true)
		if typeof(qp) == TYPE_STRING and str(qp) in ["1", "true", "sim"]:
			lab["passeio"] = "true"
		# r39d (teste do dono, 27/11): ?res=800 ou ?res=960 sobe a resolução-base (padrão 640x360) para comparar o pixelado
		var qr: Variant = JavaScriptBridge.eval("new URLSearchParams(window.location.search).get('res') || ''", true)
		if typeof(qr) == TYPE_STRING and str(qr).is_valid_int():
			lab["res"] = str(qr)
		# r39e (teste do dono, serrilhado): ?aa=2|4 liga MSAA 3D; ?mip=1 dá mipmaps (nearest) às texturas dos modelos
		for ch: String in ["aa", "mip", "look", "noite"]:
			var qv: Variant = JavaScriptBridge.eval("new URLSearchParams(window.location.search).get('%s') || ''" % ch, true)
			if typeof(qv) == TYPE_STRING and str(qv).is_valid_int():
				vis[ch] = str(qv)
	# r45 (D104): look e noite são o padrão; ficam fora de "lab" (lab vazio = jogador de verdade: captura do mouse,
	# HUD, logs). ?look=0 / ?noite=0 (ou --lab-look=0 / --lab-noite=0) voltam ao teste antigo.
	for ch2: String in ["aa", "mip", "look", "noite"]:
		if lab.has(ch2):
			vis[ch2] = str(lab[ch2])
			lab.erase(ch2)
	if vis.get("look", "1") == "1":
		# r40 (D096): ?look=1 traz junto MSAA 4x e o mipmap anisotrópico; o 3D vai à resolução da janela
		# (modo canvas_items: a HUD fica no layout de 640x360, escalada inteira, no lugar de sempre)
		if not vis.has("aa"):
			vis["aa"] = "4"
		if not vis.has("mip"):
			vis["mip"] = "2"
		get_tree().root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
		print("LOOK 1: canvas_items, aa=%s mip=%s" % [vis["aa"], vis["mip"]])
	_teste_aliasing()
	if lab.has("res"):
		var w := clampi(int(lab["res"]), 320, 1920)
		get_tree().root.content_scale_size = Vector2i(w, int(round(w * 9.0 / 16.0)))
		# com escala inteira, 960 numa tela de 1280 ficava em 1x com bordas pretas; no teste a escala é fracionária
		get_tree().root.content_scale_stretch = Window.CONTENT_SCALE_STRETCH_FRACTIONAL
		print("RESOLUCAO-BASE ", get_tree().root.content_scale_size)
	if lab.has("passeio"):
		var cen_p := str(lab.get("cenario", "forja")) if Cenario.existe(str(lab.get("cenario", ""))) else "forja"
		Passeio.preparar(cen_p, int(lab["dia"]) if lab.has("dia") else Passeio.dia_de(cen_p))
	_input_map()
	carregar()
	run_seed = int(lab.get("seed", str(randi() % 100000)))
	cota = calcular_cota()
	get_tree().root.size_changed.connect(func() -> void: print("JANELA ", get_tree().root.size))


## r39e (teste do dono, 27/11: "de longe eu vejo tudo serrilhado... detalhes brancos piscando"). Dois problemas:
## - bordas de geometria fina: MSAA 3D (?aa=2 ou 4), na janela e em toda SubViewport que aparecer;
## - textura pixel-art amostrada com nearest sem mipmap: de longe cada quadro pega um texel diferente e o branco
##   pisca. ?mip=1 troca o filtro de todo material 3D para "nearest com mipmaps" (perto fica igual, longe faz média);
##   ?mip=2, o mesmo com anisotrópico. Feito em tempo de execução, uma vez por material (o recurso é compartilhado
##   entre as cópias): as texturas dos GLB já são importadas com mipmaps, só o filtro do material era "nearest".
## Medida: --lab-fps=N (r26) com --lab-aa= e --lab-mip=.
var _aa_msaa := Viewport.MSAA_DISABLED
var _mip_filtro := -1
var _mats_feitos := {}


func _teste_aliasing() -> void:
	if lab.has("sem-vsync"):
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)   # medida do custo de quadro sem o teto de 60
	var aa := int(vis.get("aa", "0"))
	_aa_msaa = Viewport.MSAA_4X if aa >= 4 else (Viewport.MSAA_2X if aa >= 2 else Viewport.MSAA_DISABLED)
	var mip := int(vis.get("mip", "0"))
	if mip == 1:
		_mip_filtro = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
	elif mip >= 2:
		_mip_filtro = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC
	if _aa_msaa != Viewport.MSAA_DISABLED:
		get_tree().root.msaa_3d = _aa_msaa
	if _aa_msaa != Viewport.MSAA_DISABLED or _mip_filtro >= 0:
		get_tree().node_added.connect(_aliasing_no)
		print("ALIASING aa=%d mip=%d" % [aa, mip])


func _aliasing_no(n: Node) -> void:
	if n is SubViewport and _aa_msaa != Viewport.MSAA_DISABLED:
		(n as SubViewport).msaa_3d = _aa_msaa
	if _mip_filtro < 0:
		return
	if n is GeometryInstance3D:
		_aliasing_mat((n as GeometryInstance3D).material_override)
	if n is MeshInstance3D:
		var mi := n as MeshInstance3D
		if mi.mesh:
			for i in mi.mesh.get_surface_count():
				_aliasing_mat(mi.mesh.surface_get_material(i))
				_aliasing_mat(mi.get_surface_override_material(i))
	elif n is MultiMeshInstance3D:
		var mm := (n as MultiMeshInstance3D).multimesh
		if mm and mm.mesh:
			for i in mm.mesh.get_surface_count():
				_aliasing_mat(mm.mesh.surface_get_material(i))


func _aliasing_mat(m: Material) -> void:
	if m == null or not (m is BaseMaterial3D) or _mats_feitos.has(m.get_instance_id()):
		return
	_mats_feitos[m.get_instance_id()] = true
	var b := m as BaseMaterial3D
	if b.transparency != BaseMaterial3D.TRANSPARENCY_DISABLED:
		return   # recorte por alfa (fumaça, folhas, cartões): o mipmap faz média do alfa e o recorte vira borrão
	if b.texture_filter == BaseMaterial3D.TEXTURE_FILTER_NEAREST or b.texture_filter == BaseMaterial3D.TEXTURE_FILTER_LINEAR:
		b.texture_filter = _mip_filtro


## r39e: --lab-gpu-ms mede o tempo de GPU e de CPU do render da janela (RenderingServer), 300 quadros depois de 5 s.
## O FPS da janela oscilava com o foco e o resto da máquina; o tempo medido do render não depende disso.
var _gpu_q: Array = []
var _cpu_q: Array = []


func _medir_gpu() -> void:
	if not lab.has("gpu-ms") or _gpu_q.size() >= 300:
		return
	var vp := get_tree().root.get_viewport_rid()
	if Time.get_ticks_msec() < 5000:
		RenderingServer.viewport_set_measure_render_time(vp, true)
		return
	_gpu_q.append(RenderingServer.viewport_get_measured_render_time_gpu(vp))
	_cpu_q.append(RenderingServer.viewport_get_measured_render_time_cpu(vp))
	if _gpu_q.size() == 300:
		for par: Array in [["gpu", _gpu_q], ["cpu", _cpu_q]]:
			var s: Array = (par[1] as Array).duplicate()
			s.sort()
			var soma := 0.0
			for v: float in s:
				soma += v
			print("RENDER %s_ms media=%.2f p95=%.2f aa=%s mip=%s" % [par[0], soma / s.size(), s[284], vis.get("aa", "0"), vis.get("mip", "0")])


func iniciar() -> void:
	if lab.has("economias"):
		economias = int(lab["economias"])
	if lab.has("nos-antigos"):
		# lab r12: simula um save da árvore antiga para testar a migração
		var dd := {"nos": str(lab["nos-antigos"]).split(","), "arvore": 1}
		for n: String in dd["nos"]:
			economias += int(NOS_ANTIGOS.get(n, 0))
		print("ARVORE migrada (lab): economias=%d" % economias)
	if lab.has("nos"):
		for n: String in str(lab["nos"]).split(","):
			if NOS.has(n):
				nos[n] = true
			elif NOS_MALETA.has(n):
				_migrar_no(n)
	if lab.has("ferr"):
		# lab r25: --lab-ferr=balde:0,martelo:2 (ferramenta:nível)
		for kv: String in str(lab["ferr"]).split(","):
			var p := kv.split(":")
			if FERR.has(p[0]):
				ferr[p[0]] = int(p[1]) if p.size() > 1 else 0
				if OPCIONAIS.has(p[0]) and not maleta.has(p[0]) and maleta.size() < MALETA_VAGAS:
					maleta.append(p[0])
	if lab.has("maleta"):
		maleta = []
		for f: String in str(lab["maleta"]).split(","):
			if OPCIONAIS.has(f) and nivel(f) >= 0 and maleta.size() < MALETA_VAGAS:
				maleta.append(f)
	if lab.has("abertos"):
		abertos = Array(str(lab["abertos"]).split(","))
	if lab.has("horas"):
		horas = int(lab["horas"])
	if lab.has("metas"):
		metas_ativas = Array(str(lab["metas"]).split(",")).filter(func(x: String) -> bool: return (Feel.FEEL["metas"] as Dictionary).has(x))
	if lab.has("coach-relato"):
		coach_relato = [Txt.t("coach_fatia", [12, 440, 30]), Txt.t("coach_100", [900, 45])]
	if lab.has("clausulas"):
		for c: String in str(lab["clausulas"]).split(","):
			if CLAUSULAS.has(c):
				clausulas.append(c)
	if lab.has("pistas"):
		pistas = Array(str(lab["pistas"]).split(","))
	if lab.has("fotos"):
		fotos = Array(str(lab["fotos"]).split(","))
	if lab.has("interrog"):
		interrog_pendente = Array(str(lab["interrog"]).split(","))
	if lab.has("episodio"):
		episodio_pendente = str(lab["episodio"])
	if lab.has("semana"):
		semana = int(lab["semana"])
	if lab.has("capitulo"):
		semana = (int(lab["capitulo"]) - 1) * 2 + 1   # lab r16: pula direto para o 1º dia do capítulo
	if lab.has("abertura-vista"):
		abertura_vista = true
	if lab.has("lang"):
		Txt.lang = 1 if lab["lang"] == "pt" else 0
	var ir_para: String = str(lab.get("jump", "titulo"))
	if ir_para in ["local", "escritorio", "laudo"]:
		dia = int(lab.get("dia", "0"))
		novo_contrato()
	if ir_para == "clausula" or ir_para == "fim_semana":
		comissoes = [320, 280]
		dia = 2 if ir_para == "fim_semana" else 1
		if ir_para == "fim_semana":
			comissoes.append(260)
			fechar_semana()
	if str(lab.get("teste", "")) in ["chamados", "migracao", "horas", "metas", "carreira", "mansao_onda_fechavel", "deco_dump", "deco_livre", "dano_giro", "painel_parede"]:
		_teste_meta(str(lab["teste"]))
		return
	ir(ir_para)
	if lab.has("resize"):
		_teste_resize()


# ---------- r32 (D072): prova nunca nasce debaixo de decoração ----------
const DECO_CENARIOS := ["forja", "moinho", "torre", "porto", "mansao"]


## Monta cada cenário × tamanho sem contrato e grava as caixas da decoração (dados/cenarios/deco/<id>.json).
## Fica de fora o que não esconde prova: piso, parede, forro, água, o que é maior que 4,6 m e o que fica no alto.
func _deco_dump() -> void:
	await get_tree().process_frame   # a raiz ainda monta os filhos no _ready
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://dados/cenarios/deco"))
	for cen: String in DECO_CENARIOS:
		var out := {}
		for tam: String in ["P", "M", "G"]:
			if not Cenario.tem_tamanho(cen, tam):
				continue
			var sala := Sala.new()
			get_tree().root.add_child(sala)
			sala.montar(Cenario.de(cen, tam))
			await get_tree().process_frame
			# r32: células de 0,4 m com a faixa de altura dos triângulos que caem nelas (a caixa inteira de uma peça
			# curva ou em rampa cobria a sala toda); a rampa e o piso viram células rasas, que o gerador ignora
			var celulas := {}
			var planos: Array = []   # [normal, plano] das paredes onde nasce prova: o que está dentro da espessura é pele da parede
			for pd: Dictionary in Cenario.todas_paredes(Cenario.de(cen, tam)).values():
				planos.append([pd["normal"], float(pd["plano"])])
			for c: Node in sala.find_children("*", "MeshInstance3D", true, false):
				var mi := c as MeshInstance3D
				if mi.mesh == null or not mi.is_visible_in_tree():
					continue
				var sem_deco := false
				var anc: Node = mi
				while anc != null and anc != sala:
					if anc.has_meta("sem_deco"):
						sem_deco = true
						break
					anc = anc.get_parent()
				if sem_deco:
					continue   # r36: teto do laboratório da Torre (malhas pequenas no alto, fora do alcance)
				var a: AABB = mi.global_transform * mi.get_aabb()
				var lx := maxf(a.size.x, a.size.z)
				var sx := minf(a.size.x, a.size.z)
				if a.end.y < 0.15 and a.size.y < 0.35:
					continue   # piso, tapete, soleira
				if a.end.y < -0.05 and a.size.y < 0.6:
					continue   # água
				if lx >= 1.0 and sx <= 0.6 and a.size.y >= 2.0:
					continue   # parede e módulo de parede
				if lx >= 1.5 and sx <= 0.36:
					continue   # arremate comprido da parede (rodapé, cornija, verga fina)
				if a.size.y < 0.5 and a.position.y >= 2.3:
					continue   # forro, viga
				if a.position.y >= 2.5 and lx > 4.0:
					continue   # r34: telhado por fora (a célula juntava o telhado com o tapete e o chão raso virava obstáculo)
				var pele := false
				for pl: Array in planos:
					var nn: Vector3 = pl[0]
					var cc := a.get_center()
					var dist := absf((cc.x if absf(nn.x) > 0.5 else cc.z) - float(pl[1]))
					var esp := a.size.x if absf(nn.x) > 0.5 else a.size.z
					if dist < 0.3 and esp <= 0.4 and a.size.y >= 1.0:
						pele = true   # pilar de janela/porta embutido na parede: é a parede
				if pele:
					continue
				if lx > 30.0:
					continue   # mar, terra, horizonte
				var f: PackedVector3Array = mi.mesh.get_faces()
				var xf := mi.global_transform
				for t in range(0, f.size(), 3):
					var v0 := xf * f[t]
					var v1 := xf * f[t + 1]
					var v2 := xf * f[t + 2]
					var tam_t := maxf(v0.distance_to(v1), maxf(v1.distance_to(v2), v2.distance_to(v0)))
					var nn := clampi(int(tam_t / 0.25) + 1, 1, 24)
					for ia in nn + 1:
						for ib in nn + 1 - ia:
							var u := float(ia) / nn
							var w := float(ib) / nn
							var q := v0 + (v1 - v0) * u + (v2 - v0) * w
							var key := Vector2i(int(floor(q.x / 0.4)), int(floor(q.z / 0.4)))
							if celulas.has(key):
								var mm: Vector2 = celulas[key]
								celulas[key] = Vector2(minf(mm.x, q.y), maxf(mm.y, q.y))
							else:
								celulas[key] = Vector2(q.y, q.y)
			var lst: Array = []
			for key: Vector2i in celulas.keys():
				var mm2: Vector2 = celulas[key]
				lst.append([snappedf(key.x * 0.4, 0.01), snappedf(mm2.x, 0.01), snappedf(key.y * 0.4, 0.01),
					snappedf(key.x * 0.4 + 0.4, 0.01), snappedf(maxf(mm2.y, mm2.x + 0.02), 0.01), snappedf(key.y * 0.4 + 0.4, 0.01)])
			out[tam] = lst
			print("DECO %s %s caixas=%d" % [cen, tam, lst.size()])
			sala.queue_free()
			await get_tree().process_frame
		var f := FileAccess.open("res://dados/cenarios/deco/%s.json" % cen, FileAccess.WRITE)
		f.store_string(JSON.stringify(out))
		f.close()
	get_tree().quit()


## ≥ 200 contratos por ataque × tamanho × cenário: nenhuma prova com o centro dentro/embaixo de uma caixa de
## decoração, e toda prova com um ponto de pé alcançável (chão livre a 0,6–2,0 m) e linha de visão livre até ela.
func _deco_livre() -> void:
	var total := 0
	var falhas := 0
	var exemplos: Array = []
	var por_cat := {}
	for cen: String in DECO_CENARIOS:
		if lab.has("deco-cen") and str(lab["deco-cen"]) != cen:
			continue
		Cenario._deco_cache.clear()
		for tam: String in ["P", "M", "G"]:
			if not Cenario.tem_tamanho(cen, tam):
				continue
			var cd := Cenario.de(cen, tam)
			var deco_t: Dictionary = Cenario.deco_grade(Cenario.deco_lista(cen, tam))   # as células medidas, com ou sem uso na geração
			var por_ataque := {"slime": 0, "dragao": 0, "roubo": 0}
			var sd := 0
			var dia_t := ["P", "M", "G"].find(tam)
			while (por_ataque.values().min() as int) < 200 and sd < 3000:
				sd += 1
				var c := Gerador.gerar_seed(hash([cen, tam, sd]), dia_t, [], cen)
				por_ataque[c["sinistro"]] = int(por_ataque[c["sinistro"]]) + 1
				for p: Dictionary in c["provas"]:
					if str(p.get("sup", "")) == "teto" or bool(p.get("fixo", false)) or p.has("canteiro"):
						continue   # lugar fixo de propósito (o bote na carreira, a grade, a maresia; r32: a prova no canteiro do jardim da Torre, entre as plantas): é desenho do nível
					total += 1
					var motivo := _deco_falha(p, deco_t, cd)
					if motivo != "":
						falhas += 1
						var kk := "%s/%s/%s" % [cen, str(p["tipo"]), motivo]
						por_cat[kk] = int(por_cat.get(kk, 0)) + 1
						if exemplos.size() < int(lab.get("deco-ex", "12")):
							exemplos.append("%s %s %s %s %s" % [cen, tam, p["nome"], (p["pos"] as Vector3).snapped(Vector3.ONE * 0.01), motivo])
	print("TESTE deco_livre %s provas=%d falhas=%d %s" % ["OK" if falhas == 0 else "FALHOU", total, falhas, " | ".join(exemplos)])
	print("DECO_CAT %s" % JSON.stringify(por_cat))
	get_tree().quit()


func _celulas_perto(g: Dictionary, a: Vector2, b: Vector2, m: float) -> Array:
	var out: Array = []
	for ix in range(int(floor((minf(a.x, b.x) - m) / 0.4)), int(floor((maxf(a.x, b.x) + m) / 0.4)) + 1):
		for iz in range(int(floor((minf(a.y, b.y) - m) / 0.4)), int(floor((maxf(a.y, b.y) + m) / 0.4)) + 1):
			out.append_array(g.get(Vector2i(ix, iz), []))
	return out


func _deco_falha(p: Dictionary, grade: Dictionary, cd: Dictionary) -> String:
	var pos: Vector3 = p["pos"]
	var parede := str(p.get("sup", "chao")) != "chao"
	var n: Vector3 = p.get("normal", Vector3.UP)
	var p2 := Vector2(pos.x, pos.z)
	for a: AABB in _celulas_perto(grade, p2, p2, 0.5):
		if parede:
			var c := AABB(pos + n * 0.12 - Vector3(0.05, 0.05, 0.05), Vector3(0.1, 0.1, 0.1))
			if a.intersects(c):
				return "atras_de_deco"
		elif pos.x > a.position.x and pos.x < a.end.x and pos.z > a.position.z and pos.z < a.end.z 				and a.end.y > pos.y + 0.06 and a.position.y < pos.y + (1.25 if str(p["tipo"]) == "mancha" else 0.95) 				and not (a.size.y < 0.2 and a.end.y < pos.y + 0.35):
			return "dentro_ou_embaixo"   # (a célula da própria superfície onde a prova está não conta: +6 cm)
	# ponto de pé alcançável com linha de visão (2D, à altura do olho): 16 direções × 3 distâncias
	var alvo := Vector2(pos.x, pos.z) + (Vector2(n.x, n.z) * 0.3 if parede else Vector2.ZERO)
	for dist: float in [0.9, 1.4, 2.0]:
		for k in 16:
			var q := alvo + Vector2(cos(TAU * k / 16.0), sin(TAU * k / 16.0)) * dist
			var na_sala := false
			for sl: Dictionary in (cd["salas"] as Dictionary).values():   # r32: o jogador fica de pé também onde não nasce prova ("fora" da Torre P)
				if (sl["rect"] as Rect2).grow(-0.25).has_point(q) and not sl.has("virtual_dx"):
					na_sala = true
			if not na_sala:
				continue
			var livre := true
			for a2: AABB in _celulas_perto(grade, q, alvo, 0.0):
				if a2.position.y < pos.y + 1.6 and a2.end.y > pos.y + 0.3 and _seg_cruza(q, alvo, a2):
					livre = false
					break
			if livre:
				return ""
	if pos.y > 2.5 or absf(pos.x) > 50.0:
		return ""   # andar de cima / sala virtual: o teste 2D não vale (o robô cobre)
	return "sem_visada"


func _seg_cruza(a: Vector2, b: Vector2, box: AABB) -> bool:
	# o segmento a→b passa pela caixa (em xz, encolhida 5 cm), sem contar o pedacinho final junto da prova
	var r := Rect2(box.position.x + 0.05, box.position.z + 0.05, box.size.x - 0.1, box.size.z - 0.1)
	if r.size.x <= 0.0 or r.size.y <= 0.0:
		return false
	for i in 20:
		var t := float(i) / 20.0 * 0.85
		if r.has_point(a.lerp(b, t)):
			return true
	return false


## r37 (D075): o quadro de ferramentas encosta na face da parede, nunca dentro dela. Para cada cenário × tamanho:
## nenhum triângulo do cenário na frente do fundo do quadro (até 6 cm, na área do quadro) e a parede atrás a
## menos de 3 cm (não fica solto no ar).
func _painel_parede() -> void:
	await get_tree().process_frame
	var falhas: Array = []
	var LG: GDScript = load("res://scripts/local/local.gd")
	var n_ok := 0
	for cen: String in DECO_CENARIOS:
		for tam: String in ["P", "M", "G"]:
			if not Cenario.tem_tamanho(cen, tam):
				continue
			var sala := Sala.new()
			get_tree().root.add_child(sala)
			sala.montar(Cenario.de(cen, tam))
			await get_tree().process_frame
			var pn := sala.find_child("painel_guardar", true, false) as Node3D
			if pn == null:
				print("PAINEL %s %s sem painel" % [cen, tam])
				sala.queue_free()
				continue
			var inv := pn.global_transform.affine_inverse()
			var dentro := 0
			var dono_d := ""
			var atras := -1.0
			for c: Node in sala.find_children("*", "MeshInstance3D", true, false):
				var mi := c as MeshInstance3D
				if mi.mesh == null or not mi.is_visible_in_tree() or pn.is_ancestor_of(mi):
					continue
				var f: PackedVector3Array = mi.mesh.get_faces()
				var xf := inv * mi.global_transform
				var frente := AABB(Vector3(-0.55, 0.08, 0.004), Vector3(1.1, 0.64, 0.25))
				var tras := AABB(Vector3(-0.55, 0.08, -0.25), Vector3(1.1, 0.64, 0.254))
				for t in range(0, f.size(), 3):
					var a := xf * f[t]
					var b := xf * f[t + 1]
					var d := xf * f[t + 2]
					if bool(LG.call("_as_tri_corta", frente, a, b, d)):
						dentro += 1
						dono_d = str(sala.get_path_to(mi))
					elif bool(LG.call("_as_tri_corta", tras, a, b, d)):
						atras = maxf(atras, maxf(a.z, maxf(b.z, d.z)))
			var ok := dentro == 0 and atras > -0.03
			if ok:
				n_ok += 1
			else:
				falhas.append("%s %s dentro=%d (%s) parede_atras_z=%.3f pos=%s" % [cen, tam, dentro, dono_d, atras, pn.global_position.snapped(Vector3.ONE * 0.01)])
			print("PAINEL %s %s dentro=%d parede_atras_z=%.3f pos=%s %s" % [cen, tam, dentro, atras, pn.global_position.snapped(Vector3.ONE * 0.01), dono_d])
			sala.queue_free()
			await get_tree().process_frame
	print("TESTE painel_parede %s ok=%d falhas=%s" % ["OK" if falhas.is_empty() else "FALHOU", n_ok, falhas])
	get_tree().quit()


## r25: testes da meta entre contratos (sem tela). --lab-teste=chamados | migracao
func _teste_meta(nome: String) -> void:
	match nome:
		"deco_dump":
			_deco_dump()
			return
		"deco_livre":
			_deco_livre()
			return
		"painel_parede":
			_painel_parede()
			return
		"dano_giro":
			# r32 (D073): todo dano de parede, nos 5 cenários, olha para fora da parede (a frente +Z = a normal),
			# e só o estado estragado fica torto (consertado = sem torto)
			var n_ok := 0
			var falhas_g: Array = []
			for cen: String in DECO_CENARIOS:
				for tam: String in ["P", "M", "G"]:
					if not Cenario.tem_tamanho(cen, tam):
						continue
					for sd in range(1, 121):
						var c := Gerador.gerar_seed(hash([cen, tam, sd, "giro"]), ["P", "M", "G"].find(tam), [], cen)
						for p: Dictionary in c["provas"]:
							if str(p["tipo"]) != "dano" or str(p.get("sup", "chao")) in ["chao", "teto"]:
								continue
							var dn := Dano.new()
							dn.setup(p, null, Color.WHITE)
							get_tree().root.add_child(dn)
							dn._aplicar(1.0)
							var n: Vector3 = p["normal"]
							var fz := Basis.from_euler(dn.rotation).z.normalized()
							if fz.dot(Vector3(n.x, 0, n.z).normalized()) < 0.95:
								if falhas_g.size() < 10:
									falhas_g.append("%s %s %s n=%s z=%s rot=%s" % [cen, tam, p["nome"], n, fz.snapped(Vector3.ONE * 0.01), dn.rotation_degrees])
							else:
								n_ok += 1
							dn.queue_free()
			print("TESTE dano_giro %s ok=%d falhas=%s" % ["OK" if falhas_g.is_empty() else "FALHOU", n_ok, falhas_g])
			get_tree().quit()
			return
		"chamados":
			# 3 chamados (4 com Contrato Duplo): o 1º do capítulo, os outros de cenários abertos; o 3º arriscado;
			# o pedido leva a dificuldade do lugar; escolher o 2º leva ao lugar dele; o capítulo abre o cenário
			var ops := contratos_da_mesa()
			var cap := Narrativa.cenario_do_capitulo(Narrativa.capitulo_n(semana))
			var ok := ops.size() == (4 if tem("contrato_duplo") else 3)
			ok = ok and str(ops[0]["cenario"]) == (cap if Cenario.existe(cap) else "forja")
			ok = ok and abertos.has(str(ops[0]["cenario"]))
			var lugares: Array = []
			for k in ops.size():
				var o: Dictionary = ops[k]
				lugares.append(str(o["cenario"]))
				ok = ok and abertos.has(str(o["cenario"]))
				var dif := float(Cenario._bruto(str(o["cenario"])).get("dificuldade", 1.0))
				ok = ok and absf(float(o["mult_valor"]) - dif) < 0.001
			ok = ok and bool(ops[2].get("arriscado", false))
			var ataques := {}
			for o: Dictionary in ops.slice(0, 3):
				ataques[str(o["sinistro"])] = true
			ok = ok and ataques.size() >= 2
			if ops.size() > 3:
				ok = ok and bool(ops[3].get("duplo", false))
			escolher_contrato(1)
			ok = ok and contrato == ops[1]
			# a mesa de outro dia muda os lugares, mas só entre os abertos
			var var_lugares := {}
			for d2 in 12:
				run_seed += 1
				contrato_novo = true
				var at2 := {}
				for o: Dictionary in contratos_da_mesa().slice(0, 3):
					at2[str(o["sinistro"])] = true
				ok = ok and at2.size() >= 2   # r26: nunca 3 chamados do mesmo ataque
				for o: Dictionary in contratos_da_mesa():
					var_lugares[str(o["cenario"])] = true
					ok = ok and abertos.has(str(o["cenario"]))
			print("TESTE chamados %s n=%d capitulo=%s lugares=%s abertos=%s vistos_12_mesas=%s" % ["OK" if ok else "FALHOU",
				ops.size(), cap, ",".join(lugares), ",".join(abertos), ",".join(var_lugares.keys())])
		"migracao":
			# save da árvore r2 com nós do Almoxarifado vira ferramentas da loja (o save do jogador é guardado e devolvido)
			var guardado := FileAccess.get_file_as_string(SAVE) if FileAccess.file_exists(SAVE) else ""
			var f := FileAccess.open(SAVE, FileAccess.WRITE)
			f.store_string(JSON.stringify({"economias": 100, "arvore": 2, "nos": ["balde", "esfregao3", "fole_bolso", "martelo_pesado", "carrinho", "lupa"]}))
			f.close()
			ferr = {}
			maleta = []
			nos = {}
			lab.erase("sem-save")
			carregar()
			var ok := nivel("balde") == 0 and nivel("esfregao") == 2 and nivel("fole") == 2 and nivel("martelo") == 1 				and nivel("carrinho") == 0 and maleta.size() == 2 and tem("lupa") and not nos.has("balde")
			var gravado: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(SAVE))
			ok = ok and int(gravado.get("arvore", 0)) == 3
			print("TESTE migracao %s ferr=%s maleta=%s nos=%s arvore_gravada=%d" % ["OK" if ok else "FALHOU", JSON.stringify(ferr),
				",".join(maleta), ",".join(nos.keys()), int(gravado.get("arvore", 0))])
			if guardado != "":
				var g := FileAccess.open(SAVE, FileAccess.WRITE)
				g.store_string(guardado)
				g.close()
			else:
				DirAccess.remove_absolute(ProjectSettings.globalize_path(SAVE))
		"mansao_onda_fechavel":
			# r29 (mansao-r2 §3): 3 acontecimentos × P/M × 12 sementes. Toda prova da onda N tem ralo, fogo e lugar
			# de guardar numa ala aberta até N; o artefato nasce no térreo (onda 1); nenhuma prova no pátio; e em toda
			# onda ≥ 25% das provas têm destino em outra ala (o cruzamento)
			var ok := true
			var n := 0
			var piores: Array = []
			for dia2 in 2:
				for sd in range(1, 37):
					var c := Gerador.gerar_seed(sd * 7919, dia2, [], "mansao")
					n += 1
					if (c["artefato"] as Dictionary).has("andar"):
						ok = false
						piores.append("artefato em cima s=%d" % sd)
					var por_onda := {1: [0, 0], 2: [0, 0]}
					for p: Dictionary in c["provas"]:
						if p.has("grude_de"):
							continue   # r30 (CR-06): a poça de grude é parte do objeto grudado (um objeto, uma regra): conta 1 vez, no objeto
						var pp: Vector3 = p["pos"]
						if p.has("normal") and str(p.get("sup", "")) not in ["chao", "teto"]:
							pp += (p["normal"] as Vector3) * 0.25   # prova de parede: o ponto dentro da sala
						var ala: String = str(p.get("andar", Cenario.sala_de(Cenario.de("mansao", ["P", "M"][dia2]), Vector2(pp.x, pp.z))))
						if ala in ["fora", "servico"]:
							ok = false
							piores.append("prova no %s s=%d" % [ala, sd])
						var w := 2 if p.has("andar") else 1
						# destino: resto → lareira (salão) ou pia (cozinha); fogo → lareira; guardar ferramenta → cozinha; outros → salão
						var dest := ala
						match str(p["tipo"]):
							"queimar":
								dest = "salao"
							"guardar":
								dest = {"ferramenta": "cozinha", "pasta": "escritorio"}.get(str(p.get("classe", "")), "salao")   # r31b: a pasta vai à estante do escritório
							"resto":
								dest = "salao" if ala in ["salao"] else "cozinha"
						if w == 1 and dest in ["galeria", "escritorio"]:
							ok = false
							piores.append("destino fechado %s s=%d" % [p["nome"], sd])
						(por_onda[w] as Array)[0] += 1
						if dest != ala:
							(por_onda[w] as Array)[1] += 1
					for w2: int in [1, 2]:
						var tot: int = (por_onda[w2] as Array)[0]
						if tot > 0 and float((por_onda[w2] as Array)[1]) / tot < 0.25:
							ok = false
							piores.append("onda %d cruza %d/%d s=%d dia=%d %s" % [w2, (por_onda[w2] as Array)[1], tot, sd, dia2, c["sinistro"]])
			print("TESTE mansao_onda_fechavel %s contratos=%d falhas=%d %s" % ["OK" if ok else "FALHOU", n, piores.size(), ", ".join(piores.slice(0, 6))])
		"horas":
			# r27: o laudo limpo com sobra no relógio vai para o banco de horas (com teto); sujo, não
			var t1 := Laudo.horas_do_turno(60.0, 0.9, "")
			var t2 := Laudo.horas_do_turno(60.0, 0.5, "")
			var t3 := Laudo.horas_do_turno(8.0, 0.95, "")
			var teto := Feel.i("horas_teto")
			var ok := t1 == teto and t2 == 0 and t3 == int(floor(8.0 * Feel.f("horas_por_s")))
			var h0 := horas
			fim_contrato({"comissao": 300, "horas": t1, "verbos": {}})
			ok = ok and horas == h0 + t1 and int(comissoes[-1]) == 300
			print("TESTE horas %s sobra60_limpo=%d sobra60_sujo=%d sobra8=%d teto=%d banco=%d" % ["OK" if ok else "FALHOU", t1, t2, t3, teto, horas])
		"metas":
			# r27: fatia paga na proporção, sem repetir o já pago; a 100% o Coach triplica; 1 troca por semana
			metas_ativas = []
			var ok := pegar_meta("manchas") and pegar_meta("pregos") and pegar_meta("restos") and not pegar_meta("guardados")
			var alvo0 := meta_alvo("manchas")
			var premio: int = int((Feel.FEEL["metas"]["manchas"] as Array)[1])
			var n12 := int(round(alvo0 * 0.12))
			var h0 := horas
			fim_contrato({"comissao": 0, "horas": 0, "verbos": {"manchas": n12}})
			var pago1 := horas - h0
			ok = ok and pago1 == int(floor(n12 * meta_taxa("manchas")))
			fim_contrato({"comissao": 0, "horas": 0, "verbos": {}})
			ok = ok and horas - h0 == pago1
			fim_contrato({"comissao": 0, "horas": 0, "verbos": {"manchas": alvo0 - n12}})
			ok = ok and horas - h0 == premio and meta_alvo("manchas") == alvo0 * 3
			var rel := coach_relato.duplicate()
			ok = ok and rel.size() >= 2
			ok = ok and largar_meta("restos") and not largar_meta("pregos")
			ok = ok and pegar_meta("guardados")
			print("TESTE metas %s alvo0=%d n12=%d fatia12=%dh total=%dh premio=%d alvo_novo=%d ativas=%s oferta=%s" % ["OK" if ok else "FALHOU",
				alvo0, n12, pago1, horas - h0, premio, meta_alvo("manchas"), ",".join(metas_ativas), ",".join(metas_oferta())])
			for r: String in rel:
				print("COACH ", r)
		"carreira":
			# r27: a árvore compra com horas e recusa coroas
			economias = 99999
			horas = 0
			var ok := not comprar("lupa") and not tem("lupa")
			horas = Feel.i("custo_lupa")
			ok = ok and comprar("lupa") and horas == 0 and economias == 99999
			print("TESTE carreira %s custo_lupa=%dh economias=%d horas=%d" % ["OK" if ok else "FALHOU", Feel.i("custo_lupa"), economias, horas])
	get_tree().quit()


## Regra da jam: o jogo responde ao redimensionar. --lab-resize=1000x750 --lab-shot=<png>
func _teste_resize() -> void:
	await get_tree().create_timer(1.0).timeout
	var p: PackedStringArray = str(lab["resize"]).split("x")
	DisplayServer.window_set_size(Vector2i(int(p[0]), int(p[1])))
	await get_tree().create_timer(0.6).timeout
	print("RESIZE janela=%s viewport=%s" % [DisplayServer.window_get_size(), get_viewport().get_visible_rect().size])
	if lab.has("shot"):
		get_viewport().get_texture().get_image().save_png(str(lab["shot"]))
		print("RESIZE shot ", lab["shot"])
	get_tree().quit()


## Sonda de tempo de quadro (lab): mede os N quadros depois de um evento. --lab-quadros
var _ft_ult := 0
var _ft_hist: Array = []          # últimos quadros (ms), para o "antes"
var _ft_med: Array = []           # [rotulo, restam, lista]


var _log_buf: PackedStringArray = []


## Log de laboratório: só imprime em modo lab. Com --lab-quadros, guarda e imprime no fim
## (print no console custa 10–30 ms por linha no Windows e falsearia a medida).
func log_lab(msg: String) -> void:
	if lab.is_empty():
		return
	if lab.has("quadros"):
		_log_buf.append(msg)
	else:
		print(msg)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_PREDELETE:
		if not _log_buf.is_empty():
			print("
".join(_log_buf))
			_log_buf.clear()


class _Marca extends Node:
	var j: Node
	var fim := false
	func _process(_d: float) -> void:
		if fim:
			j.set("_t_fim", Time.get_ticks_usec() - int(j.get("_t_ini")))
		else:
			j.set("_t_ini", Time.get_ticks_usec())
	func _physics_process(_d: float) -> void:
		if not fim:
			j.set("_t_fis0", Time.get_ticks_usec()) if j.get("_t_fis0") == 0 else null
		else:
			j.set("_t_fis1", Time.get_ticks_usec())
var _t_ini := 0
var _t_fim := 0
var _t_fis0 := 0
var _t_fis1 := 0
var _marcas := false


func medir_quadros(rotulo: String, n := 20) -> void:
	if lab.has("quadros") and not _marcas:
		_marcas = true
		for f in [false, true]:
			var m := _Marca.new()
			m.j = self
			m.fim = f
			m.process_priority = 1000 if f else -1000
			m.process_physics_priority = 1000 if f else -1000
			m.process_mode = Node.PROCESS_MODE_ALWAYS
			add_child(m)
	if lab.has("quadros"):
		_ft_med.append([rotulo, n, []])


var _caber_t := 0.0


var _fps_dts: Array = []


func _process(delta: float) -> void:
	_medir_gpu()
	if lab.has("fps") and Time.get_ticks_msec() > 4000:
		# lab r26: --lab-fps=N mede N s de quadros (tempo real) a partir de 4 s e imprime a média e o p95
		_fps_dts.append(delta)
		var soma := 0.0
		for x: float in _fps_dts:
			soma += x
		if soma >= float(lab["fps"]):
			var o := _fps_dts.duplicate()
			o.sort()
			var rb := get_tree().root.find_children("*", "RigidBody3D", true, false)
			var acordados := rb.filter(func(b: Node) -> bool: return not (b as RigidBody3D).sleeping)
			var cs := get_tree().root.find_children("*", "CollisionShape3D", true, false).size()
			var proc_nos := 0
			var fis_nos := 0
			for n2: Node in get_tree().root.find_children("*", "", true, false):
				if n2.is_processing():
					proc_nos += 1
				if n2.is_physics_processing():
					fis_nos += 1
			var lc := get_tree().root.find_child("Local", true, false)
			if lc and lc.get("perf_us") is Dictionary:
				var pu: Dictionary = lc.get("perf_us")
				var nn := maxi(1, int(pu.get("n", 1)))
				print("PERF3 " + " ".join(pu.keys().filter(func(k: String) -> bool: return k != "n").map(func(k: String) -> String: return "%s=%.2fms" % [k, float(pu[k]) / nn / 1000.0])))
			if lab.has("perf-malhas"):
				var cont := {}
				for mi3: Node in get_tree().root.find_children("*", "MeshInstance3D", true, false):
					var no3: Node = mi3
					while no3.get_parent() and no3.get_parent().get_parent() and str(no3.get_parent().get_parent().name) != "Local":
						no3 = no3.get_parent()
					var chave := str(no3.name).rstrip("0123456789").trim_prefix("@").trim_suffix("@")
					cont[chave] = int(cont.get(chave, 0)) + 1
				var ks := cont.keys()
				ks.sort_custom(func(a: String, b: String) -> bool: return int(cont[a]) > int(cont[b]))
				print("PERF-MALHAS " + " ".join(ks.slice(0, 25).map(func(k: String) -> String: return "%s=%d" % [k, cont[k]])))
			print("PERF2 rigidos=%d acordados=%d formas=%d nos_process=%d nos_physics=%d" % [rb.size(), acordados.size(), cs, proc_nos, fis_nos])
			print("PERF process_ms=%.2f physics_ms=%.2f draw_calls=%d prims=%d objetos=%d" % [Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0,
				Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS) * 1000.0, Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME),
				Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME), Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)])
			print("FPS media=%.1f quadro_ms=%.2f p95_ms=%.2f n=%d" % [o.size() / soma, soma / o.size() * 1000.0, float(o[int(o.size() * 0.95)]) * 1000.0, o.size()])
			lab.erase("fps")
	_caber_t -= delta
	if _caber_t <= 0.0:
		_caber_t = 0.25
		UI.caber_tudo(get_tree().root)
	if lab.has("quadros"):
		var agora := Time.get_ticks_usec()
		if _ft_ult > 0:
			var ms := (agora - _ft_ult) / 1000.0
			_ft_hist.append(ms)
			if _ft_hist.size() > 30:
				_ft_hist.pop_front()
			for m: Array in _ft_med:
				if m.size() < 4:
					m.append([])
				(m[3] as Array).append("fis%.1f proc%.1f" % [(_t_fis1 - _t_fis0) / 1000.0, _t_fim / 1000.0])
				_t_fis0 = 0
				(m[2] as Array).append(ms)
				m[1] = int(m[1]) - 1
				if int(m[1]) <= 0:
					var lst: Array = m[2]
					var antes: Array = _ft_hist.slice(0, maxi(_ft_hist.size() - lst.size(), 0))
					_log_buf.append("QUADROS %s pior=%.1f ms media_antes=%.1f ms lista=%s" % [m[0], lst.max(), _media(antes), lst.map(func(x: float) -> String: return "%.1f" % x)] + "
   proc/fis ms: " + str((m[3] as Array).slice(0, 7)))
			_ft_med = _ft_med.filter(func(m: Array) -> bool: return int(m[1]) > 0)
		_ft_ult = agora
	if _hitstop > 0.0:
		_hitstop -= delta / maxf(Engine.time_scale, 0.0001)
		if _hitstop <= 0.0:
			Engine.time_scale = 1.0


func _media(a: Array) -> float:
	if a.is_empty():
		return 0.0
	var s := 0.0
	for x: float in a:
		s += x
	return s / a.size()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("debug"):
		get_tree().call_group("debug_ui", "alternar_debug")


## Congela o jogo por alguns quadros (hitstop). Conta tempo sem escala, logo funciona no Movie Maker.
func hitstop(seg: float) -> void:
	_hitstop = maxf(_hitstop, seg)
	Engine.time_scale = 0.02


func ir(nome: String) -> void:
	call_deferred("_ir", nome)


func _ir(nome: String) -> void:
	get_tree().paused = false
	Engine.time_scale = 1.0
	_hitstop = 0.0
	if tela != null and is_instance_valid(tela):
		tela.queue_free()
	var s: GDScript = load("res://scripts/telas/%s.gd" % nome) if nome != "local" else load("res://scripts/local/local.gd")
	tela = s.new()
	tela.name = nome.capitalize()
	get_tree().root.add_child(tela)
	get_tree().current_scene = tela
	print("TELA ", nome, " t=%.2f" % (Time.get_ticks_msec() / 1000.0), " quadro=", Engine.get_frames_drawn())


# ---------- run ----------

func novo_contrato() -> void:
	if lab.has("contrato-seed"):
		contrato = Gerador.gerar_seed(int(lab["contrato-seed"]), dia, clausulas, Cenario.da_semana(semana, int(lab["contrato-seed"])))
	else:
		contrato = Gerador.gerar(semana, dia, run_seed, clausulas)
	contrato_novo = false
	if lab.has("duplo"):
		contrato = Gerador.gerar_duplo(int(lab.get("contrato-seed", "2")), dia, clausulas, Cenario.da_semana(semana, 2))   # lab r12: contrato duplo direto no local
	if lab.has("dono"):
		_talvez_dono(contrato, "")
	if lab.has("bonus"):
		contrato["bonus"] = str(lab["bonus"])
	print("CONTRATO semana=%d dia=%d sinistro=%s tamanho=%s seed=%d pedido=%d provas=%d tempo=%d cenario=%s segurado=%s" % [
		semana, dia, contrato["sinistro"], contrato["tamanho"], contrato["seed"], contrato["pedido"],
		(contrato["provas"] as Array).size(), int(contrato["tempo"]), contrato.get("cenario", "?"), Narrativa.seg_id(contrato)])
	var cont := {}
	for pv: Dictionary in contrato["provas"]:
		cont[pv["tipo"]] = int(cont.get(pv["tipo"], 0)) + 1
		if pv.has("grudado"):
			cont["grudado"] = int(cont.get("grudado", 0)) + 1   # r30: o robô reserva 2 idas ao ralo por grudado
	print("CONTAGEM ", JSON.stringify(cont), " pregos=", (contrato["provas"] as Array).map(func(pv: Dictionary) -> int: return int(pv.get("pregos", 0))))


## r4: capítulos vêm de res://dados/capitulos.json (um por semana; repete o último).
func capitulo_txt() -> String:
	# r5: o nome vem da narrativa (res://dados/narrativa.json, "capitulos")
	var n := Narrativa.capitulo(semana)
	return n if n != "" else Txt.t("capitulo", [semana, "?"])


## r5: pistas secretas guardadas no bolso (pontos de narrativa; persistem no save).
var pistas: Array = []
var abertura_vista := false
var episodio_pendente := ""
var fotos: Array = []            # r7: artefatos com dono entregues na carroça (fotos no quadro; salvo)
var donos_vistos: Array = []     # r7: artefatos com dono já sorteados (sem repetir até esgotar; salvo)
var interrog_pendente: Array = []   # r7: interrogatórios a tocar na volta ao escritório   # a abertura toca no 1º "Jogar" de cada run


func guardar_pista(id: String) -> void:
	if not pistas.has(id):
		pistas.append(id)
	print("PISTA guardada %s total=%d" % [id, pistas.size()])
	salvar()


## r25 (M1, D051): Quadro de Chamados. 3 chamados na mesa: o 1º é do cenário do capítulo; o 2º e o 3º vêm de
## cenários já abertos (que não somem quando o capítulo vira); o 3º é o arriscado. Com o nó Contrato Duplo,
## um 4º chamado, duplo. O pedido de cada um já vem escalado pela dificuldade do lugar (Gerador, "dificuldade").
var _opcoes: Array = []
var _opcoes_chave := ""


func cenario_do_capitulo() -> String:
	return Cenario.da_semana(semana, hash([run_seed, semana]))


## O cenário do capítulo entra na lista dos abertos (e fica lá; a lista vai no save).
## r28: cenários novos em greybox entram abertos no quadro (o dono joga sem esperar o capítulo)
const ABERTOS_GREYBOX := ["porto", "mansao"]


func abrir_cenario_do_capitulo() -> void:
	for g: String in ABERTOS_GREYBOX:
		if Cenario.existe(g) and not abertos.has(g):
			abertos.append(g)
	var c0 := Narrativa.cenario_do_capitulo(Narrativa.capitulo_n(semana))
	if not Cenario.existe(c0):
		c0 = "forja"
	if not abertos.has(c0):
		abertos.append(c0)
		print("CENARIO aberto %s abertos=%s" % [c0, ",".join(abertos)])
		salvar()


## Sorteia o lugar de um chamado entre os abertos (evita `evitar` se houver outro).
func _cen_chamado(sd: int, evitar := "") -> String:
	var lab_c := str(lab.get("cenario", ""))
	if Cenario.existe(lab_c):
		return lab_c
	var tam_d: String = ["P", "M", "G"][clampi(dia, 0, 2)]
	var pool: Array = abertos.filter(func(x: String) -> bool: return Cenario.existe(x) and Cenario.tem_tamanho(x, tam_d))
	if pool.is_empty():
		return cenario_do_capitulo()
	if pool.size() > 1 and pool.has(evitar):
		pool.erase(evitar)
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([sd, "chamado"])
	return str(pool[rng.randi_range(0, pool.size() - 1)])


func contratos_da_mesa() -> Array:
	var chave := "%d-%d-%d" % [run_seed, semana, dia]
	if _opcoes_chave != chave:
		_opcoes_chave = chave
		abrir_cenario_do_capitulo()
		var a := contrato_do_dia()
		var cap: String = str(a.get("cenario", "forja"))
		var s2 := hash([run_seed, semana, dia, "chamado2"])
		# r26 (D055): a mesa nunca sai com um ataque só: o 2º chamado tem ataque diferente do 1º
		var cen2 := _cen_chamado(s2, cap)
		var b := Gerador.gerar_seed(s2, dia, clausulas, cen2)
		for k in 12:
			if str(b["sinistro"]) != str(a["sinistro"]):
				break
			s2 = hash([s2, "outro_ataque"])
			b = Gerador.gerar_seed(s2, dia, clausulas, cen2)
		var s3 := hash([run_seed, semana, dia, "arriscado"])
		var c3 := Gerador.gerar_seed(s3, dia, clausulas, _cen_chamado(s3))
		Gerador.tornar_arriscado(c3)
		c3["arriscado"] = true
		_talvez_dono(a, "")
		_talvez_dono(b, str((a["artefato"] as Dictionary).get("dono_id", "")))
		_talvez_dono(c3, str((b["artefato"] as Dictionary).get("dono_id", "")))
		_opcoes = [a, b, c3]
		if tem("contrato_duplo"):
			# r12: acontecimento duplo (os kits de 2 acontecimentos somados); r25: é o 4º chamado
			var sd := hash([run_seed, semana, dia, "duplo"])
			var d2 := Gerador.gerar_duplo(sd, dia, clausulas, _cen_chamado(sd))
			_talvez_dono(d2, "")
			_opcoes.append(d2)
		print("CHAMADOS %s" % JSON.stringify(_opcoes.map(func(x: Dictionary) -> String:
			return "%s/%s/%d%s" % [x.get("cenario", "?"), x["sinistro"], int(x["pedido"]), "/arriscado" if x.get("arriscado", false) else ("/duplo" if x.get("duplo", false) else "")])))
	return _opcoes


## r7 (D030): às vezes o artefato do contrato é um objeto com dono no escritório (artefatos_dono do capítulo).
func _talvez_dono(cc: Dictionary, evitar: String) -> void:
	if cc.has("dono_checado"):
		return
	cc["dono_checado"] = true
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([int(cc["seed"]), "dono"])
	var forcar := str(lab.get("dono", ""))
	if forcar == "" and rng.randf() >= Feel.f("dono_chance"):
		return
	var ad: Dictionary = Narrativa.d().get("artefatos_dono", {})
	var cap := mini(Narrativa.capitulo_n(semana), _cap_max(ad))
	var todos: Array = []
	for id: String in ad.keys():
		if id.begins_with("_"):
			continue
		if int((ad[id] as Dictionary).get("capitulo", 1)) == cap:
			todos.append(id)
	todos.sort()
	var livres := todos.filter(func(x: String) -> bool: return not donos_vistos.has(x) and x != evitar)
	if livres.is_empty():
		livres = todos.filter(func(x: String) -> bool: return x != evitar)
	if forcar != "" and ad.has(forcar):
		livres = [forcar] if evitar != forcar else []
	if livres.is_empty():
		return
	var id: String = livres[rng.randi_range(0, livres.size() - 1)]
	var art: Dictionary = cc["artefato"]
	art["dono_id"] = id
	var f: Dictionary = FORMA_DONO.get(id, {"forma": "caixa", "tam": Vector3(0.24, 0.2, 0.2), "cor": Color(0.8, 0.8, 0.8)})
	art["forma"] = f["forma"]
	art["tam"] = f["tam"]
	art["cor"] = f["cor"]
	art.erase("modelo")
	var ar := Gerador.arte_de(id, RandomNumberGenerator.new())
	if not ar.is_empty():
		# r10: cartola GGG, chinelo de casco e copinho PB do lote 1
		art["modelo"] = ar[0]
		art["forma"] = "modelo"
		art["tam"] = ar[1]
		f = {"tam": ar[1]}
	if not art.get("no_barril", false):
		var p: Vector3 = art["pos"]
		art["pos"] = Vector3(p.x, maxf(0.2, (f["tam"] as Vector3).y * 0.5 + 0.05), p.z)


const FORMA_DONO := {
	"cartola_barao": {"forma": "cilindro", "tam": Vector3(0.3, 0.34, 0.3), "cor": Color(0.16, 0.12, 0.18)},
	"chinelo_casco": {"forma": "caixa", "tam": Vector3(0.34, 0.1, 0.17), "cor": Color(0.62, 0.16, 0.2)},
	"copinho_cafe": {"forma": "cilindro", "tam": Vector3(0.14, 0.18, 0.14), "cor": Color(0.98, 0.93, 0.82)},
	"carimbo_rh": {"forma": "caixa", "tam": Vector3(0.18, 0.22, 0.12), "cor": Color(0.45, 0.3, 0.22)},
}


static func _cap_max(ad: Dictionary) -> int:
	var m := 1
	for id: String in ad.keys():
		if not id.begins_with("_"):
			m = maxi(m, int((ad[id] as Dictionary).get("capitulo", 1)))
	return m


## r7: o artefato com dono chegou à carroça: foto no quadro e interrogatório na volta.
func registrar_foto(id: String) -> void:
	if not fotos.has(id):
		fotos.append(id)
	if not interrog_pendente.has(id):
		interrog_pendente.append(id)
	print("FOTO %s total=%d" % [id, fotos.size()])
	salvar()


func escolher_contrato(i: int) -> void:
	var ops := contratos_da_mesa()
	contrato = ops[clampi(i, 0, ops.size() - 1)]
	var did := str((contrato["artefato"] as Dictionary).get("dono_id", ""))
	if did != "" and not donos_vistos.has(did):
		donos_vistos.append(did)
	contrato_novo = false
	print("CONTRATO escolhido %d sinistro=%s pedido=%d arriscado=%s" % [i, contrato["sinistro"], contrato["pedido"], contrato.get("arriscado", false)])


func contrato_do_dia() -> Dictionary:
	if contrato_novo or contrato.is_empty():
		novo_contrato()
	return contrato


func fim_contrato(res: Dictionary) -> void:
	resultado = res
	# r27: o banco de horas recebe a sobra do turno (laudo limpo) e a fatia das metas do Coach
	var mt := calcular_metas(res.get("verbos", {}), true)
	horas += int(res.get("horas", 0)) + int(mt["horas"])
	_relatar_coach(mt["linhas"])
	print("HORAS turno=%d metas=%d total=%d prog=%s" % [int(res.get("horas", 0)), int(mt["horas"]), horas, JSON.stringify(metas_prog)])
	run_contratos += 1
	comissoes.append(int(res["comissao"]))
	contrato_novo = true
	dia += 1


func depois_do_laudo() -> void:
	if dia >= 3:
		fechar_semana()
		ir("fim_semana")
	else:
		ir("clausula")


func escolher_clausula(id: String) -> void:
	if not clausulas.has(id):
		clausulas.append(id)
	print("CLAUSULA ", id)
	ir("escritorio")


func total_semana() -> int:
	var s := 0
	for c: int in comissoes:
		s += c
	return s


func fechar_semana() -> void:
	var total := total_semana()
	var promovido := total >= cota
	var ganho := total if promovido else int(round(total * Feel.f("demitido_guarda")))
	ganho = maxi(ganho, 0)
	fim = {"total": total, "cota": cota, "promovido": promovido, "ganho": ganho, "semana": semana}
	economias += ganho
	print("FIM_SEMANA semana=%d total=%d cota=%d promovido=%s ganho=%d economias=%d" % [semana, total, cota, promovido, ganho, economias])
	if promovido:
		semana += 1
		# r16 (D037): o capítulo vira a cada 2 semanas promovidas; aí toca o episódio do capítulo novo
		if Narrativa.capitulo_n(semana) != Narrativa.capitulo_n(semana - 1):
			episodio_pendente = "novo_capitulo_%d" % Narrativa.capitulo_n(semana)
	else:
		semana = 1
		abertura_vista = false
		run_seed = randi() % 100000
		run_contratos = 0
	dia = 0
	comissoes = []
	clausulas = []
	troca_usada = false   # r27: a troca de meta é por semana
	cota = calcular_cota()
	contrato_novo = true
	salvar()


## Cota da semana = Feel.cota_frac × soma dos 3 pedidos da semana (sem cláusulas),
## subindo Feel.cota_sobe por semana sobrevivida (GDD §6), com teto de 95% da soma.
func calcular_cota() -> int:
	var soma := 0
	for d in 3:
		var c: Dictionary = Gerador.gerar(semana, d, run_seed, [])
		soma += int(c["pedido"])
	if soma <= 0:
		return Feel.i("cota_inicial")
	var frac := minf(Feel.f("cota_frac") * pow(1.0 + Feel.f("cota_sobe"), semana - 1), 0.95)
	var cc := int(round(soma * frac))
	print("COTA semana=%d soma_pedidos=%d frac=%.2f cota=%d" % [semana, soma, frac, cc])
	return cc


func comprar(no: String) -> bool:
	# r27: o Plano de Carreira custa horas do banco, não coroas (custo_* em Feel está em horas)
	var custo := Feel.i(NOS[no][1])
	if nos.has(no) or horas < custo:
		return false
	horas -= custo
	nos[no] = true
	print("NO comprado ", no, " horas=", horas)
	salvar()
	return true


func tem(no: String) -> bool:
	return nos.has(no)


## r31 (D067): a porcentagem da comissão (10% de base; o Plano de Carreira sobe para 11 e 12).
func comissao_pct() -> int:
	return 12 if tem("comissao_12") else (11 if tem("comissao_11") else 10)


# ---------- r27 (D060): metas do Coach Max, pagas por fatia em horas ----------

## As 5 metas oferecidas nesta semana (das 7 de Feel.metas), sorteadas pela semana e pela run.
func metas_oferta() -> Array:
	var todas: Array = (Feel.FEEL["metas"] as Dictionary).keys()
	todas.sort()
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([run_seed, semana, "metas"])
	for i in range(todas.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var t: Variant = todas[i]
		todas[i] = todas[j]
		todas[j] = t
	var of: Array = todas.slice(0, 5)
	for m: String in metas_ativas:
		if not of.has(m):
			of.append(m)   # a ativa continua à vista, mesmo fora da oferta
	return of


func meta_alvo(id: String) -> int:
	return int(metas_alvo.get(id, (Feel.FEEL["metas"][id] as Array)[0]))


## Horas por unidade: prêmio ÷ alvo inicial. Triplicar o alvo não muda o valor de cada unidade.
func meta_taxa(id: String) -> float:
	var m: Array = Feel.FEEL["metas"][id]
	return float(m[1]) / float(m[0])


## Pegar é livre até 3; largar uma ativa gasta a troca da semana.
func pegar_meta(id: String) -> bool:
	if metas_ativas.has(id) or metas_ativas.size() >= 3 or not (Feel.FEEL["metas"] as Dictionary).has(id):
		return false
	metas_ativas.append(id)
	print("META pegou %s ativas=%s" % [id, ",".join(metas_ativas)])
	salvar()
	return true


func largar_meta(id: String) -> bool:
	if not metas_ativas.has(id) or troca_usada:
		return false
	metas_ativas.erase(id)
	troca_usada = true
	print("META largou %s ativas=%s" % [id, ",".join(metas_ativas)])
	salvar()
	return true


## Quanto as metas ativas pagam com estes verbos: {horas, linhas: [[id, antes, depois, h, triplicou, alvo, prog]]}.
## Sem `aplicar`, só calcula (o laudo mostra antes de o contrato fechar).
func calcular_metas(verbos: Dictionary, aplicar := false) -> Dictionary:
	var tot := 0
	var linhas: Array = []
	for id: String in metas_ativas:
		var n := int(verbos.get(id, 0))
		var prog := int(metas_prog.get(id, 0))
		var alvo := meta_alvo(id)
		var antes := float(prog) / alvo
		prog += n
		var devido := maxi(0, int(floor(prog * meta_taxa(id))) - int(metas_pago.get(id, 0)))
		var trip := false
		while prog >= alvo:
			alvo *= 3   # "Cem por cento? Entao eu mirei baixo."
			trip = true
		tot += devido
		linhas.append([id, antes, float(prog) / alvo, devido, trip, alvo, prog])
		if aplicar:
			metas_prog[id] = prog
			metas_pago[id] = int(metas_pago.get(id, 0)) + devido
			metas_alvo[id] = alvo
	return {"horas": tot, "linhas": linhas}


func _relatar_coach(linhas: Array) -> void:
	for l: Array in linhas:
		if int(l[3]) <= 0 and not bool(l[4]):
			continue
		if bool(l[4]):
			coach_relato.append(Txt.t("coach_100", [int(l[5]), int(l[3])]))
		else:
			var pct := int(floor(float(l[2]) * 100.0))
			coach_relato.append(Txt.t("coach_fatia", [pct, maxi(0, int(l[5]) - int(l[6])), int(l[3])]))


# ---------- r25 (D058): loja de ferramentas e maleta ----------

## Nível da ferramenta: -1 = opcional não comprada; 0 = a de hoje; 1 e 2 = melhorias.
func nivel(f: String) -> int:
	return int(ferr.get(f, -1 if OPCIONAIS.has(f) else 0))


## A ferramenta existe no local? As do núcleo vão sempre; as opcionais só se compradas e na maleta.
func leva(f: String) -> bool:
	if not OPCIONAIS.has(f):
		return true
	return nivel(f) >= 0 and maleta.has(f)


## Preço do próximo nível em coroas (-1 = já no máximo). Índice 0 = comprar (opcionais).
func preco_ferr(f: String) -> int:
	var tab: Array = Feel.FEEL["loja_" + f]
	var prox := nivel(f) + 1   # o núcleo começa no 0 (o índice 0 da tabela não se usa)
	if prox >= tab.size():
		return -1
	return int(tab[prox])


## Preço em vales do próximo nível (a moeda dos desafios entra na rodada seguinte: hoje é 0).
func preco_vale(f: String) -> int:
	var tab: Array = Feel.FEEL.get("loja_vale_" + f, [])
	var prox := nivel(f) + 1
	return int(tab[prox]) if prox < tab.size() else 0


func comprar_ferr(f: String) -> bool:
	var c := preco_ferr(f)
	if c < 0 or economias < c or vales < preco_vale(f):
		return false
	economias -= c
	vales -= preco_vale(f)
	ferr[f] = nivel(f) + 1
	if OPCIONAIS.has(f) and nivel(f) == 0 and maleta.size() < MALETA_VAGAS and not maleta.has(f):
		maleta.append(f)
	print("LOJA comprou %s nivel=%d economias=%d" % [f, nivel(f), economias])
	salvar()
	return true


func alternar_maleta(f: String) -> bool:
	if maleta.has(f):
		maleta.erase(f)
	elif OPCIONAIS.has(f) and nivel(f) >= 0 and maleta.size() < MALETA_VAGAS:
		maleta.append(f)
	else:
		return false
	print("MALETA %s" % ",".join(maleta))
	salvar()
	return true


## Save da árvore r2: o nó do ramo antigo vira a ferramenta (o maior nível vence).
func _migrar_no(n: String) -> void:
	var fn: Array = NOS_MALETA[n]
	var f: String = fn[0]
	ferr[f] = maxi(nivel(f), int(fn[1]))
	if OPCIONAIS.has(f) and not maleta.has(f) and maleta.size() < MALETA_VAGAS:
		maleta.append(f)
	print("ARVORE r2->loja: %s vira %s nivel %d" % [n, f, nivel(f)])


func tem_clausula(c: String) -> bool:
	return clausulas.has(c)


# ---------- save (user://, com fallback) ----------

func salvar() -> void:
	if lab.has("sem-save"):
		return   # r25: o robô e os testes não gravam por cima do save de quem joga
	var dados := {"economias": economias, "nos": nos.keys(), "lang": Txt.lang, "volume": volume, "fov": fov, "sens": sens, "balanco": balanco, "modo_ajuda": modo_ajuda, "pistas": pistas, "arvore": 3, "fotos": fotos, "donos_vistos": donos_vistos,
		"ferr": ferr, "maleta": maleta, "vale": vales, "abertos": abertos,
		"horas": horas, "metas_ativas": metas_ativas, "metas_prog": metas_prog, "metas_pago": metas_pago, "metas_alvo": metas_alvo,
		"troca_usada": troca_usada}
	var f := FileAccess.open(SAVE, FileAccess.WRITE)
	if f == null:
		push_warning("save indisponível: %s" % FileAccess.get_open_error())
		return
	f.store_string(JSON.stringify(dados))
	f.close()


func carregar() -> void:
	if lab.has("sem-save") or not FileAccess.file_exists(SAVE):
		_aplicar_volume()
		return
	var txt := FileAccess.get_file_as_string(SAVE)
	var d: Variant = JSON.parse_string(txt)
	if typeof(d) != TYPE_DICTIONARY:
		push_warning("save corrompido; começando do zero")
		_aplicar_volume()
		return
	var dd: Dictionary = d
	economias = int(dd.get("economias", 0))
	var arvore_v := int(dd.get("arvore", 1))
	for n: Variant in dd.get("nos", []):
		if arvore_v < 2:
			# r12: save da árvore antiga: devolve o que foi gasto
			economias += int(NOS_ANTIGOS.get(str(n), 0))
			print("ARVORE migrada: %s devolvido %d" % [n, int(NOS_ANTIGOS.get(str(n), 0))])
		elif NOS.has(str(n)):
			nos[str(n)] = true
		elif NOS_MALETA.has(str(n)):
			_migrar_no(str(n))   # r25: o ramo Almoxarifado virou a loja
	Txt.lang = clampi(int(dd.get("lang", 0)), 0, 1)
	volume = clampf(float(dd.get("volume", 0.8)), 0.0, 1.0)
	fov = clampf(float(dd.get("fov", 80.0)), 70.0, 100.0)
	sens = clampf(float(dd.get("sens", 0.12)), 0.03, 0.4)
	Feel.FEEL["fov"] = fov
	Feel.FEEL["sens"] = sens
	balanco = bool(dd.get("balanco", true))
	modo_ajuda = bool(dd.get("modo_ajuda", true))
	pistas = (dd.get("pistas", []) as Array).duplicate()
	fotos = (dd.get("fotos", []) as Array).duplicate()
	donos_vistos = (dd.get("donos_vistos", []) as Array).duplicate()
	var fd: Variant = dd.get("ferr", {})
	if typeof(fd) == TYPE_DICTIONARY:
		for f: Variant in (fd as Dictionary).keys():
			if FERR.has(str(f)):
				ferr[str(f)] = maxi(nivel(str(f)), int((fd as Dictionary)[f]))
	if dd.has("maleta"):
		maleta = []
		for f: Variant in dd["maleta"]:
			if OPCIONAIS.has(str(f)) and nivel(str(f)) >= 0 and maleta.size() < MALETA_VAGAS and not maleta.has(str(f)):
				maleta.append(str(f))
	vales = int(dd.get("vale", 0))
	abertos = (dd.get("abertos", []) as Array).duplicate()
	# r27: as economias continuam como saldo em coroas; os nós comprados continuam; o banco de horas começa em 0
	horas = int(dd.get("horas", 0))
	metas_ativas = (dd.get("metas_ativas", []) as Array).duplicate()
	metas_prog = (dd.get("metas_prog", {}) as Dictionary).duplicate()
	metas_pago = (dd.get("metas_pago", {}) as Dictionary).duplicate()
	metas_alvo = (dd.get("metas_alvo", {}) as Dictionary).duplicate()
	troca_usada = bool(dd.get("troca_usada", false))
	if arvore_v == 2:
		salvar()   # r25: grava já migrado (arvore 3)
	_aplicar_volume()


func set_volume(v: float) -> void:
	volume = v
	_aplicar_volume()


func _aplicar_volume() -> void:
	AudioServer.set_bus_volume_db(0, linear_to_db(maxf(volume, 0.0001)))


# ---------- entrada ----------

func _input_map() -> void:
	_acao("move_forward", [KEY_W, KEY_UP])
	_acao("move_back", [KEY_S, KEY_DOWN])
	_acao("move_left", [KEY_A, KEY_LEFT])
	_acao("move_right", [KEY_D, KEY_RIGHT])
	_acao("run", [KEY_SHIFT])
	_acao("jump", [KEY_SPACE])   # r23 (D045): pulo para sair de obstáculos
	_acao("interact", [KEY_E])
	_acao("cha", [KEY_T])
	_acao("lupa", [KEY_F])
	_acao("tarefas", [KEY_TAB])
	_acao("restart", [KEY_R])
	_acao("debug", [KEY_F3])
	_acao("pausa", [KEY_ESCAPE, KEY_P])
	_acao("confirmar", [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE])
	_acao("card_1", [KEY_1])
	_acao("card_2", [KEY_2])
	_acao("card_3", [KEY_3])


func _acao(nome: String, teclas: Array) -> void:
	if not InputMap.has_action(nome):
		InputMap.add_action(nome)
	for k: Key in teclas:
		var ev := InputEventKey.new()
		ev.physical_keycode = k
		InputMap.action_add_event(nome, ev)
