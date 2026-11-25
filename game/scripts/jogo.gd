extends Node
## Estado do jogo (semana, cota, cláusulas, economias, nós), navegação entre telas
## (Mapa da experiência do GDD §2), save simples, hitstop e argumentos de laboratório.

const SAVE := "user://frame_and_deny.json"
const CLAUSULAS := ["letra_miuda", "seguro_do_seguro", "fornalha_faminta", "botas_espuma", "martelo_leve", "contrato_relampago"]
# nó -> ramo e chave do custo no Feel (GDD §7)
# r12 (D034, árvore r2): 18 nós em 3 ramos; cada um destrava o seguinte no ramo (ordem desta lista)
const NOS := {
	"balde": ["maleta", "custo_balde"], "esfregao3": ["maleta", "custo_esfregao3"], "carrinho": ["maleta", "custo_carrinho"],
	"martelo_pesado": ["maleta", "custo_martelo_pesado"], "fole_bolso": ["maleta", "custo_fole_bolso"], "balde_sem_fundo": ["maleta", "custo_balde_sem_fundo"],
	"lupa": ["labia", "custo_lupa"], "culpar_gato": ["labia", "custo_culpar_gato"], "relogio_bolso": ["labia", "custo_relogio_bolso"],
	"letra_dourada": ["labia", "custo_letra_dourada"], "carimbo_ouro": ["labia", "custo_carimbo_ouro"], "contrato_duplo": ["labia", "custo_contrato_duplo"],
	"cafe": ["contatos", "custo_cafe"], "rato": ["contatos", "custo_rato"], "juninho": ["contatos", "custo_juninho"],
	"corvo": ["contatos", "custo_corvo"], "primo": ["contatos", "custo_primo"], "lareira": ["contatos", "custo_lareira"],
}
# árvore antiga (r1): quem tinha esses nós recebe o valor de volta em economias (migração do save)
const NOS_ANTIGOS := {"espuma_teimosa": 300, "tapete": 500, "hora_do_cha": 375, "culpar_gato": 625, "corvo": 375, "goblin": 750}

# persistente
var economias := 0
var nos := {}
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
var _hitstop := 0.0


func _ready() -> void:
	print("BUILD r22b")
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
	_input_map()
	carregar()
	run_seed = int(lab.get("seed", str(randi() % 100000)))
	cota = calcular_cota()
	get_tree().root.size_changed.connect(func() -> void: print("JANELA ", get_tree().root.size))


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
	ir(ir_para)
	if lab.has("resize"):
		_teste_resize()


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


func _process(delta: float) -> void:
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


## r4: dois contratos na mesa por dia; o segundo é arriscado (mais provas e pedido maior).
var _opcoes: Array = []
var _opcoes_chave := ""


func contratos_da_mesa() -> Array:
	var chave := "%d-%d-%d" % [run_seed, semana, dia]
	if _opcoes_chave != chave:
		_opcoes_chave = chave
		var a := contrato_do_dia()
		var sb := hash([run_seed, semana, dia, "arriscado"])
		var b := Gerador.gerar_seed(sb, dia, clausulas, Cenario.da_semana(semana, sb))
		Gerador.tornar_arriscado(b)
		b["arriscado"] = true
		_talvez_dono(a, "")
		_talvez_dono(b, str((a["artefato"] as Dictionary).get("dono_id", "")))
		_opcoes = [a, b]
		if tem("contrato_duplo"):
			# r12: 3º contrato com acontecimento duplo (os kits de 2 acontecimentos somados)
			var sd := hash([run_seed, semana, dia, "duplo"])
			var d2 := Gerador.gerar_duplo(sd, dia, clausulas, Cenario.da_semana(semana, sd))
			_talvez_dono(d2, "")
			_opcoes.append(d2)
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
	var custo := Feel.i(NOS[no][1])
	if nos.has(no) or economias < custo:
		return false
	economias -= custo
	nos[no] = true
	print("NO comprado ", no, " economias=", economias)
	salvar()
	return true


func tem(no: String) -> bool:
	return nos.has(no)


func tem_clausula(c: String) -> bool:
	return clausulas.has(c)


# ---------- save (user://, com fallback) ----------

func salvar() -> void:
	var dados := {"economias": economias, "nos": nos.keys(), "lang": Txt.lang, "volume": volume, "fov": fov, "sens": sens, "balanco": balanco, "modo_ajuda": modo_ajuda, "pistas": pistas, "arvore": 2, "fotos": fotos, "donos_vistos": donos_vistos}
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
	Txt.lang = int(dd.get("lang", 0))
	volume = float(dd.get("volume", 0.8))
	fov = float(dd.get("fov", 80.0))
	sens = float(dd.get("sens", 0.12))
	balanco = bool(dd.get("balanco", true))
	modo_ajuda = bool(dd.get("modo_ajuda", true))
	pistas = (dd.get("pistas", []) as Array).duplicate()
	fotos = (dd.get("fotos", []) as Array).duplicate()
	donos_vistos = (dd.get("donos_vistos", []) as Array).duplicate()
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
	_acao("interact", [KEY_E])
	_acao("cha", [KEY_T])
	_acao("lupa", [KEY_F])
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
