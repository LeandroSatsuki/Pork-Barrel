extends Node3D
## Tela 3 — Local: a forja em 1ª pessoa (GDD §3–§5). O loop: esfregar, jogar fora, consertar,
## levar o artefato. Relógio, provas que crescem, cláusulas e nós da árvore agem aqui.
## Bolsa = valor pedido inicial − pedido atual + extras (artefato e consertos perfeitos).

signal provas_alteradas

var c: Dictionary
var sala: Sala
var jog: Jogador
var hud: Hud
var provas: Array = []           # Mancha | Resto | Dano ainda abertos (fora artefato e tapete)
var restos_vivos: Array = []     # Resto (inclui artefato e tapete)
var mare: PortoMare = null       # r28: o Porto (maré e devolução ao remetente)
var onda: MansaoOnda = null      # r29: a Mansão (ralos da casa e ondas)
var artefato: Resto
var tapete: Resto
var tempo := 0.0
var pedido_inicial := 0
var pedido_atual := 0
var extra_artefato := 0
var extra_perfeito := 0
var extra_tapete := 0
var artefato_entregue := false
var acabou := false
var queimando: Resto = null     # r3: prova no fogo, esperando o fole
var _ult_bomba := -10.0
var _slots: Array = []           # r3: contornos vazios [{classe, pos, livre, no, mat}]
var erros := {"prego": 0, "fole": [], "caiu_fogo": [], "quebrou": []}   # causa escrita no laudo
var artefato_quebrado := false
var iniciado := false            # o relógio só anda depois do clique de começar (pointer lock no Web)
var dicas := false               # onboarding no 1º contrato da run
var _fez := {"esfregar": false, "fornalha": false, "martelo": false, "guardar": false, "queimar": false, "fole": false, "levar": false}
var t_local := 0.0
var cha_rest := 0.0
var cha_usado := false
var arremessos := 0
var entalados := 0
var fechadas: Array = []         # registro por prova
var _gota_t := 0.0
var _goteira: Dano
var _final := false
var _corvos: Array = []
var _boca_fogo := Vector3.ZERO   # r12: onde está queimando (fornalha, lampião ou tocha)
var _lupa_rest := 0.0
var _lupa_rec := 0.0
var _rato: Node3D
var _rato_alvo: Resto
var _rato_comer := 0.0
var _rato_barriga := 1.0


# ---------- r12: árvore r2 (efeitos no local) ----------
## Balde: perto da fornalha (balde_boca_dist) e olhando para a boca.
func perto_da_boca(p: Vector3) -> bool:
	if not sala.canais.is_empty():
		var q := ponto_canal(p)
		return q["d"] <= Feel.f("balde_boca_dist") and ((q["p"] as Vector3) - jog.cam.global_position).normalized().dot(-jog.cam.global_basis.z) > 0.6
	var para := sala.boca - jog.cam.global_position
	return Vector2(p.x - sala.boca.x, p.z - sala.boca.z).length() <= Feel.f("balde_boca_dist") 		and para.normalized().dot(-jog.cam.global_basis.z) > 0.85


## Balde: na boca da fornalha, despeja o da mão e os do balde de uma vez (arroto triplo, moedas a mais).
func despejar_balde(j: Node) -> void:
	var todos: Array = [j.segurado]
	todos.append_array(j.balde)
	j.balde.clear()
	j.segurado = null
	var n := 0
	for r: Resto in todos:
		if not is_instance_valid(r) or r.engolido:
			continue
		r.visible = true
		r.collision_layer = 4
		if not sala.canais.is_empty():
			r.global_position = ponto_canal(jog.global_position)["p"]
			_ao_canal(r)
		else:
			r.global_position = sala.boca + Vector3(0, 0.1, 0.4)
			_engolir(r)
		n += 1
	var bonus := n * Feel.i("balde_bonus")
	extra_perfeito += bonus
	for k in 3:
		get_tree().create_timer(0.15 * k).timeout.connect(Som.tocar.bind("arroto", 0.85 + 0.15 * k))
	hud.avisar(Txt.t("arroto_triplo"), UI.OURO, 1.4)
	hud.texto(hud.tela(sala.boca + Vector3(0, 0.6, 0)), "+%d" % bonus, UI.OURO)
	hud.balde(0)
	Jogo.log_lab("LAB balde despejou n=%d bonus=%d t=%.2f" % [n, bonus, t_local])


## Balde Sem Fundo: o resto some na hora (vale como jogado na fornalha).
func portal_balde(r: Resto) -> void:
	_particulas(r.global_position, Color(0.6, 0.5, 1.0), 10, 1.5)
	Som.tocar("puf", 1.3)
	_engolir(r)
	Jogo.log_lab("LAB balde sem fundo %s t=%.2f" % [r.d["nome"], t_local])


## Lupa do Corretor (F): destaca as provas restantes por lupa_t s; recarga lupa_recarga.
func usar_lupa() -> void:
	if not tem_no("lupa"):
		return
	if _lupa_rec > 0.0:
		hud.avisar(Txt.t("lupa_recarga", int(ceil(_lupa_rec))), Color(0.8, 0.8, 0.9), 0.8)
		return
	_lupa_rest = Feel.f("lupa_t")
	_lupa_rec = Feel.f("lupa_recarga")
	for p: Node in provas:
		p.brilhar(true)
	Som.tocar("ding", 1.6, -6.0)
	hud.avisar(Txt.t("lupa"), Color(0.6, 0.85, 1.0), 1.0)
	Jogo.log_lab("LAB lupa %d provas t=%.2f" % [provas.size(), t_local])


func _arvore_passo(delta: float) -> void:
	if _lupa_rec > 0.0:
		_lupa_rec -= delta
	if _lupa_rest > 0.0:
		_lupa_rest -= delta
		if _lupa_rest <= 0.0 and not _final:
			for p: Node in provas:
				p.brilhar(false)
	if _rato != null:
		_rato_passo(delta)


## r39 (CR-10 = D077, D082 item 3): portas de vão de passagem. O vento fecha uma porta aberta a cada 25–40 s
## (sorteio por porta), no máximo 2 no M e 3 no G (nenhuma no P), nunca nos 10 s depois de uma passagem do jogador.
## O robô abre a porta fechada no caminho como uma ação de 0,45 s.
var portas_vao: Array = []
var perf_us := {}   # r39f: --lab-fps soma o tempo das partes do _physics_process
var _vento_fechou := 0


func _portas_vao(delta: float) -> void:
	if portas_vao.is_empty() or jog == null:
		return
	var teto := {"P": 0, "M": 2, "G": 3}.get(str(c.get("tamanho", "P")), 0) as int
	var robo := Jogo.lab.has("scenario")
	for pv in portas_vao:
		if not is_instance_valid(pv):
			continue
		var d := Vector2(jog.global_position.x - pv.centro().x, jog.global_position.z - pv.centro().z).length()
		if d < 1.0 and absf(jog.global_position.y - pv.centro().y) < 1.5:
			pv.t_passou = t_local
		if robo and not pv.aberta and d < 1.6 and jog.segurado == null and t_local >= jog.parado_ate:
			pv.alternar_porta()
			jog.parado_ate = t_local + PortaVao.T_ABRIR
			Jogo.log_lab("LAB robo abriu porta %s t=%.2f" % [str(pv.get("nome") if pv is PortaVao else pv.get("nome_porta")), t_local])
		elif robo and not pv.aberta and d < 1.6 and jog.segurado != null:
			# com algo na mão: larga, abre e pega de novo (~1,5 s)
			var r_m: Resto = jog.segurado
			jog.largar_para_porta()
			pv.alternar_porta()
			jog.parado_ate = t_local + 1.5
			get_tree().create_timer(1.2).timeout.connect(func() -> void: jog.repegar(r_m))
			Jogo.log_lab("LAB robo larga, abre e pega %s t=%.2f" % [str(pv.get("nome") if pv is PortaVao else pv.get("nome_porta")), t_local])
		if pv.vento and pv.aberta and t_local >= pv.t_vento:
			pv.t_vento = t_local + randf_range(25.0, 40.0)
			if _vento_fechou < teto and t_local - pv.t_passou >= 10.0:
				_vento_fechou += 1
				pv.vento_fecha()
				Jogo.log_lab("LAB vento fecha %s (%d/%d) t=%.2f" % [str(pv.get("nome") if pv is PortaVao else pv.get("nome_porta")), _vento_fechou, teto, t_local])


func puf_em(p: Vector3) -> void:
	_particulas(p + Vector3(0, 0.2, 0), Color(0.85, 0.8, 0.72), 14, 1.6)
	Som.tocar("puf", 0.9)
	Som.tocar("clique", 0.6, -4.0)


## Rato Faxineiro: anda pela sala e come os restos pequenos num raio (a barriga cresce).
func _figura(nome: String) -> Node3D:
	var cam := "res://assets/modelos/figuras/%s.glb" % nome
	if not bool(Feel.FEEL.get("arte_noct", false)) or not ResourceLoader.exists(cam):
		return null
	return (load(cam) as PackedScene).instantiate()


func _criar_rato() -> void:
	_rato = Node3D.new()
	add_child(_rato)
	var fig := _figura("rato")
	if fig != null:
		# r14 (lote 4): rato e rato_cheio; frente +X no modelo -> -Z do nó (look_at)
		fig.name = "corpo"
		fig.rotation_degrees.y = 90
		_rato.add_child(fig)
		_rato.position = Vector3(-1.2, 0, 1.9)
		Jogo.log_lab("LAB rato chegou (modelo)")
		return
	var corpo := MeshInstance3D.new()
	var cm := CapsuleMesh.new()
	cm.radius = 0.09
	cm.height = 0.34
	corpo.mesh = cm
	corpo.rotation_degrees.x = 90
	var mt := StandardMaterial3D.new()
	mt.albedo_color = Color(0.66, 0.62, 0.66)
	mt.emission_enabled = true
	mt.emission = Color(0.5, 0.48, 0.55)
	mt.emission_energy_multiplier = 0.35   # lê no chão escuro da oficina
	corpo.material_override = mt
	corpo.position.y = 0.08
	corpo.name = "corpo"
	_rato.add_child(corpo)
	var rabo := MeshInstance3D.new()
	var rb := CylinderMesh.new()
	rb.top_radius = 0.008
	rb.bottom_radius = 0.012
	rb.height = 0.22
	rabo.mesh = rb
	var rm := StandardMaterial3D.new()
	rm.albedo_color = Color(0.85, 0.6, 0.6)
	rabo.material_override = rm
	rabo.rotation_degrees.x = 80
	rabo.position = Vector3(0, 0.05, 0.22)
	_rato.add_child(rabo)
	for sx: float in [-0.04, 0.04]:
		var o := MeshInstance3D.new()
		var om := SphereMesh.new()
		om.radius = 0.03
		om.height = 0.06
		o.mesh = om
		o.material_override = mt
		o.position = Vector3(sx, 0.15, -0.1)
		_rato.add_child(o)
	_rato.position = Vector3(-1.2, 0, 1.9)
	Jogo.log_lab("LAB rato chegou")


func _rato_passo(delta: float) -> void:
	if _rato_alvo != null and (not is_instance_valid(_rato_alvo) or _rato_alvo.engolido or _rato_alvo.segurado):
		_rato_alvo = null
	if _rato_alvo == null:
		var md := Feel.f("rato_raio")
		for r: Resto in restos_vivos:
			if r.tipo != "resto" or r.segurado or r.engolido:
				continue
			var t: Vector3 = r.d.get("tam", Vector3.ONE)
			if maxf(t.x, t.z) > Feel.f("rato_resto_max"):
				continue
			var dd := Vector2(r.global_position.x - _rato.position.x, r.global_position.z - _rato.position.z).length()
			if dd < md:
				md = dd
				_rato_alvo = r
		if _rato_alvo == null:
			# passeia devagar em volta
			_rato.rotation.y += delta * 0.8
			_rato.position += -_rato.global_basis.z * Feel.f("rato_vel") * 0.3 * delta
			_rato.position.x = clampf(_rato.position.x, -2.6, 2.6)
			_rato.position.z = clampf(_rato.position.z, -0.8, 2.6)
			return
	var alvo := Vector3(_rato_alvo.global_position.x, 0, _rato_alvo.global_position.z)
	var para := alvo - Vector3(_rato.position.x, 0, _rato.position.z)
	if para.length() > 0.2:
		_rato.look_at(Vector3(alvo.x, 0, alvo.z), Vector3.UP)
		_rato.position += para.normalized() * Feel.f("rato_vel") * delta
		_rato_comer = 0.0
		return
	_rato_comer += delta
	if _rato_comer >= Feel.f("rato_comer_t"):
		var r := _rato_alvo
		_rato_alvo = null
		_rato_comer = 0.0
		r.freeze = true
		r.engolido = true
		r.visible = false
		r.collision_layer = 0
		restos_vivos.erase(r)
		Som.tocar("arroto", 1.9, -6.0)
		_rato_barriga = minf(_rato_barriga + 0.25, 2.2)
		var corpo := _rato.get_node("corpo") as Node3D
		if corpo is MeshInstance3D:
			corpo.scale = Vector3(_rato_barriga, 1.0, _rato_barriga)
		elif _rato_barriga >= 1.5 and not corpo.has_meta("cheio"):
			# r14: barriga cheia: troca o modelo
			var cheio := _figura("rato_cheio")
			if cheio != null:
				corpo.queue_free()
				cheio.name = "corpo"
				cheio.rotation_degrees.y = 90
				cheio.set_meta("cheio", true)
				_rato.add_child(cheio)
				Jogo.log_lab("LAB rato cheio (modelo)")
		Jogo.log_lab("LAB rato comeu %s barriga=%.2f t=%.2f" % [r.d["nome"], _rato_barriga, t_local])
		fechar(r, "rato")


## Letra Miúda: a prova dourada brilha em ouro.
func _dourar(p: Node) -> void:
	if p is Mancha:
		(p as Mancha).cor = Color(1.0, 0.8, 0.2)
	elif p is Resto:
		for m: StandardMaterial3D in (p as Resto)._mats:
			m.emission = Color(1.0, 0.8, 0.2)
			m.emission_energy_multiplier = 0.8
	elif p is Dano:
		(p as Dano)._mat.emission = Color(1.0, 0.8, 0.2)
		for m: StandardMaterial3D in (p as Dano)._mats_modelo:
			m.emission = Color(1.0, 0.8, 0.2)
	var l := Label3D.new()
	l.text = "x3"
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.pixel_size = 0.005
	l.font_size = 32
	l.outline_size = 8
	l.modulate = Color(1.0, 0.85, 0.3)
	l.position = Vector3(0, 0.45, 0)
	p.add_child(l)
	Jogo.log_lab("LAB prova dourada %s valor=%d" % [p.d["nome"], p.valor])
var _corvo_t := 0.0
var _corvo_logou := false
var _goblin_ocupado := false
var _primeira := -1.0
var _rng := RandomNumberGenerator.new()
var _mat_espuma: StandardMaterial3D


func _ready() -> void:
	c = Jogo.contrato_do_dia()
	_rng.seed = int(c["seed"]) + 99
	sala = Sala.new()
	add_child(sala)
	Cenario.atual = Cenario.de(str(c.get("cenario", "forja")), str(c["tamanho"]))
	sala.montar(Cenario.atual)
	var antes_look := {}
	for ch0: Node in sala.get_children():
		antes_look[ch0] = true
	if Jogo.vis.get("look", "1") == "1":
		Look.aplicar(sala, self)   # r40 (D096); r45 (D104): padrão
	if Jogo.vis.get("noite", "1") == "1":
		Look.noite(sala)   # r41 (D097); r45 (D104): padrão
	for ch1: Node in sala.get_children():
		if not antes_look.has(ch1):
			ch1.set_meta("so_visual", true)   # r45: céu, mata, peças de chão, faixas de contato: não é apoio nem obstáculo
	if Jogo.lab.has("juntar") or (str(Cenario.atual.get("id", "")) == "moinho" and not Jogo.lab.has("sem-juntar")):
		sala.juntar_estaticos()   # r39g: o Moinho junta as malhas estáticas repetidas por padrão   # r39g: teste de desempenho (malhas estáticas repetidas viram MultiMesh)
	portas_vao = sala.portas_vao   # r39 (CR-10)
	for pv in portas_vao:
		pv.set("local", self)
	_mat_espuma = StandardMaterial3D.new()
	_mat_espuma.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_mat_espuma.albedo_color = Color(0.9, 0.95, 1.0)
	# r24: o armário quebrado nasce antes da guarda (os lugares de ferramenta passam a ser as prateleiras dele)
	var ordem: Array = (c["provas"] as Array).filter(func(x: Dictionary) -> bool: return str(x["nome"]) in ["p_dano_armario", "p_dano_aparador"])
	ordem.append_array((c["provas"] as Array).filter(func(x: Dictionary) -> bool: return not str(x["nome"]) in ["p_dano_armario", "p_dano_aparador"]))
	for d: Dictionary in ordem:
		_criar(d.duplicate())
	_grudar_todos()
	var ad: Dictionary = c["artefato"]
	artefato = _criar_resto(ad.duplicate(), ad.get("cor", Gerador.COR_ARTEFATO), "artefato")
	if str(ad.get("dono_id", "")) != "":
		_etiqueta_dono(artefato)
	if sala.mansao != null:
		onda = MansaoOnda.new()   # r29 (CR-08): a casa e as ondas da Mansão
		onda.name = "Onda"
		onda.local = self
		add_child(onda)
	if sala.porto != null:
		mare = PortoMare.new()   # r28 (CR-07): a maré do Porto
		mare.name = "Mare"
		mare.local = self
		add_child(mare)
	if Jogo.lab.has("provas"):
		for d: Dictionary in c["provas"]:
			print("PROVA %s %s sup=%s pos=%s tam=%s" % [d["tipo"], d["nome"], d.get("sup", ""), d["pos"], d.get("tam", "")])
	Jogo.log_lab("LAB artefato inicial %s sala=%s" % [ad["pos"], Cenario.sala_de(Cenario.atual, Vector2(ad["pos"].x, ad["pos"].z))])
	_criar_pista()
	_aplicar_bonus()
	_talvez_copinho()
	# r12: árvore r2
	for p: Node in provas:
		if bool(p.d.get("dourada", false)):
			_dourar(p)
	if tem_no("rato"):
		_criar_rato()
	if tem_no("primo"):
		for p: Node in provas:
			if p is Dano and (p as Dano).tipo == "dano":
				get_tree().create_timer(0.6).timeout.connect(func() -> void:
					if is_instance_valid(p) and not p.fechada:
						hud.texto_mundo(p.pos_mundo() + Vector3(0, 0.5, 0), Txt.t("primo"), UI.OURO)
						Jogo.log_lab("LAB primo consertou %s" % p.d["nome"])
						fechar(p, "primo"))
				break
	if Jogo.lab.has("consertar-tudo"):
		# lab r32b (capturas): conserta todo dano 0,8 s depois de entrar (o estado consertado da arte)
		get_tree().create_timer(float(Jogo.lab.get("consertar-tudo", "0.8")) if str(Jogo.lab.get("consertar-tudo", "")).is_valid_float() else 0.8).timeout.connect(func() -> void:
			for p: Node in provas.duplicate():
				if p is Dano and (p as Dano).tipo == "dano" and not p.fechada:
					fechar(p, "primo")
			if Jogo.lab.has("abrir-portas"):   # lab r37 (D076): abre as portas consertadas (captura)
				get_tree().create_timer(0.3).timeout.connect(func() -> void:
					for d2: Node in find_children("*", "StaticBody3D", true, false):
						if d2 is Dano and (d2 as Dano).porta_operavel():
							(d2 as Dano).alternar_porta()))
	if Jogo.lab.has("encaixar-tudo"):
		# lab r9 (capturas): põe cada objeto de guardar no seu lugar
		get_tree().create_timer(0.8).timeout.connect(func() -> void:
			for r: Resto in restos_vivos.duplicate():
				if r.tipo == "guardar":
					for sl: Dictionary in _slots:
						if sl["livre"] and sl["classe"] == r.classe and _forma_ok(sl, r):
							r.global_position = sl["pos"]
							_checar_slot(r)
							break)
	if Jogo.lab.has("entregar"):
		# lab r7: entrega o artefato direto na carroça e toca o sino (testa foto + interrogatório)
		get_tree().create_timer(1.5).timeout.connect(func() -> void: _entregar(artefato))
		get_tree().create_timer(2.5).timeout.connect(func() -> void: encerrar("sino"))
	if tem_no("tapete"):
		tapete = _criar_resto({"pos": _lugar_tapete(), "tam": Vector3(1.0, 0.04, 0.7), "forma": "caixa", "rot": 0.0}, Color(0.55, 0.2, 0.45), "tapete")
	jog = Jogador.new()
	jog.local = self
	jog.position = sala.spawn
	_boca_fogo = sala.boca
	if Jogo.lab.has("pos"):
		var pp := str(Jogo.lab["pos"]).split(",")
		jog.position = Vector3(float(pp[0]), float(pp[1]), float(pp[2]))   # lab: teleporte (capturas do fundo)
	add_child(jog)
	if sala.barreira:
		jog.floor_max_angle = deg_to_rad(55.0)   # r18: escada de moinho (sobe 1,8 m em 1,5 m)
		# r38 (D088, "a escada do mezanino não funciona"): a rampa da escada está na camada 32 e a borda do canal na 16,
		# mas a máscara do jogador no Moinho tinha ficado só na 1 (a linha do r18 caiu no bloco da Torre): sem subir
		jog.collision_mask = 1 | 16 | 32   # r18: a borda do canal segura o jogador, não os restos
	if sala.porto != null or sala.mansao != null:
		jog.collision_mask = 1 | 16 | 32   # r28: guarda-corpos e estacas do Porto seguram o jogador, não os restos; r29: escadaria
	if not sala.pocos.is_empty():
		jog.floor_max_angle = deg_to_rad(55.0)   # r20: espiral e escadinha
		jog.collision_mask = 1 | 16 | 32
	hud = Hud.new()
	hud.local = self
	add_child(hud)
	if Passeio.ativo():
		var pz := Passeio.new()   # r34b (D074): passeio do dono, sem relógio nem laudo
		pz.local = self
		add_child(pz)
	_criar_pool_particulas()
	_aquecer()
	tempo = float(c["tempo"])
	if Jogo.lab.has("tempo"):
		tempo = float(Jogo.lab["tempo"])   # lab r12: começa com menos relógio (testar o corvo dos últimos 30 s)
	pedido_inicial = int(c["pedido"])
	pedido_atual = pedido_inicial
	hud.iniciar(pedido_atual)
	jog.acao.connect(_acao_jogador)
	# r4: modo ajuda (ligado por padrão) mostra as dicas sempre; desligado, só no 1º contrato e na 1ª vez de cada ação
	dicas = (Jogo.modo_ajuda or Jogo.run_contratos == 0) and not Jogo.lab.has("sem-dicas")
	if not Jogo.lab.is_empty() and not Jogo.lab.has("cartao"):
		comecar()
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if Jogo.lab.has("teste"):
		_teste_lab.call_deferred(str(Jogo.lab["teste"]))
	Jogo.log_lab("LAB entrou_local sinistro=%s tamanho=%s provas=%d pedido=%d tempo=%d seed=%d" % [
		c["sinistro"], c["tamanho"], provas.size(), pedido_inicial, int(tempo), c["seed"]])
	if Jogo.lab.has("listar-provas"):   # lab r16: onde caiu cada prova
		for d: Dictionary in c["provas"]:
			Jogo.log_lab("LAB prova %s %s sup=%s pos=%s tam=%s modelo=%s" % [d["tipo"], d["nome"], d.get("sup", ""), d["pos"], d.get("tam", ""), str(d.get("modelo", "")).get_file()])


## O tapete nasce enrolado perto da porta, num lugar sem mancha embaixo.
func _lugar_tapete() -> Vector3:
	for cand: Vector3 in [Vector3(1.3, 0.2, 2.3), Vector3(-1.3, 0.2, 2.3), Vector3(2.2, 0.2, 1.2), Vector3(-2.2, 0.2, 1.4), Vector3(1.6, 0.2, 0.4)]:
		var livre := true
		for p: Node in provas:
			if Vector2(p.pos_mundo().x - cand.x, p.pos_mundo().z - cand.z).length() < 1.0:
				livre = false
				break
		if livre:
			return cand
	return Vector3(1.3, 0.6, 2.3)


func comecar() -> void:
	if iniciado:
		return
	iniciado = true
	Jogo.log_lab("LAB comecou t=%.2f" % t_local)


var _cache_gosma := {}


## Arte r05: poça (chão) ou escorrido (parede) da gosma, lida da textura do GLB importado.
func _base_gosma(d: Dictionary) -> Image:
	if d["tipo"] == "brasa":
		return null
	var nome := "gosma_poca" if str(d.get("sup", "chao")) in ["chao", "teto"] else "gosma_parede"
	if _cache_gosma.has(nome):
		return _cache_gosma[nome]
	var img: Image = null
	var ps: PackedScene = load("res://assets/modelos/%s.glb" % nome)
	if ps != null:
		var inst: Node = ps.instantiate()
		for c: Node in inst.find_children("*", "MeshInstance3D", true, false):
			var malha := (c as MeshInstance3D).mesh
			var mt := malha.surface_get_material(0)
			if mt is BaseMaterial3D and (mt as BaseMaterial3D).albedo_texture != null:
				img = (mt as BaseMaterial3D).albedo_texture.get_image()
				if img.is_compressed():
					img.decompress()
				img.convert(Image.FORMAT_RGBA8)
				# a textura é um atlas: recorta o retângulo das UVs do decal
				var uvs: PackedVector2Array = malha.surface_get_arrays(0)[Mesh.ARRAY_TEX_UV]
				var r := Rect2(uvs[0], Vector2.ZERO)
				for uv: Vector2 in uvs:
					r = r.expand(uv)
				var sz := Vector2(img.get_width(), img.get_height())
				var ri := Rect2i(Vector2i((r.position * sz).round()), Vector2i((r.size * sz).round()))
				img = img.get_region(ri)
				# poça (1,2 x 0,9) é larga; escorrido de parede (0,8 x 1,2) é alto: gira se o atlas guardou de lado
				var quer_largo := nome == "gosma_poca"
				if (img.get_width() > img.get_height()) != quer_largo:
					img.rotate_90(CLOCKWISE)
				break
		inst.free()
	if img == null:
		push_error("ASSET sem textura: " + nome)
	_cache_gosma[nome] = img
	return img


## r10: decal do lote 1 (lama, fuligem, óleo, vinho): a textura do quad vira a base da máscara de esfregar,
## como a gosma. Gira a imagem se o atlas a guardou de lado em relação ao tamanho da prova.
func _base_decal(d: Dictionary) -> Image:
	var cam := str(d["decal"])
	var t: Vector3 = d["tam"]
	var chave := cam + ("L" if t.x >= t.y else "A")
	if _cache_gosma.has(chave):
		return _cache_gosma[chave]
	var img: Image = null
	if cam.ends_with(".png"):
		# r32 (arte r4 do Porto): decalque solto em PNG (vinho, maresia), já com alpha
		var tx := load(cam) as Texture2D
		if tx:
			img = tx.get_image()
			if img.is_compressed():
				img.decompress()
			img.convert(Image.FORMAT_RGBA8)
			if (img.get_width() > img.get_height()) != (t.x > t.y) and absf(t.x - t.y) > 0.05:
				img.rotate_90(CLOCKWISE)
		_cache_gosma[chave] = img
		return img
	var ps: PackedScene = load(cam)
	if ps != null:
		var inst: Node = ps.instantiate()
		for c2: Node in inst.find_children("*", "MeshInstance3D", true, false):
			var malha := (c2 as MeshInstance3D).mesh
			var mt := malha.surface_get_material(0)
			if mt is BaseMaterial3D and (mt as BaseMaterial3D).albedo_texture != null:
				img = (mt as BaseMaterial3D).albedo_texture.get_image()
				if img.is_compressed():
					img.decompress()
				img.convert(Image.FORMAT_RGBA8)
				var uvs: PackedVector2Array = malha.surface_get_arrays(0)[Mesh.ARRAY_TEX_UV]
				var r := Rect2(uvs[0], Vector2.ZERO)
				for uv: Vector2 in uvs:
					r = r.expand(uv)
				var sz := Vector2(img.get_width(), img.get_height())
				img = img.get_region(Rect2i(Vector2i((r.position * sz).round()), Vector2i((r.size * sz).round())))
				if (img.get_width() > img.get_height()) != (t.x > t.y) and absf(t.x - t.y) > 0.05:
					img.rotate_90(CLOCKWISE)
				break
		inst.free()
	if img == null:
		push_error("ASSET sem textura: " + cam)
	_cache_gosma[chave] = img
	return img


## r27 (D060): o que o turno fez, por verbo, para as metas do Coach Max.
func verbos() -> Dictionary:
	var v := {"manchas": 0, "restos": 0, "pregos": 0, "guardados": 0, "queimados": 0, "artefatos": 0, "consertos": 0}
	for f: Dictionary in fechadas:
		match str(f["tipo"]):
			"mancha", "brasa":
				v["manchas"] += 1
			"resto":
				v["restos"] += 1
			"guardar":
				v["guardados"] += 1
			"queimar":
				v["queimados"] += 1
			"dano", "goteira":
				v["pregos"] += int(f.get("pregos", 0))
				if bool(f.get("vivo", false)):
					v["consertos"] += 1
	if artefato_entregue and not artefato_quebrado:
		v["artefatos"] = 1
	return v


func tem_no(n: String) -> bool:
	# r25 (D058): os nós do antigo ramo Almoxarifado agora são ferramentas da loja (e da maleta)
	match n:
		"balde", "carrinho":
			return Jogo.leva(n)
		"esfregao3":
			return Jogo.nivel("esfregao") >= 1
		"martelo_pesado":
			return Jogo.nivel("martelo") >= 1
		"fole_bolso":
			return Jogo.nivel("fole") >= 2
		"balde_sem_fundo":
			return false
	return Jogo.tem(n)


## r25: valor da ferramenta no nível dela (tabela loja em Feel, ex.: "balde_cap_nv").
func nv(chave: String, f: String) -> Variant:
	var tab: Array = Feel.FEEL[chave]
	return tab[clampi(Jogo.nivel(f), 0, tab.size() - 1)]


func tem_clausula(x: String) -> bool:
	return Jogo.tem_clausula(x)


func bolsa() -> int:
	return maxi(0, pedido_inicial - pedido_atual + extra_artefato + extra_perfeito + extra_tapete)


# ---------- criação ----------

func _criar(d: Dictionary) -> Node:
	var sin: String = str(d.get("sin", c["sinistro"]))   # r12: no contrato duplo, cada prova traz o seu acontecimento
	match d["tipo"]:
		"mancha", "brasa":
			var m := Mancha.new()
			var cor: Color = Gerador.COR_BRASA if d["tipo"] == "brasa" else Gerador.COR_MANCHA[sin]
			if d.has("cor"):
				cor = Color(float(d["cor"][0]), float(d["cor"][1]), float(d["cor"][2]))   # r16: prova do cenário
			var base: Image = _base_decal(d) if d.has("decal") else (_base_gosma(d) if sin == "slime" and str(d["nome"]) == "p_mancha_slime" else null)
			m.setup(d, self, cor, int(c["seed"]) * 31 + int(d["id"]), base)
			add_child(m)
			provas.append(m)
			return m
		"resto":
			var r := _criar_resto(d, Color(float(d["cor"][0]), float(d["cor"][1]), float(d["cor"][2])) if d.has("cor") else Gerador.COR_RESTO[sin], "resto")
			provas.append(r)
			return r
		"guardar":
			var g := _criar_resto(d, Color(float(d["cor"][0]), float(d["cor"][1]), float(d["cor"][2])) if d.has("cor") else Gerador.COR_GUARDAR[str(d["classe"])], "guardar")
			provas.append(g)
			_novo_slot(str(d["classe"]), d.get("tam_pe", d["tam"]), str(d.get("forma_lugar", d["classe"])))
			return g
		"queimar":
			# r32 (D073): sem o magenta de vez; a cor do JSON do cenário (a estopa do Porto) ou a do kit
			var q := _criar_resto(d, Color(float(d["cor"][0]), float(d["cor"][1]), float(d["cor"][2])) if d.has("cor") else Gerador.COR_QUEIMAR, "queimar")
			provas.append(q)
			return q
		"dano", "goteira":
			var dn := Dano.new()
			var cor_d: Color = Gerador.COR_GOTEIRA if d["tipo"] == "goteira" else Gerador.COR_DANO
			if d.has("cor"):
				cor_d = Color(float(d["cor"][0]), float(d["cor"][1]), float(d["cor"][2]))   # r23 (D046): latão, ferro, pedra na Torre
			dn.setup(d, self, cor_d)
			add_child(dn)
			provas.append(dn)
			if CONSERTO_ARTE.has(str(d["nome"])):
				_conserto_vivo(dn)
			if d["tipo"] == "goteira":
				_goteira = dn
			return dn
	return null


# ---------- r24 (D049): consertos vivos ----------
const CONSERTO_ARTE := {"p_dano_tocha": "tocha_parede", "p_dano_armario": "armario_ferramentas", "p_dano_quadro": "quadro", "p_dano_grade_varanda": "res://assets/modelos/porto/grade_varanda.glb", "p_dano_lampiao": "res://assets/modelos/porto/lampiao_parede.glb", "p_dano_bote": "res://assets/modelos/porto/bote.glb",
	"p_dano_relogio": "res://assets/modelos/mansao/relogio_pendulo.glb", "p_dano_aparador": "res://assets/modelos/mansao/aparador_cristaleira.glb", "p_dano_retrato": "res://assets/modelos/mansao/retrato_barao.glb"}
var _armario: Dano = null
var _aparador: Dano = null      # r30 (Mansão): conserto que destrava o guardar da prata
var _aparador_ok := true
var _armario_ok := true
var _aviso_armario := -9.0


## A peça do cenário estragada: a arte (2 estados) entra no lugar da caixa do dano. Tocha volta a acender,
## armário destrava o guardar de ferramenta, quadro volta ao lugar.
func _conserto_vivo(dn: Dano) -> void:
	var nome := str(dn.d["nome"])
	var arq: String = CONSERTO_ARTE[nome]
	var cam := arq if arq.begins_with("res://") else "res://assets/modelos/consertos/%s.glb" % arq
	var tam: Vector3 = dn.d["tam"]
	if ResourceLoader.exists(cam):
		var inst: Node3D = (load(cam) as PackedScene).instantiate()
		dn.add_child(inst)
		match nome:
			"p_dano_tocha":
				inst.position = Vector3(0, 0.1 - tam.y * 0.5, -tam.z * 0.5 - 0.02)
			"p_dano_quadro":
				inst.position = Vector3(0, tam.y * 0.5, -tam.z * 0.5 - 0.02)
			"p_dano_armario":
				inst.position = Vector3(0, -tam.y * 0.5, -tam.z * 0.5)
			"p_dano_grade_varanda":
				inst.position = Vector3(0.05, -tam.y * 0.5, 0)   # r28: pivô no eixo da parede (o do vão)
			"p_dano_lampiao":
				inst.position = Vector3(0, -tam.y * 0.5, -tam.z * 0.5)
			"p_dano_aparador":
				inst.position = Vector3(0, -tam.y * 0.5, -tam.z * 0.5)   # r30: em pé no chão, costas na parede
			"p_dano_relogio":
				inst.position = Vector3(0, -dn.global_position.y, -tam.z * 0.5)   # r30: o relógio fica no chão (a caixa flutuava)
			"p_dano_retrato":
				inst.position = Vector3(0, tam.y * 0.5, -tam.z * 0.5)   # r30: pendurado pelo prego (pivô no alto)
			"p_dano_bote":
				inst.position = Vector3(0, -tam.y * 0.5, 0)
				inst.rotation_degrees.x = -11.3   # sobre a rampa da carreira
		_estado_conserto(inst, false)
		dn.set_meta("conserto_arte", inst)
		for c: Node in dn.get_children():
			if c is MeshInstance3D and c.get_parent() == dn:
				(c as MeshInstance3D).mesh = null   # a caixa de greybox some (os pregos, filhos dela, continuam à vista)
	if nome == "p_dano_aparador":
		# r30: os 4 lugares da prata só existem no aparador consertado; até lá, a prata não entra (como o armário)
		_aparador = dn
		_aparador_ok = false
		var inst_p: Variant = dn.get_meta("conserto_arte", null)
		var lugp: Array = []
		if inst_p is Node3D:
			for k in range(1, 5):
				var nop := (inst_p as Node3D).find_child("lugar_prata_%d" % k, true, false)
				if nop is Node3D:
					var nz := (inst_p as Node3D).global_basis.z
					lugp.append({"xf": (nop as Node3D).global_transform, "forma": "*", "base": true, "normal": Vector3(nz.x, 0, nz.z).normalized()})
		sala.slots["prata"] = lugp
	if nome == "p_dano_armario":
		_armario = dn
		_armario_ok = false
		var inst_a: Variant = dn.get_meta("conserto_arte", null)
		if inst_a is Node3D:
			# os 6 lugares de ferramenta do armário consertado viram os lugares da guarda (qualquer ferramenta, forma "*")
			var lug: Array = []
			for k in range(1, 7):
				var no := (inst_a as Node3D).find_child("lugar_ferramenta_%d" % k, true, false)
				if no is Node3D:
					lug.append({"xf": (no as Node3D).global_transform, "forma": "*", "base": true})
			if lug.size() == 6:
				sala.slots["ferramenta"] = lug
		var pg := sala.get_node_or_null("painel_guardar")
		if pg:
			pg.visible = false
		Jogo.log_lab("LAB conserto armario trava o guardar de ferramenta t=%.2f" % t_local)


func _estado_conserto(inst: Node3D, consertado: bool) -> void:
	var e := inst.find_child("estado_estragado", true, false)
	var c := inst.find_child("estado_consertado", true, false)
	if e:
		(e as Node3D).visible = not consertado
	if c:
		(c as Node3D).visible = consertado
	# r32b (arte r5): o lampião tem um nó "chama" no lugar do consertado: aceso só consertado (sem luz omni nova)
	var ch1 := inst.find_child("chama", true, false)
	if ch1 is Node3D:
		(ch1 as Node3D).visible = consertado
		for mi1: Node in (ch1.find_children("*", "MeshInstance3D", true, false) + ([ch1] if ch1 is MeshInstance3D else [])):
			var m1 := StandardMaterial3D.new()
			m1.albedo_color = Color(1.0, 0.78, 0.35)
			m1.emission_enabled = true
			m1.emission = m1.albedo_color
			m1.emission_energy_multiplier = 2.5
			(mi1 as MeshInstance3D).material_override = m1
	if consertado:
		for k in 3:
			var ch := inst.find_child("chama_%d" % k, true, false)
			if ch is MeshInstance3D:
				var mi := ch as MeshInstance3D
				var m := StandardMaterial3D.new()
				m.albedo_color = [Color(1.0, 0.95, 0.7), Color(1.0, 0.65, 0.2), Color(1.0, 0.4, 0.1)][k]
				m.emission_enabled = true
				m.emission = m.albedo_color
				m.emission_energy_multiplier = 3.0 - k * 0.6   # D049: chama emissiva, sem luz omni nova
				mi.material_override = m


## r41 (D098): a tocha, o lampião (e o que mais for fogo) consertados acendem de verdade: uma luz quente, pequena,
## sem sombra (o Web tem teto de luzes por objeto), no nó da chama do estado consertado.
const LUZ_DO_CONSERTO := {"p_dano_tocha": ["chama", 3.2, 1.0], "p_dano_lampiao": ["vidro", 3.0, 0.9]}


func _acender_conserto(inst: Node3D, nome: String) -> void:
	var cfg: Array = LUZ_DO_CONSERTO[nome]
	var est := inst.find_child("estado_consertado", true, false)
	var alvo: Node3D = null
	if est:
		for n: Node in est.find_children("*", "Node3D", true, false):
			if str(n.name).begins_with(str(cfg[0])):
				alvo = n as Node3D
				break
	var luz := OmniLight3D.new()
	luz.name = "luz_conserto"
	luz.light_color = Color(1.0, 0.6, 0.28)
	luz.light_energy = float(cfg[2])
	luz.omni_range = float(cfg[1])
	luz.omni_attenuation = 1.5
	luz.shadow_enabled = false
	if Jogo.vis.get("noite", "1") == "1":
		luz.omni_range *= 1.4   # r41c (D100): à noite, raio maior e queda mais suave
		luz.omni_attenuation = 0.9
	inst.add_child(luz)
	luz.global_position = (alvo.global_position if alvo else inst.global_position + Vector3(0, 0.4, 0)) + inst.global_basis.z * 0.15
	Jogo.log_lab("LAB conserto acende %s em %s" % [nome, luz.global_position])


func _consertou(dn: Dano) -> void:
	var inst: Variant = dn.get_meta("conserto_arte", null)
	if inst is Node3D:
		_estado_conserto(inst as Node3D, true)
	var nome := str(dn.d["nome"])
	Jogo.log_lab("LAB conserto vivo %s t=%.2f" % [nome, t_local])
	if inst is Node3D and nome in LUZ_DO_CONSERTO:
		_acender_conserto(inst as Node3D, nome)
	if dn == _aparador:
		_aparador_ok = true   # r30: as portas fecham e as prateleiras da prata aparecem
		dn.collision_layer = 16   # r31b: a prata entra nas prateleiras (o objeto na mão batia na caixa); o jogador continua barrado
		Som.tocar("clique", 0.9)
	if dn == _armario:
		_armario_ok = true
		dn.collision_layer = 0   # as portas abrem: a ferramenta entra nas prateleiras
		Som.tocar("clique", 0.9)


## Guardar ferramenta com o armário quebrado: aviso "conserte antes" e o armário treme.
func _armario_trava(r: Resto) -> bool:
	if _armario_ok or _armario == null or r.classe != "ferramenta":
		return false
	if t_local - _aviso_armario > 1.2:
		_aviso_armario = t_local
		hud.avisar(Txt.t("conserte_antes"), Color(1, 0.6, 0.3), 1.2)
		var p0 := _armario.position
		var tw := create_tween()
		for k in 4:
			tw.tween_property(_armario, "position", p0 + _armario.global_basis.x * (0.03 if k % 2 == 0 else -0.03), 0.05)
		tw.tween_property(_armario, "position", p0, 0.05)
		Jogo.log_lab("LAB guardar bloqueado: conserte o armario antes t=%.2f" % t_local)
	return true


## Contorno vazio (silhueta translúcida) no próximo lugar livre da classe, na estante ou no painel.
func _novo_slot(classe: String, tam: Vector3, forma := "") -> void:
	# r9: o próximo lugar ainda não reservado da classe (no painel, o da mesma forma pintada)
	var lug: Dictionary = {}
	for l: Dictionary in sala.slots.get(classe, []):
		if l.get("reservado", false):
			continue
		if classe == "ferramenta" and Sala.arte_guardar() and str(l["forma"]) != forma and str(l["forma"]) != "*":
			continue
		lug = l
		break
	if lug.is_empty():
		return
	lug["reservado"] = true
	var xf: Transform3D = lug["xf"]
	var pos: Vector3 = xf.origin + (xf.basis.y.normalized() * tam.y * 0.5 if bool(lug["base"]) else Vector3.ZERO)
	var mi := MeshInstance3D.new()
	if Gerador.FORMA_GUARDAR[classe][0] == "cilindro" and classe != "bengala":
		var cm := CylinderMesh.new()
		cm.top_radius = tam.x * 0.5
		cm.bottom_radius = tam.x * 0.45
		cm.height = tam.y
		mi.mesh = cm
	else:
		var bm := BoxMesh.new()
		bm.size = tam
		mi.mesh = bm
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.albedo_color = Gerador.COR_GUARDAR[classe] * Color(1, 1, 1, 0.18)
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)
	mi.global_transform = Transform3D(xf.basis.orthonormalized(), pos)
	if Sala.arte_guardar():
		# o lugar já está pintado na madeira: o realce só aparece (suave) quando você segura um objeto da classe
		mi.scale = Vector3.ONE * 1.25
	_slots.append({"classe": classe, "forma": forma, "pos": pos, "livre": true, "no": mi, "mat": m, "rot": mi.rotation, "normal": lug.get("normal", null)})
	if Jogo.lab.has("listar-provas"):
		Jogo.log_lab("LAB slot %s pos=%s" % [classe, pos])


# ---------- r5: pista secreta (narrativa-r1 §3.3) ----------
const LUGAR_PISTA := {"torresmo": Vector3(-1.95, 0.08, -2.4), "caixote": Vector3(2.45, 0.12, -1.3),
	"pimenta": Vector3(0.95, 0.1, -1.85), "charuto": Vector3(-0.25, 0.05, 0.35), "casco": Vector3(0.65, 0.03, 2.55)}
var pista: Resto
var bonus := ""      # r7 (D030): bônus da dica ouvida no escritório (no máximo 1 por contrato)
var luva := 0        # luva_1: batidas que o artefato ainda aguenta


func _aplicar_bonus() -> void:
	bonus = str(c.get("bonus", ""))
	if bonus == "":
		return
	match bonus:
		"prego_inicial":
			for p: Node in provas:
				if p is Dano and (p as Dano).tipo == "dano":
					(p as Dano).pre_pregar()
					break
		"artefato_20":
			artefato.valor = int(round(artefato.valor * (1.0 + Feel.f("bonus_artefato"))))
		"luva_1":
			luva = Feel.i("bonus_luva")
	Jogo.log_lab("LAB bonus %s aplicado artefato=%d luva=%d" % [bonus, artefato.valor, luva])


## A etiqueta "Pertence a: ?" presa ao artefato com dono.
func _etiqueta_dono(r: Resto) -> void:
	var l := Label3D.new()
	l.text = Txt.t("pertence")
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.pixel_size = 0.0045
	l.font_size = 32
	l.outline_size = 8
	l.modulate = Color(1.0, 0.95, 0.82)
	l.outline_modulate = Color(0.14, 0.08, 0.16)
	l.position = Vector3(0, float((r.d["tam"] as Vector3).y) * 0.5 + 0.14, 0)
	l.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	r.add_child(l)
	var en := r.find_child("etiqueta", true, false) as Node3D   # r31b: o artefato da Mansão traz o nó da etiqueta
	if en:
		l.global_position = en.global_position + Vector3(0, 0.12, 0)
	Jogo.log_lab("LAB artefato_dono %s" % str(r.d["dono_id"]))


## r7: às vezes um copinho de café da Pork Barrel num canto (cenário: sem colisão, sem verbo, sem destaque).
const LUGAR_COPINHO := [Vector3(-1.95, 0.0, -2.4), Vector3(0.65, 0.0, 2.55), Vector3(2.45, 0.0, -1.3)]


func _talvez_copinho() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([int(c["seed"]), "copinho"])
	if not Jogo.lab.has("copinho") and rng.randf() >= Feel.f("copinho_chance"):
		return
	var p: Vector3 = LUGAR_COPINHO[rng.randi_range(0, LUGAR_COPINHO.size() - 1)]
	var copo := Node3D.new()
	copo.position = p
	add_child(copo)
	var cam_c := Gerador.DIR_PROVAS + "copinho_cafe_pb.glb"
	if bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(cam_c):
		# r10: o copinho PB do lote 1 (cenário: sem colisão, sem verbo)
		var gl: Node3D = (load(cam_c) as PackedScene).instantiate()
		copo.add_child(gl)
		copo.rotation.y = rng.randf_range(0.0, TAU)
		Jogo.log_lab("LAB copinho em %s (PB)" % p)
		return
	var m := CylinderMesh.new()
	m.top_radius = 0.045
	m.bottom_radius = 0.036
	m.height = 0.11
	var mi := MeshInstance3D.new()
	mi.mesh = m
	mi.position.y = 0.055
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.93, 0.88, 0.78)
	mat.roughness = 0.9
	mi.material_override = mat
	copo.add_child(mi)
	var faixa := MeshInstance3D.new()
	var mf := CylinderMesh.new()
	mf.top_radius = 0.0425
	mf.bottom_radius = 0.0405
	mf.height = 0.03
	faixa.mesh = mf
	faixa.position.y = 0.06
	var matf := StandardMaterial3D.new()
	matf.albedo_color = Color(0.62, 0.18, 0.2)
	faixa.material_override = matf
	copo.add_child(faixa)
	Jogo.log_lab("LAB copinho em %s" % p)


func _criar_pista() -> void:
	var id := str(c.get("pista", ""))
	if not bool(Feel.FEEL.get("pistas_na_fase", false)) or id == "" or Jogo.pistas.has(id):
		return
	var pos: Vector3 = LUGAR_PISTA.get(id, Vector3(1.5, 0.1, 1.5))
	if id == "recibo":
		for p: Node in provas:
			if p is Dano and str((p as Dano).d["nome"]) == "p_dano_cofre":
				pos = (p as Dano).global_position + Vector3(0, float(((p as Dano).d["tam"] as Vector3).y) * 0.5 + 0.05, 0)
	var d := {"pos": pos, "tam": Vector3(0.2, 0.06, 0.15), "forma": "caixa", "rot": 0.5, "valor": 0, "nome": "pista_" + id, "classe": id}
	pista = _criar_resto(d, UI.cor("creme"), "pista")
	pista.freeze = true
	Jogo.log_lab("LAB pista criada %s em %s" % [id, pos])


func guardar_pista_no_bolso() -> void:
	if pista == null or not is_instance_valid(pista) or pista.engolido:
		return
	var id := pista.classe
	jog.segurado = null
	pista.engolido = true
	pista.visible = false
	pista.collision_layer = 0
	pista.freeze = true
	restos_vivos.erase(pista)
	Jogo.guardar_pista(id)
	Som.tocar("moeda", 1.5)
	Som.tocar("selo", 1.4, -6.0)
	hud.avisar(Txt.t("pista_guardada"), UI.cor("ouro_1"), 1.4)
	hud.atualizar_pistas()
	Jogo.log_lab("LAB pista no bolso %s t=%.2f" % [id, t_local])


func _queimar_pista(r: Resto) -> void:
	r.engolido = true
	r.freeze = true
	r.collision_layer = 0
	restos_vivos.erase(r)
	if jog.segurado == r:
		jog.segurado = null
	var tw := create_tween()
	tw.tween_property(r, "global_position", sala.boca + Vector3(0, 0, -0.4), Feel.f("ralo_succao"))
	tw.tween_callback(func() -> void: r.visible = false)
	Som.tocar("arroto", 1.2)
	hud.avisar(Txt.t("pista_perdida"), UI.cor("papel_3"), 1.2)
	Jogo.log_lab("LAB pista queimada %s t=%.2f" % [r.classe, t_local])


# ---------- r30 (CR-06): Grudado ----------
var arrancados := 0
var grude_esfregados := 0


## Liga cada objeto grudado à poça dele (gerador: "grudado" no objeto, "grude_de" na poça).
func _grudar_todos() -> void:
	var pocas := {}
	for p: Node in provas:
		if p is Mancha and (p.d as Dictionary).has("grude_de"):
			pocas[int(p.d["grude_de"])] = p
	for p: Node in provas:
		if p is Resto and (p.d as Dictionary).has("grudado") and pocas.has(int(p.d["grudado"])):
			(p as Resto).grudar(pocas[int(p.d["grudado"])])


## Arrancou: a poça rasga em 2 pedaços (restos) de metade do valor cada; o pedido não muda.
func arrancar(r: Resto, t_segurou: float) -> void:
	var m: Node = r.poca
	r.soltar_grude()
	arrancados += 1
	Som.tocar("estalo", _rng.randf_range(0.95, 1.1))
	_particulas(r.global_position, Gerador.COR_RESTO["slime"], 12, 2.2)
	if m == null or not is_instance_valid(m) or not provas.has(m):
		return
	provas.erase(m)
	m.fechada = true
	pedido_atual -= int(m.valor)
	(m as Mancha).sumir()
	var pcs: Array = r.d.get("pedacos", [])
	var v1 := int(m.valor) / 2
	var vals := [v1, int(m.valor) - v1]
	for k in pcs.size():
		var dp := {"tipo": "resto", "nome": "p_resto_grude", "forma": "gosma", "pos": pcs[k], "tam": Vector3(0.247, 0.0375, 0.197),
			"sup": "chao", "rot": _rng.randf_range(0.0, TAU), "valor": int(vals[mini(k, 1)]), "id": 300 + fechadas.size() * 4 + k}
		var pr := _criar_resto(dp, Gerador.COR_RESTO["slime"], "resto")
		pr.global_position = r.global_position + Vector3(0, 0.15, 0)
		var alvo_p: Vector3 = pcs[k]
		var dxz := Vector3(alvo_p.x - r.global_position.x, 0, alvo_p.z - r.global_position.z)
		pr.linear_velocity = dxz / 0.45 + Vector3.UP * 2.2   # espirra e cai a 0,4–0,8 m (~0,45 s de voo)
		provas.append(pr)
		pedido_atual += int(vals[mini(k, 1)])
		if _final:
			pr.brilhar(true)
	provas_alteradas.emit()
	Jogo.log_lab("LAB arrancou %s segurou=%.2f t=%.2f pedacos=%d" % [r.d["nome"], t_segurou, t_local, pcs.size()])


## Política do robô (lab --lab-grude=esfregar|arrancar|auto): auto arranca com o balde na maleta ou perto do ralo.
func _lab_grude_arranca(r: Resto) -> bool:
	var pol := str(Jogo.lab.get("grude", "auto"))
	if pol == "esfregar":
		return false
	if pol == "arrancar":
		return true
	return tem_no("balde") or r.global_position.distance_to(sala.boca) < Feel.f("grude_auto_ralo")


func _criar_resto(d: Dictionary, cor: Color, tp: String) -> Resto:
	var r := Resto.new()
	r.setup(d, self, cor, tp)
	add_child(r)
	restos_vivos.append(r)
	return r


# ---------- laço ----------

func _physics_process(delta: float) -> void:
	if not sala.pocos.is_empty():
		_torre_process(delta)
	if acabou or not iniciado:
		return
	_onboarding()
	t_local += delta
	_portas_vao(delta)
	if cha_rest > 0.0:
		cha_rest -= delta
	elif not Passeio.ativo():   # r34b: no passeio o relógio não anda
		tempo -= delta
	if tempo <= 0.0:
		tempo = 0.0
		encerrar("relogio")
		return
	if not _final and tempo <= Feel.f("alerta_final"):
		_final = true
		for p: Node in provas:
			p.brilhar(true)
	# gota do teto (slime): a cada 20 s, uma poça nova embaixo até martelar a goteira
	if _goteira != null and not _goteira.fechada:
		_gota_t += delta
		if _gota_t >= Feel.f("gota_intervalo"):
			_gota_t = 0.0
			_pingar()
	# brasa (dragão): sem esfregar em 30 s, vira fuligem em volta
	for p: Node in provas.duplicate():
		if p is Mancha and (p as Mancha).brasa and not p.fechada:
			var m := p as Mancha
			m.brasa_t += delta
			if m.brasa_t >= Feel.f("brasa_prazo"):
				_espalhar(m)
	var t0 := Time.get_ticks_usec()
	_arvore_passo(delta)
	var t1 := Time.get_ticks_usec()
	_restos(delta)
	var t2 := Time.get_ticks_usec()
	_fogo(delta)
	var t3 := Time.get_ticks_usec()
	_brilho_slots()
	var t4 := Time.get_ticks_usec()
	if _final and tem_no("corvo"):
		_corvo(delta)
	if Jogo.lab.has("fps"):
		# r39f (bissecção do desempenho): soma de cada parte do _physics_process do local
		for par: Array in [["arvore", t1 - t0], ["restos", t2 - t1], ["fogo", t3 - t2], ["slots", t4 - t3]]:
			perf_us[par[0]] = int(perf_us.get(par[0], 0)) + int(par[1])
		perf_us["n"] = int(perf_us.get("n", 0)) + 1


func _restos(_delta: float) -> void:
	var boca := sala.boca
	for r: Resto in restos_vivos.duplicate():
		if not is_instance_valid(r) or r.engolido:
			continue
		var p := r.global_position
		if mare != null and mare.caiu(r):
			continue   # r28: na água ou na lama do Porto (leva, deixa na lama ou devolve ao remetente)
		if onda != null and onda.caiu(r):
			continue   # r29: a pia corrida ou a boca do monta-pratos da Mansão
		if not sala.canais.is_empty() and not r.segurado and not r.no_fogo and p.y < 0.15:
			# r18: na água ou parado na borda de pedra (a borda é inclinada para o canal: escorrega)
			var qa := ponto_canal(p)
			if int(qa["c"]) >= 0 and float(qa["d"]) < float((sala.canais[int(qa["c"])] as Dictionary).get("largura", 1.2)) * 0.5 + (0.05 if p.y >= 0.0 and r.voando > 0.0 else 0.42):
				_ao_canal(r)   # r18: o que cai na água desce até a roda (o que não é lixo volta para a margem)
				continue
		if not sala.pocos.is_empty() and not r.segurado and not r.no_fogo and not _devolvendo.has(r):
			var pc0: Dictionary = sala.pocos[0]
			if Vector2(p.x, p.z).distance_to(pc0["centro"]) < float(pc0["r"]) - 0.05:
				_ao_poco(r)
				continue
		if r.tipo == "artefato" or r.tipo == "caco":
			# r8: entrega = solto em cima/ao lado da carroça, onde quer que ela esteja (fora da porta ou no quintal)
			if not r.segurado and Vector2(p.x - sala.carroca.x, p.z - sala.carroca.z).length() < 1.3 and p.y < 1.6:
				_entregar(r)
			continue
		if r.tipo == "guardar":
			_checar_slot(r)
			continue
		if r.tipo == "pista":
			if not r.segurado and (sala.boca - r.global_position).length() < Feel.f("ralo_raio"):
				_queimar_pista(r)
			continue
		if r.no_fogo:
			continue
		if r.tipo == "tapete":
			if not r.segurado and not r.usado and r.parado_t > 0.25:
				_tapete(r)
			continue
		if r.segurado:
			continue
		if mare != null:
			_restos_porto(r, p)
			continue
		if not sala.canais.is_empty():
			_restos_moinho(r, p)
			continue
		if not sala.pocos.is_empty():
			_restos_torre(r, p)
			continue
		var para := boca - p
		var dist := para.length()
		if r.tipo == "queimar" and tem_no("fole_bolso") and queimando == null:
			for fx: Vector3 in sala.fogos_extra:
				if (fx - p).length() < Feel.f("fogo_extra_raio"):
					_boca_fogo = fx
					Jogo.log_lab("LAB fogo extra em %s" % fx)
					_entrar_fogo(r)
					break
			if r.no_fogo:
				continue
		if dist < Feel.f("ralo_raio"):
			if r.tipo == "queimar":
				_boca_fogo = sala.boca
				_entrar_fogo(r)
			else:
				_engolir(r)
			continue
		if tem_clausula("fornalha_faminta") and dist < Feel.f("faminta_raio"):
			r.linear_velocity = r.linear_velocity.lerp(para.normalized() * 3.0, 0.15)
			r.sleeping = false
		elif r.voando > 0.0 and r.linear_velocity.length() > 1.0 and dist < 6.0:
			# ajuda de mira: dentro do cone, a física perdoa e puxa para a boca
			if rad_to_deg(r.linear_velocity.angle_to(para)) <= Feel.f("ralo_cone"):
				r.linear_velocity = para.normalized() * maxf(r.linear_velocity.length(), 4.0)
		if (tem_no("goblin") or tem_no("juninho")) and not _goblin_ocupado and r.parado_t > 0.4 \
				and Vector2(p.x - sala.porta.x, p.z - sala.porta.z).length() < Feel.f("goblin_raio"):
			_goblin(r)


# ---------- r18 (D038): o Moinho r2 — ralo em linha (o canal), tremonha, estufa ----------
var _tremonha_trava := 0.0       # até quando a tremonha está entalada (t_local)
var _no_canal: Array = []        # [{r, canal, s (distância ao longo), fim}]


## r28: no Porto o ralo é o mar (PortoMare.caiu); aqui só o breu (queimar), com a ajuda de mira para a boca.
func _restos_porto(r: Resto, p: Vector3) -> void:
	if r.tipo != "queimar" or queimando != null:
		return
	var para := sala.boca - p
	if para.length() < Feel.f("ralo_raio") or (r.voando > 0.0 and para.length() < 1.3 and r.linear_velocity.dot(para) > 0.0):
		_boca_fogo = sala.boca   # a caldeira é aberta: o que voa para a boca, de perto, entra (não passa reto para o mar)
		_entrar_fogo(r)
	elif r.voando > 0.0 and r.linear_velocity.length() > 1.0 and para.length() < 6.0 \
			and rad_to_deg(r.linear_velocity.angle_to(para)) <= Feel.f("ralo_cone"):
		r.linear_velocity = para.normalized() * maxf(r.linear_velocity.length(), 4.0)


## Ponto do canal mais perto de p (xz): {p: Vector3 na água, d: distância xz, c: índice do canal, s: distância ao longo}.
func ponto_canal(p: Vector3) -> Dictionary:
	var melhor := {"p": p, "d": INF, "c": -1, "s": 0.0}
	for ci in sala.canais.size():
		var cn: Dictionary = sala.canais[ci]
		var pts: Array = cn["pts"]
		var acum := 0.0
		for k in pts.size() - 1:
			var a := Cenario.v3(pts[k])
			var b := Cenario.v3(pts[k + 1])
			var q := Geometry3D.get_closest_point_to_segment(Vector3(p.x, a.y, p.z), a, b)
			var d := Vector2(p.x - q.x, p.z - q.z).length()
			if d < float(melhor["d"]):
				melhor = {"p": q, "d": d, "c": ci, "s": acum + a.distance_to(q)}
			acum += a.distance_to(b)
	return melhor


func _restos_moinho(r: Resto, p: Vector3) -> void:
	# queimar: só a estufa
	if r.tipo == "queimar" and queimando == null:
		if tem_no("fole_bolso"):
			for fx: Vector3 in sala.fogos_extra:
				if (fx - p).length() < Feel.f("fogo_extra_raio"):
					_boca_fogo = fx
					_entrar_fogo(r)
					return
		if (sala.boca - p).length() < Feel.f("ralo_raio"):
			_boca_fogo = sala.boca
			_entrar_fogo(r)
			return
	# tremonha (mezanino): só restos pequenos; o grande entala
	if sala.tremonha != Vector3.INF and (sala.tremonha - p).length() < Feel.f("tremonha_raio"):
		_tremonha(r)
		return
	# o canal: caiu na água em qualquer ponto
	var q := ponto_canal(p)
	var cn: Dictionary = sala.canais[int(q["c"])] if int(q["c"]) >= 0 else {}
	if not cn.is_empty() and float(q["d"]) < float(cn.get("largura", 1.2)) * 0.5 + 0.05 and p.y < 0.0:
		_ao_canal(r)
		return
	# ajuda de mira ao longo da margem: voando na direção da água, a física perdoa
	if r.voando > 0.0 and r.linear_velocity.length() > 1.0 and float(q["d"]) < Feel.f("canal_ajuda_dist") and not cn.is_empty():
		var para := (q["p"] as Vector3) - p
		var vh := Vector3(r.linear_velocity.x, 0, r.linear_velocity.z)
		var ph := Vector3(para.x, 0, para.z)
		if vh.length() > 0.5 and ph.length() > 0.05 and rad_to_deg(vh.angle_to(ph)) <= Feel.f("ralo_cone"):
			var alvo := ph.normalized() * maxf(vh.length(), 3.0)
			r.linear_velocity = Vector3(alvo.x, r.linear_velocity.y, alvo.z)


## O resto cai na água e desce com a correnteza (visível) até a roda, que o cospe lá fora com as moedas.
func _ao_canal(r: Resto) -> void:
	if r.engolido:
		return
	r.engolido = true
	r.freeze = true
	r.collision_layer = 0
	r.collision_mask = 0
	if jog.segurado == r:
		jog.segurado = null
	restos_vivos.erase(r)
	var q := ponto_canal(r.global_position)
	var cn: Dictionary = sala.canais[maxi(int(q["c"]), 0)]
	var pts: Array = cn["pts"]
	var fim := Cenario.v3(pts[pts.size() - 1])
	var cuspe := Cenario.v3(cn["cuspe"])
	var ini := q["p"] as Vector3 + Vector3(0, 0.08, 0)
	var vel := Feel.f("canal_vel")
	var tw := create_tween()
	tw.tween_property(r, "global_position", ini, 0.25)
	tw.tween_property(r, "global_position", Vector3(fim.x, ini.y, fim.z), maxf(ini.distance_to(fim) / vel, 0.2))
	tw.parallel().tween_property(r, "rotation", r.rotation + Vector3(0, TAU * 1.5, 0), maxf(ini.distance_to(fim) / vel, 0.2))
	tw.tween_callback(_cuspir.bind(r, cuspe))
	Som.tocar("puf", 0.8, -6.0)
	_particulas(ini, Color(0.75, 0.85, 1.0), 10, 1.8)
	Jogo.log_lab("LAB canal entrou %s tipo=%s em=%s t=%.2f" % [r.d["nome"], r.tipo, ini, t_local])
	_no_canal.append(r)


## A roda: lixo vira moeda (o mesmo arroto da fornalha); o que não é lixo volta para a margem.
func _cuspir(r: Resto, cuspe: Vector3) -> void:
	_no_canal.erase(r)
	if not is_instance_valid(r):
		return
	_particulas(cuspe, Color(0.8, 0.9, 1.0), 16, 3.0)
	if r.tipo == "resto" or r.tipo == "tapete":
		Som.tocar("arroto", _rng.randf_range(0.9, 1.15))
		_fez["fornalha"] = true
		r.visible = false
		r.global_position = cuspe
		fechar(r, "ralo")
		Jogo.log_lab("LAB roda cuspiu %s (fechou) t=%.2f" % [r.d["nome"], t_local])
		return
	# queimar, guardar, artefato, pista: a roda devolve para a margem (não é lixo de rio)
	var volta := Vector3(1.8, 0.4, sala.boca.z - 0.2)   # bolso leste do fundo, junto da roda
	r.engolido = false
	r.freeze = false
	r.collision_layer = 4
	r.collision_mask = 1 | 4 | 32
	r.visible = true
	r.global_position = volta
	r.linear_velocity = Vector3(0.5, 1.5, 0.5)
	restos_vivos.append(r)
	Som.tocar("puf")
	hud.texto_mundo(volta, Txt.t("roda_cuspiu"), Color(0.8, 0.9, 1.0))
	Jogo.log_lab("LAB roda devolveu %s tipo=%s t=%.2f" % [r.d["nome"], r.tipo, t_local])


## "Pequeno" para a tremonha: o maior lado do resto até tremonha_max (grãos, escamas, gosma; cacos e sacos não).
func cabe_na_tremonha(r: Resto) -> bool:
	var t: Vector3 = r.d.get("tam", Vector3.ONE)
	return r.tipo == "resto" and maxf(t.x, maxf(t.y, t.z)) <= Feel.f("tremonha_max")


func _tremonha(r: Resto) -> void:
	if r.segurado:
		return
	if t_local < _tremonha_trava or not cabe_na_tremonha(r):
		# entalou: a tremonha trava uns segundos e cospe de volta no mezanino
		if t_local >= _tremonha_trava:
			_tremonha_trava = t_local + Feel.f("tremonha_trava")
			entalados += 1
			hud.texto_mundo(sala.tremonha, Txt.t("tremonha_entalou"), Color(1, 0.6, 0.3))
			Som.tocar("erro", 0.8)
			Jogo.log_lab("LAB tremonha entalou %s t=%.2f" % [r.d["nome"], t_local])
		r.freeze = true
		r.global_position = sala.tremonha + Vector3(0, 0.15, 0)
		get_tree().create_timer(maxf(_tremonha_trava - t_local, 0.3)).timeout.connect(_tremonha_cospe.bind(r))
		return
	r.engolido = true
	r.freeze = true
	r.collision_layer = 0
	r.collision_mask = 0
	restos_vivos.erase(r)
	var tw := create_tween()
	tw.tween_property(r, "global_position", sala.tremonha + Vector3(0, -0.3, 0), Feel.f("ralo_succao"))
	tw.parallel().tween_property(r, "scale", Vector3.ONE * 0.1, Feel.f("ralo_succao"))
	tw.tween_callback(func() -> void:
		Som.tocar("arroto", _rng.randf_range(1.1, 1.3))
		_particulas(sala.tremonha, Color(0.95, 0.92, 0.85), 12, 1.6)
		r.visible = false)
	_fez["fornalha"] = true
	Jogo.log_lab("LAB tremonha moeu %s t=%.2f" % [r.d["nome"], t_local])
	fechar(r, "tremonha")


func _tremonha_cospe(r: Resto) -> void:
	if not is_instance_valid(r) or r.engolido or r.segurado:
		return
	r.freeze = false
	r.global_position = sala.tremonha + Vector3(0, 0.1, 0.6)
	r.linear_velocity = Vector3(0, 1.2, 1.5)
	Som.tocar("puf")


# ---------- r20: a Torre — poço (ralo em coluna), atanor, calha, relógio de flores ----------
var _devolvendo: Array = []
var _deslizando := false
var _aviso_calha := 0.0
var _rel_t := 0.0
var _rel_dorme := -1
var _rel_aviso := -1
var _rel_sebe_pendente := -1
var _escondidas := {}   # prova -> [layer, visible]


func _y_andar(y: float, xz := Vector2.INF) -> float:
	var an: Array = Cenario.atual.get("andares", [])
	var fy := 0.0
	for a: Dictionary in an:
		if float(a["y"]) <= y + 0.6 and float(a["y"]) > fy:
			if xz != Vector2.INF and a.has("ret"):
				var dentro := false
				for q: Array in a["ret"]:
					if Rect2(float(q[0]), float(q[1]), float(q[2]) - float(q[0]), float(q[3]) - float(q[1])).has_point(xz):
						dentro = true
				if not dentro:
					continue
			fy = float(a["y"])
	return fy


func _ao_poco(r: Resto) -> void:
	var p := r.global_position
	if r.tipo == "artefato":
		Jogo.log_lab("LAB poco artefato quebrou t=%.2f" % t_local)
		quebrar_artefato(r, 9.9)
		return
	if r.tipo == "resto" or r.tipo == "tapete" or r.tipo == "caco":
		r.engolido = true
		r.freeze = true
		r.collision_layer = 0
		r.collision_mask = 0
		if jog.segurado == r:
			jog.segurado = null
		restos_vivos.erase(r)
		var tw := create_tween()
		tw.tween_property(r, "global_position", Vector3(p.x * 0.3, 14.0, p.z * 0.3), 1.6)
		tw.parallel().tween_property(r, "rotation", r.rotation + Vector3(0, TAU * 3.0, 0), 1.6)
		tw.tween_callback(func() -> void:
			r.visible = false
			_particulas(Vector3(0, 12.0, 0), Color(0.75, 0.85, 1.0), 12, 2.0))
		Som.tocar("arroto", _rng.randf_range(1.0, 1.2))
		_particulas(Vector3(p.x, p.y + 0.3, p.z), Color(0.7, 0.8, 1.0), 10, 1.5)
		_fez["fornalha"] = true
		Jogo.log_lab("LAB poco levou %s t=%.2f" % [r.d["nome"], t_local])
		fechar(r, "ralo")
		return
	# o poço só leva restos: o resto volta ao parapeito do mesmo andar, com um sopro
	_devolvendo.append(r)
	r.freeze = true
	var fy := _y_andar(p.y)
	var dir := Vector2(p.x, p.z).normalized() if Vector2(p.x, p.z).length() > 0.05 else Vector2(0, 1)
	var volta := Vector3(dir.x * 1.65, fy + 0.4, dir.y * 1.65)
	var tw2 := create_tween()
	tw2.tween_property(r, "global_position", volta, 1.0)
	tw2.tween_callback(func() -> void:
		r.freeze = false
		r.linear_velocity = Vector3(dir.x, 0.5, dir.y)
		_devolvendo.erase(r))
	Som.tocar("puf")
	_particulas(Vector3(p.x, fy + 0.6, p.z), Color(0.8, 0.85, 1.0), 12, 2.0)
	hud.texto_mundo(volta, Txt.t("poco_recusou"), Color(0.75, 0.85, 1.0))
	Jogo.log_lab("LAB poco devolveu %s tipo=%s t=%.2f" % [r.d["nome"], r.tipo, t_local])


func _restos_torre(r: Resto, p: Vector3) -> void:
	if r.tipo == "queimar" and queimando == null:
		if tem_no("fole_bolso"):
			for fx: Vector3 in sala.fogos_extra:
				if (fx - p).length() < Feel.f("fogo_extra_raio"):
					_boca_fogo = fx
					_entrar_fogo(r)
					return
		if (sala.boca - p).length() < Feel.f("ralo_raio"):
			_boca_fogo = sala.boca
			_entrar_fogo(r)
			return
	# ajuda de mira: voando para o poço, a física perdoa
	if r.voando > 0.0 and r.linear_velocity.length() > 1.0 and (r.tipo == "resto" or r.tipo == "tapete"):
		var c0: Vector2 = (sala.pocos[0] as Dictionary)["centro"]
		var ph := Vector3(c0.x - p.x, 0, c0.y - p.z)
		var vh := Vector3(r.linear_velocity.x, 0, r.linear_velocity.z)
		if ph.length() < 4.0 and vh.length() > 0.5 and rad_to_deg(vh.angle_to(ph)) <= Feel.f("ralo_cone"):
			var alvo := ph.normalized() * maxf(vh.length(), 3.0)
			r.linear_velocity = Vector3(alvo.x, r.linear_velocity.y, alvo.z)
	# jardim: objeto largado numa passagem vai com "puf" para o anel de dentro
	var jc := sala.jardim_centro   # r23: o jardim pode estar no pátio
	if not sala.canteiros.is_empty() and r.parado_t > 0.4 and absf(p.y - jc.y) < 0.6:
		for ct: Dictionary in sala.canteiros:
			var ps: Vector3 = ct["passagem"]
			if Vector2(p.x - ps.x, p.z - ps.z).length() < 0.6:
				var dirp := Vector2(ps.x - jc.x, ps.z - jc.z).normalized()
				r.global_position = Vector3(jc.x + dirp.x * 1.75, jc.y + 0.35, jc.z + dirp.y * 1.75)
				r.linear_velocity = Vector3.ZERO
				_particulas(r.global_position, Color(0.8, 0.8, 0.8), 10, 1.4)
				Som.tocar("puf")
				Jogo.log_lab("LAB passagem puf %s t=%.2f" % [r.d["nome"], t_local])
				break


func _torre_process(delta: float) -> void:
	# calha: só desce; quem carrega o artefato não entra
	if sala.calha_boca != Vector3.INF and not _deslizando:
		var b := sala.calha_boca
		var jp := jog.global_position
		if Vector2(jp.x - b.x, jp.z - b.z).length() < 0.55 and absf(jp.y - b.y) < 0.8:
			if jog.segurado != null and jog.segurado.tipo == "artefato":
				var fora := Vector3(jp.x - b.x, 0, jp.z - b.z).normalized()
				if fora.length() < 0.1:
					fora = Vector3(1, 0, 0)
				jog.global_position = Vector3(b.x, jp.y, b.z) + fora * 0.75
				if sala.disco != null and not _disco_fora:
					sala.disco_estado("nao")
					get_tree().create_timer(1.2).timeout.connect(func() -> void:
						if not _disco_fora:
							sala.disco_estado("aceso"))
				if t_local - _aviso_calha > 1.5:
					_aviso_calha = t_local
					hud.avisar(Txt.t("calha_artefato"), Color(1, 0.6, 0.3), 1.4)
					Som.tocar("erro", 0.9)
					Jogo.log_lab("LAB calha barrou o artefato t=%.2f" % t_local)
			else:
				_deslizar()
	if sala.canteiros.is_empty():
		return
	# Relógio de Flores: a cada 15 s um canteiro dorme (ordem horária); aviso 3 s antes; sempre 3 acordados
	_rel_t += delta
	var ciclo := Feel.f("relogio_ciclo")
	var k := int(_rel_t / ciclo) % sala.canteiros.size()
	var prox := (k + 1) % sala.canteiros.size()
	if fmod(_rel_t, ciclo) > ciclo - Feel.f("relogio_aviso") and _rel_aviso != prox:
		_rel_aviso = prox
		sala.canteiro_aviso(prox, true)
		Jogo.log_lab("LAB relogio aviso canteiro=%d t=%.2f" % [prox, t_local])
	if k != _rel_dorme:
		if _rel_dorme >= 0:
			_canteiro_acorda(_rel_dorme)
		_rel_dorme = k
		sala.canteiro_aviso(k, false)
		_canteiro_dorme(k)
	if _rel_sebe_pendente >= 0:
		var ps: Vector3 = (sala.canteiros[_rel_sebe_pendente] as Dictionary)["passagem"]
		var jp2 := jog.global_position
		if Vector2(jp2.x - ps.x, jp2.z - ps.z).length() > 0.95 or absf(jp2.y - ps.y) > 1.5:
			sala.canteiro_sebe(_rel_sebe_pendente, true)
			Jogo.log_lab("LAB relogio sebe fechou canteiro=%d t=%.2f" % [_rel_sebe_pendente, t_local])
			_rel_sebe_pendente = -1


func _canteiro_dorme(k: int) -> void:
	sala.canteiro_folhas(k, true)
	_rel_sebe_pendente = k   # a sebe espera o jogador sair da passagem
	for pr: Node in provas:
		if not is_instance_valid(pr) or int((pr.get("d") as Dictionary).get("canteiro", -1)) != k:
			continue
		var co := pr as CollisionObject3D
		_escondidas[pr] = [co.collision_layer if co else 0, (pr as Node3D).visible]
		if co:
			co.collision_layer = 0
		(pr as Node3D).visible = false
	Jogo.log_lab("LAB relogio dorme canteiro=%d t=%.2f" % [k, t_local])


func _canteiro_acorda(k: int) -> void:
	sala.canteiro_folhas(k, false)
	if _rel_sebe_pendente == k:
		_rel_sebe_pendente = -1
	sala.canteiro_sebe(k, false)
	for pr: Node in _escondidas.keys():
		if not is_instance_valid(pr) or int((pr.get("d") as Dictionary).get("canteiro", -1)) != k:
			continue
		var st: Array = _escondidas[pr]
		var co := pr as CollisionObject3D
		if co:
			co.collision_layer = int(st[0])
		(pr as Node3D).visible = bool(st[1])
		_escondidas.erase(pr)
	Jogo.log_lab("LAB relogio acorda canteiro=%d t=%.2f" % [k, t_local])


## r38 (D087, torre-r4): o disco mágico. Acende 0,4 s, sobe 0,3 m e desliza por cima do parapeito sul (0,6 s), desce
## reto pela face de fora até o pátio (2,0 s, com freio) e pousa; volta vazio em 6 s. Leva o que está na mão.
var _disco_fora := false


func _disco_descer() -> void:
	_deslizando = true
	_disco_fora = true
	jog.set_physics_process(false)
	var dk: Node3D = sala.disco
	var b := sala.calha_boca
	var s0 := sala.calha_saida
	var sobe := Vector3(b.x, b.y + 0.33, b.z)
	var fora := Vector3(s0.x, b.y + 0.33, s0.z)
	var chao := Vector3(s0.x, s0.y + 0.03, s0.z)
	var acima := Vector3(0, 0.18 + 0.9, 0)
	var tw := create_tween()
	tw.tween_interval(0.4)
	tw.tween_property(dk, "global_position", sobe, 0.3).set_trans(Tween.TRANS_SINE)
	tw.tween_property(dk, "global_position", fora, 0.6).set_trans(Tween.TRANS_SINE)
	tw.tween_property(dk, "global_position", chao, 2.0).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	tw.tween_callback(func() -> void:
		jog.set_physics_process(true)
		_deslizando = false
		sala.disco_estado("apagado")
		Som.tocar("puf", 1.4, -6.0)
		Jogo.log_lab("LAB disco desceu t=%.2f" % t_local))
	tw.tween_interval(0.8)
	tw.tween_property(dk, "global_position", fora, 3.0).set_trans(Tween.TRANS_SINE)
	tw.tween_property(dk, "global_position", sobe, 1.2)
	tw.tween_property(dk, "global_position", b + Vector3(0, 0.03, 0), 1.0)
	tw.tween_callback(func() -> void:
		_disco_fora = false
		sala.disco_estado("aceso")
		Jogo.log_lab("LAB disco voltou t=%.2f" % t_local))
	# o jogador vai em cima do disco enquanto ele desce
	var segue := func(_v: float) -> void:
		if _deslizando and is_instance_valid(dk):
			jog.global_position = dk.global_position + acima
	var tw2 := create_tween()
	tw2.tween_method(segue, 0.0, 1.0, 3.3)
	Som.tocar("puf", 0.6)
	Jogo.log_lab("LAB disco entrou t=%.2f" % t_local)


func _deslizar() -> void:
	if sala.disco != null:
		if not _disco_fora:
			_disco_descer()
		return
	_deslizando = true
	jog.set_physics_process(false)
	var b := sala.calha_boca
	var s0 := sala.calha_saida
	var pts: Array[Vector3] = [b + Vector3(0, 0.9, 0), Vector3(-5.0, 6.5, 1.0), Vector3(-5.2, 4.0, 3.2), Vector3(-3.6, 1.6, 5.2), s0 + Vector3(0, 0.9, 0)]
	var tw := create_tween()
	for q: Vector3 in pts:
		tw.tween_property(jog, "global_position", q, 0.45)
	tw.tween_callback(func() -> void:
		jog.set_physics_process(true)
		_deslizando = false
		Jogo.log_lab("LAB calha desceu t=%.2f" % t_local))
	Som.tocar("puf", 0.6)
	Jogo.log_lab("LAB calha entrou t=%.2f" % t_local)


# ---------- r37 (D075): item assentado não fica dentro do chão nem dentro de decoração ----------
## --lab-teste=assentar --lab-cenario=X [--lab-assentar-n=200] [--lab-assentar-dias=0,1]: para cada contrato
## (seed a seed, até N por ataque × tamanho), espera a física assentar e confere cada objeto solto (Resto):
## 1) a forma de colisão não entra mais de 3 cm em nada do mundo; 2) a caixa visual (encolhida) não corta
## nenhum triângulo do cenário (chão, móvel, decoração). Ao fim imprime TESTE assentar OK|FALHOU.
static var _as_tri: Dictionary = {}
static var _as_conta: Dictionary = {}
static var _as_seed := 0
static var _as_total := 0
static var _as_falhas := 0
static var _as_cat: Dictionary = {}
static var _as_ex: Array = []
static var _as_dia_i := 0
const AS_CEL := 0.5


## r45: o que o look e a noite acrescentam (faixas de contato, céu, mata, peças de chão, faixa da lua) é só visual.
func _so_visual(n: Node) -> bool:
	var a: Node = n
	while a != null and a != sala:
		if a.has_meta("so_visual"):
			return true
		a = a.get_parent()
	return false


func _as_triangulos() -> Dictionary:
	var k := "%s/%s" % [str(c.get("cenario", "")), str(c["tamanho"])]
	if _as_tri.has(k):
		return _as_tri[k]
	var grade := {}
	var grandes := PackedVector3Array()
	var donos := {}
	var donos_g: Array = []
	var fontes: Array = []   # [dono, faces, xf]
	for n: Node in sala.find_children("*", "MeshInstance3D", true, false):
		var mi := n as MeshInstance3D
		if mi.mesh == null or not mi.is_visible_in_tree() or _so_visual(mi):
			continue
		fontes.append([str(sala.get_path_to(mi)), mi.mesh.get_faces(), mi.global_transform])
	for n: Node in sala.find_children("*", "MultiMeshInstance3D", true, false):
		var mm := n as MultiMeshInstance3D
		if mm.multimesh == null or mm.multimesh.mesh == null or not mm.is_visible_in_tree() or _so_visual(mm):
			continue
		var fm: PackedVector3Array = mm.multimesh.mesh.get_faces()
		var xfs: Array = mm.get_meta("xfs", [])
		for ki in mm.multimesh.instance_count:
			var xi: Transform3D = xfs[ki] if ki < xfs.size() else mm.multimesh.get_instance_transform(ki)
			fontes.append([str(sala.get_path_to(mm)), fm, mm.global_transform * xi])
	for fo: Array in fontes:
		var dono: String = fo[0]
		var f: PackedVector3Array = fo[1]
		var xf: Transform3D = fo[2]
		for t in range(0, f.size(), 3):
			var v0 := xf * f[t]
			var v1 := xf * f[t + 1]
			var v2 := xf * f[t + 2]
			var mn := v0.min(v1).min(v2)
			var mx := v0.max(v1).max(v2)
			if mx.x - mn.x > 4.0 or mx.z - mn.z > 4.0:
				grandes.append_array([v0, v1, v2])
				donos_g.append(dono)
				continue
			for ix in range(floori(mn.x / AS_CEL), floori(mx.x / AS_CEL) + 1):
				for iz in range(floori(mn.z / AS_CEL), floori(mx.z / AS_CEL) + 1):
					var ck := Vector2i(ix, iz)
					if not grade.has(ck):
						grade[ck] = PackedVector3Array()
						donos[ck] = []
					(grade[ck] as PackedVector3Array).append_array([v0, v1, v2])
					(donos[ck] as Array).append(dono)
	_as_tri[k] = {"grade": grade, "grandes": grandes, "donos": donos, "donos_g": donos_g}
	return _as_tri[k]


static func _as_tri_corta(caixa: AABB, a: Vector3, b: Vector3, cc: Vector3) -> bool:
	var ta := AABB(a, Vector3.ZERO).expand(b).expand(cc)
	if not ta.intersects(caixa.grow(0.001)):
		return false
	for v: Vector3 in [a, b, cc]:
		if caixa.has_point(v):
			return true
	for e: Array in [[a, b], [b, cc], [cc, a]]:
		if caixa.intersects_segment(e[0], e[1]):
			return true
	var p0 := caixa.position
	var s := caixa.size
	var cantos: Array = []
	for i in 8:
		cantos.append(p0 + Vector3(s.x * (i & 1), s.y * ((i >> 1) & 1), s.z * ((i >> 2) & 1)))
	for par: Array in [[0, 7], [1, 6], [2, 5], [3, 4], [0, 2], [1, 3], [4, 6], [5, 7], [0, 1], [2, 3], [4, 5], [6, 7], [0, 4], [1, 5], [2, 6], [3, 7]]:
		if Geometry3D.segment_intersects_triangle(cantos[par[0]], cantos[par[1]], a, b, cc) != null:
			return true
	return false


func _as_aabb(r: Node3D) -> AABB:
	# r37: pelos vértices de verdade (a caixa da malha girada passa do objeto e acusava chão inexistente)
	var out := AABB()
	var tem := false
	for n: Node in r.find_children("*", "MeshInstance3D", true, false):
		var mi := n as MeshInstance3D
		if mi.mesh == null or not mi.is_visible_in_tree():
			continue
		var xf := mi.global_transform
		var f: PackedVector3Array = mi.mesh.get_faces()
		for v: Vector3 in f:
			var w := xf * v
			if not tem:
				out = AABB(w, Vector3.ZERO)
				tem = true
			else:
				out = out.expand(w)
	return out if tem else AABB(r.global_position, Vector3.ZERO)


func _as_falha(r: Resto, motivo: String, dono: String) -> void:
	_as_falhas += 1
	var nm := str(r.d.get("nome", r.tipo))
	var kk := "%s/%s/%s" % [str(c["tamanho"]), motivo.get_slice("_", 0), dono.get_slice("/", 0)]
	_as_cat[kk] = int(_as_cat.get(kk, 0)) + 1
	if _as_ex.size() < int(Jogo.lab.get("assentar-ex", "30")):
		_as_ex.append("%s seed=%d %s %s pos=%s %s" % [str(c["tamanho"]), int(c["seed"]), nm, motivo, r.global_position.snapped(Vector3.ONE * 0.01), dono])


func _teste_assentar() -> void:
	# r37 (reforço do dono: "o item do chão não fica dentro nem cai dentro de estruturas"), 3 fases por contrato:
	#  nasce   = no quadro em que nasce (antes da física): caixa visual e colisão fora de tudo; nenhuma prova
	#            (nem decalque de sujeira) dentro de vão de porta;
	#  assenta = depois de a física assentar (1,2 s);
	#  cai     = cada objeto solto sobe 1,5 m e é arremessado a 6 m/s numa direção sorteada (contra parede,
	#            móvel, mureta, cais); 1,6 s depois, nada atravessado, enterrado, dentro de estrutura ou em vão.
	var tri := _as_triangulos()
	Engine.time_scale = float(Jogo.lab.get("assentar-vel", "4"))   # a física roda nos mesmos passos de 1/60 s, em menos quadros
	await get_tree().physics_frame
	_as_fase("nasce", tri)
	for p: Node in provas:
		if p is Mancha and is_instance_valid(p):
			var vm := _as_vao((p as Node3D).global_position)
			if vm != "":
				_as_total += 1
				_as_falhas += 1
				_as_reg("nasce", "vao_" + vm, str((p as Mancha).d.get("nome", "mancha")), (p as Node3D).global_position, "decalque")
	await get_tree().create_timer(float(Jogo.lab.get("assentar-t", "1.2")) + 1.0).timeout
	_as_fase("assenta", tri)
	if not Jogo.lab.has("assentar-sem-queda"):
		var rng := RandomNumberGenerator.new()
		rng.seed = int(c["seed"])
		for r: Resto in restos_vivos.duplicate():
			if not is_instance_valid(r) or r == tapete or r.grudado or r.freeze:
				continue
			r.global_position += Vector3(0, 1.5, 0)
			var a := rng.randf_range(0.0, TAU)
			r.linear_velocity = Vector3(cos(a), 0.4, sin(a)) * 6.0
			r.sleeping = false
		await get_tree().create_timer(2.5).timeout   # a medição só vale parado (em movimento o contato entra uns cm)
		_as_fase("cai", tri)
	await _as_proximo()


## O vão de porta (x/z) onde cai o ponto, ou "" (vão de 1,2 m, 0,35 m para cada lado do plano da parede).
func _as_vao(p: Vector3) -> String:
	for po: Dictionary in Cenario.atual.get("portas", []):
		var pp: Vector2 = po["pos"]
		var nn: Vector2 = po["normal"]
		var d := Vector2(p.x, p.z) - pp
		var ao_longo := absf(d.dot(Vector2(-nn.y, nn.x)))
		var atraves := absf(d.dot(nn))
		if ao_longo < 0.6 and atraves < 0.35 and p.y < 2.2:
			return "%s-%s" % [po["a"], po["b"]]
	return ""


func _as_reg(fase: String, motivo: String, nm: String, pos: Vector3, dono: String) -> void:
	var kk := "%s/%s/%s/%s" % [str(c["tamanho"]), fase, motivo.get_slice("_", 0), dono.get_slice("/", 0)]
	_as_cat[kk] = int(_as_cat.get(kk, 0)) + 1
	if _as_ex.size() < int(Jogo.lab.get("assentar-ex", "30")):
		_as_ex.append("%s seed=%d %s %s %s pos=%s %s" % [str(c["tamanho"]), int(c["seed"]), fase, nm, motivo, pos.snapped(Vector3.ONE * 0.01), dono])


func _as_fase(fase: String, tri: Dictionary) -> void:
	var esp := get_world_3d().direct_space_state
	var todos: Array = restos_vivos.filter(func(x: Variant) -> bool: return is_instance_valid(x))
	var rids: Array = []
	for x: Resto in todos:
		rids.append(x.get_rid())
	if jog:
		rids.append(jog.get_rid())
	for r: Resto in todos:
		if r == tapete or r.grudado or r.engolido or r.no_fogo or not r.is_inside_tree() or r == jog.segurado:
			continue   # grudado: meio afundado na gosma de propósito (Resto.grudar)
		if fase == "cai" and (r.global_position.y < -0.3 and local_agua_ok(r)):
			continue   # caiu na água/canal/vala de propósito (o mar leva, o canal carrega): não é estrutura
		if fase != "nasce" and r.linear_velocity.length() > 0.15:
			continue   # ainda rolando: não é estado final
		_as_total += 1
		var nm := str(r.d.get("nome", r.tipo))
		var falha := ""
		var dono := ""
		# 0) caiu para fora do mundo
		if r.global_position.y < -6.0:
			falha = "fora_do_mundo"
		# 1) colisão: penetração no mundo
		if falha == "":
			var pen := 0.0
			for cs: Node in r.find_children("*", "CollisionShape3D", false, false):
				var q := PhysicsShapeQueryParameters3D.new()
				q.shape = (cs as CollisionShape3D).shape
				q.transform = (cs as CollisionShape3D).global_transform
				q.collision_mask = r.collision_mask
				q.exclude = rids
				q.margin = 0.0
				var pares: Array = esp.collide_shape(q, 16)
				for i in range(0, pares.size() - 1, 2):
					pen = maxf(pen, (pares[i] as Vector3).distance_to(pares[i + 1]))
				if pen > 0.08 and dono == "":
					for h: Dictionary in esp.intersect_shape(q, 4):
						dono = str((h["collider"] as Node).name) + "<" + str((h["collider"] as Node).get_parent().name) + "@" + str(snappedf((h["collider"] as Node3D).global_position.x, 0.01)) + "," + str(snappedf((h["collider"] as Node3D).global_position.z, 0.01))   # r38b: de quem é a colisão
						break
			# r37: a colisão de 3 cm é mais grossa que a malha de um caco: o que o dono vê é a caixa visual (abaixo).
			# A penetração só reprova sozinha quando é funda (> 8 cm, o objeto está mesmo atravessado)
			if pen > 0.08:
				falha = "colisao_%.2f" % pen
		# 2) visual: a caixa encolhida não corta o cenário
		if falha == "":
			var bx := _as_aabb(r)
			var g := Vector3(maxf(0.015, bx.size.x * 0.1), maxf(0.015, bx.size.y * 0.1), maxf(0.015, bx.size.z * 0.1))
			bx.position += g
			bx.size -= g * 2.0
			if bx.size.x > 0.0 and bx.size.y > 0.0 and bx.size.z > 0.0:
				var gr: Dictionary = tri["grade"]
				var dn: Dictionary = tri["donos"]
				for ix in range(floori(bx.position.x / AS_CEL), floori(bx.end.x / AS_CEL) + 1):
					for iz in range(floori(bx.position.z / AS_CEL), floori(bx.end.z / AS_CEL) + 1):
						var ck := Vector2i(ix, iz)
						if dono != "" or not gr.has(ck):
							continue
						var arr: PackedVector3Array = gr[ck]
						for t in range(0, arr.size(), 3):
							if _as_tri_corta(bx, arr[t], arr[t + 1], arr[t + 2]):
								dono = str((dn[ck] as Array)[t / 3])
								if Jogo.lab.has("assentar-dbg"):
									print("ASDBG %s %s tri=%s %s %s caixa=%s" % [fase, nm, arr[t], arr[t + 1], arr[t + 2], bx])
								break
				if dono == "":
					var gg: PackedVector3Array = tri["grandes"]
					for t in range(0, gg.size(), 3):
						if _as_tri_corta(bx, gg[t], gg[t + 1], gg[t + 2]):
							dono = str((tri["donos_g"] as Array)[t / 3])
							break
				if dono != "":
					falha = "visual"
		# 3) vão de porta (só no nascimento e no assentar: o arremesso pode passar pela porta)
		if falha == "" and fase != "cai":
			var vv := _as_vao(r.global_position)
			if vv != "":
				falha = "vao_" + vv
				dono = "vao"
		if falha != "":
			_as_falhas += 1
			_as_reg(fase, falha, nm, r.global_position, dono)


## Na fase "cai", o objeto que foi parar na água (mar do Porto, canal do Moinho, poço da Torre) está onde o nível
## manda: não conta como atravessado.
func local_agua_ok(r: Resto) -> bool:
	return sala.porto != null or sala.barreira or not sala.pocos.is_empty()


func _as_proximo() -> void:
	if FileAccess.file_exists(str(Jogo.lab.get("assentar-parar", "user://assentar_parar"))):
		_as_dia_i = 99   # lab: um arquivo de parada encerra o teste e imprime o que já mediu
	# próximo contrato
	var dias: Array = []
	for x: String in str(Jogo.lab.get("assentar-dias", "0,1")).split(","):
		dias.append(int(x))
	var alvo := int(Jogo.lab.get("assentar-n", "200"))
	var cen := str(c.get("cenario", "forja"))
	var kc := "%d/%s" % [int(Jogo.dia), str(c["sinistro"])]
	_as_conta[kc] = int(_as_conta.get(kc, 0)) + 1
	while _as_dia_i < dias.size():
		var dia_v: int = dias[_as_dia_i]
		var falta := false
		for at: String in ["slime", "dragao", "roubo"]:
			if int(_as_conta.get("%d/%s" % [dia_v, at], 0)) < alvo:
				falta = true
		if not falta or _as_seed > 4000:
			_as_dia_i += 1
			_as_seed = 0
			continue
		while true:
			_as_seed += 1
			var cn := Gerador.gerar_seed(hash([cen, dia_v, _as_seed, "assentar"]), dia_v, [], cen)
			if int(_as_conta.get("%d/%s" % [dia_v, str(cn["sinistro"])], 0)) < alvo or _as_seed > 4000:
				Jogo.dia = dia_v
				Jogo.contrato = cn
				Jogo.contrato_novo = false
				if _as_seed % 25 == 0:
					print("ASSENTAR progresso itens=%d falhas=%d conta=%s" % [_as_total, _as_falhas, JSON.stringify(_as_conta)])
				Jogo.ir("local")
				return
	print("TESTE assentar %s itens=%d falhas=%d contratos=%s" % ["OK" if _as_falhas == 0 else "FALHOU", _as_total, _as_falhas, JSON.stringify(_as_conta)])
	print("ASSENTAR_CAT %s" % JSON.stringify(_as_cat))
	for e: String in _as_ex:
		print("ASSENTAR_EX %s" % e)
	get_tree().quit()


# ---------- r20: testes de laboratório da Torre (--lab-teste=<nome>); cada um imprime TESTE <nome> OK|FALHOU ----------
func _teste_lab(nome: String) -> void:
	if nome == "assentar":
		await _teste_assentar()   # r37: a 1ª conferência é no quadro do nascimento
		return
	await get_tree().create_timer(1.0).timeout
	match nome:
		"grade":
			# r21 debug: a grade do robô num andar (--lab-andar=N)
			_andar_grade = int(Jogo.lab.get("andar", "1"))
			_raio_grade = float(Jogo.lab.get("raio", "0.38"))
			for zz in range(-18, 19):
				var lin := ""
				for xx in range(-18, 19):
					lin += "." if _livre_grade(Vector2i(xx, zz)) else "#"
				print("GRADE z=%5.2f %s" % [zz * GRADE_LAB, lin])
			var pts_dbg: Array = []
			for v: String in str(Jogo.lab.get("pontos", "")).split(";", false):
				var xy := v.split(":")
				pts_dbg.append(Vector2(float(xy[0]), float(xy[1])))
			for pt: Vector2 in pts_dbg:
				print("LIVRE %s %s" % [pt, _livre_grade(Vector2i(roundi(pt.x / GRADE_LAB), roundi(pt.y / GRADE_LAB)))])
				var qd := PhysicsShapeQueryParameters3D.new()
				var shd := SphereShape3D.new()
				shd.radius = _raio_grade
				qd.shape = shd
				qd.transform = Transform3D(Basis.IDENTITY, Vector3(pt.x, float((andares_lab()[_andar_grade] as Dictionary)["y"]) + 0.6, pt.y))
				qd.collision_mask = 1 | 16 | 32
				for h: Dictionary in get_world_3d().direct_space_state.intersect_shape(qd, 8):
					var col: CollisionObject3D = h["collider"]
					print("HIT %s %s camada=%d em %s" % [pt, col.name, col.collision_layer, col.global_transform.origin])
		"sonda":
			# r20 debug: o que encosta no jogador agora (cápsula maior, todas as camadas)
			await get_tree().create_timer(float(Jogo.lab.get("sonda-t", "20"))).timeout
			var q := PhysicsShapeQueryParameters3D.new()
			var cap := CapsuleShape3D.new()
			cap.radius = 0.36
			cap.height = 1.85
			q.shape = cap
			q.transform = Transform3D(Basis.IDENTITY, jog.global_position + Vector3(0, 0.9, 0))
			q.collision_mask = 0xFFFF
			q.exclude = [jog.get_rid()]
			for h: Dictionary in get_world_3d().direct_space_state.intersect_shape(q, 16):
				var col: Node = h["collider"]
				print("SONDA %s camada=%d em %s jogador=%s" % [col.get_path(), (col as CollisionObject3D).collision_layer, (col as Node3D).global_transform.origin, jog.global_position])
		"torre_poco_filtra":
			# a erva (queimar) e um livro (guardar) voltam ao parapeito; a escama (resto) some; o artefato quebra
			var itens := {}
			for tp: Array in [["queimar", "p_queimar_erva", Vector3(0.3, 0.05, 0.3)], ["guardar", "p_guardar_livro", Vector3(0.07, 0.26, 0.19)], ["resto", "p_resto_dragao", Vector3(0.28, 0.05, 0.22)]]:
				var d := {"tipo": tp[0], "nome": tp[1], "pos": Vector3(0, 1.6, 0), "tam": tp[2], "forma": "caixa", "rot": 0.0, "valor": 10, "sup": "chao", "classe": "livro", "forma_lugar": "livro"}
				var r := _criar_resto(d, Color(0.8, 0.3, 0.8), str(tp[0]))
				provas.append(r)
				provas_alteradas.emit()
				itens[tp[1]] = r
				await get_tree().create_timer(2.5).timeout
			var art_ok := artefato != null and is_instance_valid(artefato)
			if art_ok:
				artefato.global_position = Vector3(0, 1.6, 0)
				artefato.linear_velocity = Vector3.ZERO
			await get_tree().create_timer(2.5).timeout
			var erva: Resto = itens["p_queimar_erva"]
			var livro: Resto = itens["p_guardar_livro"]
			var esc: Resto = itens["p_resto_dragao"]
			var ok := not erva.engolido and Vector2(erva.global_position.x, erva.global_position.z).length() > 1.1 \
				and not livro.engolido and Vector2(livro.global_position.x, livro.global_position.z).length() > 1.1 \
				and esc.engolido and (not art_ok or artefato_quebrado)
			print("TESTE torre_poco_filtra %s erva_r=%.2f livro_r=%.2f escama_engolida=%s artefato_quebrou=%s" % ["OK" if ok else "FALHOU",
				Vector2(erva.global_position.x, erva.global_position.z).length(), Vector2(livro.global_position.x, livro.global_position.z).length(), esc.engolido, artefato_quebrado])
		"torre_sebe_jogador_parado":
			# o jogador fica na passagem do canteiro que vai dormir; a sebe espera; ele sai; a sebe fecha
			var ciclo := Feel.f("relogio_ciclo")
			var k := (int(_rel_t / ciclo) + 1) % sala.canteiros.size()
			var ps: Vector3 = (sala.canteiros[k] as Dictionary)["passagem"]
			jog.global_position = ps + Vector3(0, 0.1, 0)
			var espera := ciclo - fmod(_rel_t, ciclo) + 0.5
			await get_tree().create_timer(espera).timeout
			var sebe: StaticBody3D = (sala.canteiros[k] as Dictionary)["sebe"]
			var esperou := sebe.collision_layer == 0 and _rel_sebe_pendente == k
			var jc2 := sala.jardim_centro
			var dir := Vector2(ps.x - jc2.x, ps.z - jc2.z).normalized()
			jog.global_position = Vector3(jc2.x + dir.x * 1.55, jc2.y + 0.1, jc2.z + dir.y * 1.55)
			await get_tree().create_timer(0.8).timeout
			var fechou := sebe.collision_layer == 1
			print("TESTE torre_sebe_jogador_parado %s esperou=%s fechou_depois=%s canteiro=%d" % ["OK" if esperou and fechou else "FALHOU", esperou, fechou, k])
		"torre_canteiro_pregos_meio":
			# um dano do canteiro que vai dormir leva 2 pregos; dorme e acorda; os pregos ficam
			var ciclo2 := Feel.f("relogio_ciclo")
			var k2 := (int(_rel_t / ciclo2) + 1) % sala.canteiros.size()
			var alvo: Dano = null
			for pr: Node in provas:
				if pr is Dano and int((pr.get("d") as Dictionary).get("canteiro", -1)) == k2:
					alvo = pr as Dano
					break
			if alvo == null:
				var d2 := {"tipo": "dano", "nome": "p_dano_vaso", "pos": sala.jardim_xf * Sala._pol(3.3, float((sala.canteiros[k2] as Dictionary)["ang"]), 8.25),
					"tam": Vector3(0.5, 0.5, 0.5), "normal": Vector3.UP, "sup": "chao", "face": "topo", "pregos": 4, "valor": 20, "canteiro": k2}
				alvo = Dano.new()
				add_child(alvo)
				alvo.setup(d2, self, Color(0.6, 0.4, 0.3))
				provas.append(alvo)
				provas_alteradas.emit()
			var antes := alvo.pregos_txt()
			alvo.pre_pregar()   # um prego já batido: o canteiro dorme com a batida pela metade
			var meio := alvo.pregos_txt()
			var espera2 := ciclo2 - fmod(_rel_t, ciclo2) + 0.5
			await get_tree().create_timer(espera2).timeout
			var dormindo := not alvo.visible
			await get_tree().create_timer(ciclo2).timeout
			var depois := alvo.pregos_txt()
			print("TESTE torre_canteiro_pregos_meio %s antes=%s meio=%s dormiu=%s depois=%s acordou_visivel=%s" % ["OK" if dormindo and depois == meio and meio != antes and alvo.visible else "FALHOU", antes, meio, dormindo, depois, alvo.visible])
		"zfight":
			# r23 (crítica D3): coleta os triângulos da cena para a auditoria godot-z-fighting
			var Zf: GDScript = load("res://lab/zfight_export.gd")
			var saida := str(Jogo.lab.get("zfight-out", "user://zfight.json"))
			var cx := AABB(Vector3(-6, -1, -6), Vector3(12, 11, 23))
			if Jogo.lab.has("zfight-aabb"):   # r37: x,y,z,sx,sy,sz (o Porto é mais comprido)
				var vv := str(Jogo.lab["zfight-aabb"]).split(",")
				cx = AABB(Vector3(float(vv[0]), float(vv[1]), float(vv[2])), Vector3(float(vv[3]), float(vv[4]), float(vv[5])))
			var err: int = Zf.write_scene(self, cx, saida)
			print("TESTE zfight coletado=%s em %s" % [err == OK, saida])
		"danos_ancorados":
			# r23 (D046): em 3 cenários × P/M/G × 12 sementes, todo dano tem suporte e fica a no máximo 0,3 m dele
			var piores := {}
			var falhas := 0
			var total := 0
			var nomes := {}
			for cid: String in ["forja", "moinho", "torre"]:
				for dia in 3:
					for sd in range(1, 13):
						var cc: Dictionary = Gerador.gerar_seed(sd * 7919, dia, [], cid)
						for pd: Dictionary in cc["provas"]:
							if str(pd["tipo"]) != "dano" and str(pd["tipo"]) != "goteira":
								continue
							total += 1
							nomes[str(pd["nome"])] = true
							if not pd.has("suporte"):
								falhas += 1
								print("DANO sem suporte %s %s %s" % [cid, pd["nome"], pd["pos"]])
								continue
							var tm: Vector3 = pd["tam"]
							var b := Basis.from_euler(Vector3(0, deg_to_rad(float(pd.get("rot_y", 0.0))), 0))
							if pd.has("normal") and str(pd.get("sup", "chao")) != "chao" and str(pd.get("sup", "")) != "teto":
								var nn: Vector3 = pd["normal"]
								b = Basis.from_euler(Vector3(0, atan2(nn.x, nn.z), 0))
							var loc: Vector3 = b.inverse() * ((pd["suporte"] as Vector3) - (pd["pos"] as Vector3))
							var cl := Vector3(clampf(loc.x, -tm.x * 0.5, tm.x * 0.5), clampf(loc.y, -tm.y * 0.5, tm.y * 0.5), clampf(loc.z, -tm.z * 0.5, tm.z * 0.5))
							var dist := loc.distance_to(cl)
							var k := cid + "/" + str(pd["nome"])
							piores[k] = maxf(float(piores.get(k, 0.0)), dist)
							if dist > 0.3:
								falhas += 1
			for k: String in piores.keys():
				print("DANO pior %s %.3f m" % [k, piores[k]])
			print("TESTE danos_ancorados %s danos=%d falhas=%d" % ["OK" if falhas == 0 else "FALHOU", total, falhas])
		"consertos_vitrine":
			# r24: para as capturas, antes e depois de cada conserto vivo (a câmera de frente para a peça)
			for nome_v: String in ["p_dano_tocha", "p_dano_armario", "p_dano_quadro"]:
				var dv: Dano = null
				for pr: Node in provas:
					if pr is Dano and str((pr as Dano).d["nome"]) == nome_v:
						dv = pr
				if dv == null:
					continue
				var fr := dv.global_basis.z.normalized()
				var alvo_v := dv.global_position
				jog.global_position = Vector3(alvo_v.x, 0.05, alvo_v.z) + Vector3(fr.x, 0, fr.z).normalized() * 1.9
				jog.yaw = atan2(fr.x, fr.z)
				jog.pitch = deg_to_rad(-8.0 if nome_v != "p_dano_armario" else -12.0)
				jog.rotation.y = jog.yaw
				jog.cam.rotation.x = jog.pitch
				await get_tree().create_timer(0.8).timeout
				print("VITRINE antes %s t=%.2f quadro=%d" % [nome_v, t_local, Engine.get_frames_drawn()])
				await get_tree().create_timer(0.4).timeout
				fechar(dv, "martelo")
				await get_tree().create_timer(0.8).timeout
				print("VITRINE depois %s t=%.2f quadro=%d" % [nome_v, t_local, Engine.get_frames_drawn()])
				await get_tree().create_timer(0.4).timeout
		"mansao_porta_sem_interacao":
			# r29: a porta de onda não é prova nem tem verbo (sem cordão); a mira nela não acha alvo
			var po: Node = sala.mansao.porta_onda if sala.mansao else null
			var ok := po != null and not provas.has(po) and not (po is Resto or po is Dano or po is Mancha)
			var cordao := find_child("*cordao*", true, false) == null
			jog.global_position = Vector3(-3.2, 3.0, -2.35)
			jog.rotation.y = deg_to_rad(90.0)
			jog.cam.rotation.x = 0.0
			await get_tree().create_timer(0.3).timeout
			jog._mirar()
			var sem_alvo: bool = jog.alvo == null
			print("TESTE mansao_porta_sem_interacao %s porta_e_prova=%s sem_cordao=%s mira_sem_alvo=%s" % ["OK" if ok and cordao and sem_alvo else "FALHOU",
				po != null and provas.has(po), cordao, sem_alvo])
		"mansao_onda":
			# r29: a porta de onda abre por progresso (o térreo sem prova) e, sem isso, pelo teto (85 s); o aviso dura 3 s
			if onda == null or onda.ondas.is_empty():
				print("TESTE mansao_onda FALHOU sem onda (rode no M)")
				return
			var fechada := not onda.aberta(2) and (sala.mansao.porta_onda.collision_layer & 1) != 0
			for p: Node in provas.duplicate():
				if onda.ala_de(p) in ["salao", "cozinha"]:
					fechar(p, "ralo")
			await get_tree().create_timer(Feel.f("relogio_aviso") + 0.6).timeout
			var abriu := onda.aberta(2) and sala.mansao.porta_onda.collision_layer == 0
			print("TESTE mansao_onda %s fechada_antes=%s abriu_por_progresso=%s em=%.1fs teto=%s faltam_cima=%d" % ["OK" if fechada and abriu and not onda.stats["teto"] else "FALHOU",
				fechada, abriu, float(onda.stats["abriu_t"]), onda.stats["teto"], onda.faltam_abertas()])
		"grudado":
			# r30 (CR-06): arrancar troca a poça por 2 pedaços sem mudar o pedido; a poça esfregada solta o objeto;
			# os pedaços caem em chão livre (a 0,4–0,8 m) e o soltar antes do tempo devolve o objeto à poça
			var gs: Array = provas.filter(func(x: Node) -> bool: return x is Resto and (x as Resto).grudado)
			var falhas: Array = []
			if gs.size() < 2:
				falhas.append("menos de 2 grudados (%d)" % gs.size())
			else:
				var a: Resto = gs[0]
				var b: Resto = gs[1]
				var y0 := a.global_position.y
				a.esticar(1.0, 0.5)
				a.voltar_grude(0.3)
				await get_tree().create_timer(0.4).timeout
				if absf(a.global_position.y - y0) > 0.01 or not a.grudado:
					falhas.append("soltar cedo nao devolveu (dy=%.3f)" % (a.global_position.y - y0))
				var ped := pedido_atual
				var n0 := provas.size()
				arrancar(a, 0.6)
				if pedido_atual != ped:
					falhas.append("pedido mudou %d -> %d" % [ped, pedido_atual])
				if provas.size() != n0 + 1:
					falhas.append("provas %d -> %d (esperado +1)" % [n0, provas.size()])
				if a.grudado or a.freeze:
					falhas.append("arrancado continua preso")
				await get_tree().create_timer(1.2).timeout
				for pr: Node in provas:
					if pr is Resto and str(pr.d["nome"]) == "p_resto_grude":
						var dxz := Vector2(pr.global_position.x - a.d["pos"].x, pr.global_position.z - a.d["pos"].z).length()
						if dxz < 0.2 or dxz > 1.2 or absf(pr.global_position.y - float(a.d["pos"].y) + 0.3) > 0.2:
							falhas.append("pedaco fora (d=%.2f y=%.2f)" % [dxz, pr.global_position.y])
				fechar(b.poca, "esfregar")
				if b.grudado or b.freeze:
					falhas.append("poca esfregada nao soltou")
			print("TESTE grudado %s %s" % ["OK" if falhas.is_empty() else "FALHOU", ", ".join(falhas)])
			get_tree().quit()
		"mansao_ralos":
			# r29: a pia leva o resto (e devolve o que não é resto à beira de quem jogou); a lareira queima; o fogão não aceita
			var r := _criar_resto({"pos": Vector3(-9.6, 1.0, 0.25), "tam": Vector3(0.25, 0.06, 0.22), "forma": "caixa", "rot": 0.0, "valor": 5, "nome": "p_resto_louca"}, Color.WHITE, "resto")
			var g := _criar_resto({"pos": Vector3(-7.0, 1.0, 0.25), "tam": Vector3(0.3, 0.1, 0.2), "forma": "caixa", "rot": 0.0, "valor": 5, "nome": "p_queimar_pano"}, Color.WHITE, "queimar")
			g.set_meta("saiu_de", Vector3(-7.0, 0, 1.4))
			await get_tree().create_timer(2.0).timeout
			var levou := r.engolido
			var voltou := not g.engolido and Vector2(g.global_position.x - -7.0, g.global_position.z - 1.4).length() < 1.0
			print("TESTE mansao_ralos %s pia_levou_resto=%s pano_voltou_a_beira=%s (%s)" % ["OK" if levou and voltou else "FALHOU", levou, voltou, g.global_position])
		"porto_virada_exata":
			# r28: resto que toca o baixio 0,5 s antes e 0,5 s depois de cada virada: antes da baixa leva, depois
			# fica na lama; antes da cheia fica na lama, depois leva (10 de 10)
			if mare == null:
				print("TESTE porto_virada_exata FALHOU sem mare")
				return
			var certos := 0
			var casos := [[19.5, true], [20.5, false], [39.5, false], [40.5, true], [59.5, true], [60.5, false], [79.5, false], [80.5, true], [99.5, true], [100.5, false]]
			for cs: Array in casos:
				mare.t_forcado = float(cs[0])
				var r := _criar_resto({"pos": Vector3(-6.0, -0.88, -7.5), "tam": Vector3(0.25, 0.06, 0.22), "forma": "caixa", "rot": 0.0,
					"valor": 5, "nome": "p_resto_dragao"}, Color.WHITE, "resto")
				r.freeze = true
				r.parado_t = 1.0
				r.global_position = Vector3(-6.0, -0.88, -7.5)
				mare.caiu(r)
				var levou := r.engolido
				if levou == bool(cs[1]):
					certos += 1
				Jogo.log_lab("LAB virada t=%.1f cheia=%s levou=%s" % [float(cs[0]), mare.cheia(), levou])
			mare.t_forcado = -1.0
			print("TESTE porto_virada_exata %s certos=%d/10" % ["OK" if certos == 10 else "FALHOU", certos])
		"porto_devolucao_8":
			# r28: 8 restos na lama (baixa) voltam aos pontos de devolução na virada; nenhum fica numa passagem (porta)
			mare.t_forcado = 25.0
			await get_tree().create_timer(0.1).timeout   # a maré vê a baixa antes (a virada é detectada no _process)
			var rs: Array = []
			for k in 8:
				var px: float = [-9.5, -8.5, -7.5, -6.5, -5.5, -4.5, -3.5, -2.6][k]   # baixio oeste (fora da carreira)
				var r := _criar_resto({"pos": Vector3(px, -0.88, -6.5), "tam": Vector3(0.25, 0.06, 0.22), "forma": "caixa", "rot": 0.0,
					"valor": 5, "nome": "p_resto_dragao"}, Color.WHITE, "resto")
				r.set_meta("saiu_de", Vector3(px, 0, -2.5))
				r.global_position = Vector3(px, -0.88, -6.5)
				r.parado_t = 1.0
				mare.caiu(r)
				rs.append(r)
			var na_lama := mare.lama.size()
			mare.t_forcado = 40.1   # virou cheia
			await get_tree().create_timer(Feel.f("devolucao_t") + 0.6).timeout
			var ok := na_lama == 8
			var em_porta := 0
			for r: Resto in rs:
				var p := r.global_position
				var perto_ponto := false
				for d: Array in Cenario.atual.get("devolucao", []):
					if Vector2(p.x - float(d[0]), p.z - float(d[1])).length() < 1.0:
						perto_ponto = true
				for po: Dictionary in Cenario.atual["portas"]:
					if Vector2(p.x, p.z).distance_to(po["pos"]) < 0.8:
						em_porta += 1
				ok = ok and perto_ponto and r.visible
			ok = ok and em_porta == 0
			mare.t_forcado = -1.0
			print("TESTE porto_devolucao_8 %s na_lama=%d devolvidos=%d em_porta=%d" % ["OK" if ok else "FALHOU", na_lama, mare.stats["devolveu"], em_porta])
		"porto_mar_nao_e_correio":
			# r28 (veto da crítica): jogar no mar nunca encurta caminho. Objeto de fogo e de guardar jogados de 6 pontos
			# da borda voltam ao ponto mais perto de onde saíram (≤ 2,5 m); o de fogo volta molhado (o dobro de bombadas);
			# o salvado quebra e volta ao mesmo ponto.
			var origens := [Vector3(-7.5, 0, -4.5), Vector3(-4.2, 0, -4.5), Vector3(0.0, -0.5, -6.0), Vector3(1.6, 0, -3.3)]
			if Cenario.aberta(Cenario.atual, "cais"):
				origens.append_array([Vector3(4.0, 0, -2.6), Vector3(16.0, 0, -2.6)])
			var ok := true
			var pior := 0.0
			var molhou := true
			var estante: Vector3 = sala.estante_frente * 0.0 + Vector3(1.6, 0, 1.4)
			for o: Vector3 in origens:
				for tp: String in ["queimar", "guardar"]:
					var r := _criar_resto({"pos": o + Vector3(0, 0.5, 0), "tam": Vector3(0.3, 0.1, 0.2), "forma": "caixa", "rot": 0.0,
						"valor": 10, "nome": "p_queimar_estopa" if tp == "queimar" else "p_guardar_pote", "classe": "pote"}, Color.WHITE, tp)
					r.set_meta("saiu_de", o)
					r.global_position = Vector3(o.x, -0.9, -8.0)
					mare.caiu(r)
					await get_tree().create_timer(Feel.f("devolucao_t") + 0.3).timeout
					# encurtou o caminho até o destino (a caldeira ou a estante)?
					var dest: Vector3 = sala.boca if tp == "queimar" else estante
					var ganho := Vector2(o.x - dest.x, o.z - dest.z).length() - Vector2(r.global_position.x - dest.x, r.global_position.z - dest.z).length()
					pior = maxf(pior, ganho)
					# o atalho a pé nunca paga a espera: ganho / velocidade de andar < tempo de devolução (3 s) + pegar de novo
					ok = ok and ganho / Feel.f("andar") < Feel.f("devolucao_t")
					if tp == "queimar":
						molhou = molhou and r.has_meta("molhado") and mare.mult_fogo(r) >= 2.0
			ok = ok and molhou
			var art_ok := true
			if artefato != null and is_instance_valid(artefato):
				var o2 := Vector3(-6.0, 0, -4.4)
				artefato.set_meta("saiu_de", o2)
				artefato.global_position = Vector3(-6.0, -0.9, -8.0)
				mare.caiu(artefato)
				await get_tree().process_frame
				var cacos := restos_vivos.filter(func(x: Node) -> bool: return x is Resto and (x as Resto).tipo == "caco")
				var pp: Vector3 = mare.pos_ponto(mare.ponto_de(artefato), 0)
				for cc: Resto in cacos:
					art_ok = art_ok and Vector2(cc.global_position.x - pp.x, cc.global_position.z - pp.z).length() <= 1.0
				Jogo.log_lab("LAB salvado voltou a %.2f m de onde saiu" % Vector2(pp.x - o2.x, pp.z - o2.z).length())
				art_ok = art_ok and artefato_quebrado and not cacos.is_empty()
			print("TESTE porto_mar_nao_e_correio %s objetos=%d maior_atalho=%.2fm molhado_dobro=%s salvado_quebrou_e_voltou=%s" % [
				"OK" if ok and art_ok else "FALHOU", origens.size() * 2, pior, molhou, art_ok])
			print("  (maior atalho a pé %.2f m = %.2f s, contra %.1f s de devolução)" % [pior, pior / Feel.f("andar"), Feel.f("devolucao_t")])
		"porto_grade_varanda":
			# r28 (M): a grade emperrada fecha o vão (colisão); consertada, abre (o robô volta a usar a varanda)
			var gr: Dano = null
			for pr: Node in provas:
				if pr is Dano and str((pr as Dano).d["nome"]) == "p_dano_grade_varanda":
					gr = pr
			if gr == null:
				print("TESTE porto_grade_varanda FALHOU sem grade (rode no M)")
				return
			var fechada := not mare.grade_aberta and (gr.collision_layer & 1) != 0
			mare.t_forcado = 25.0
			var antes: Vector3 = mare.alvo_robo(Vector3(-6, 0, 0))["pe"]
			fechar(gr, "martelo")
			await get_tree().create_timer(0.8).timeout
			var depois: Vector3 = mare.alvo_robo(Vector3(-6, 0, 0))["pe"]
			mare.t_forcado = -1.0
			var ok := fechada and mare.grade_aberta and gr.collision_layer == 0 and absf(depois.z - -4.45) < 0.01 and absf(antes.z - -4.45) > 0.5
			print("TESTE porto_grade_varanda %s fechada_antes=%s aberta_depois=%s alvo_baixa_antes=%s depois=%s" % ["OK" if ok else "FALHOU",
				fechada, mare.grade_aberta, antes, depois])
		"porto_fogo_preco":
			# r28: o breu sempre aceso; na cheia o dobro de bombadas; molhado, o dobro (0 s de espera)
			var r := _criar_resto({"pos": Vector3(0, 0.5, 0), "tam": Vector3(0.3, 0.1, 0.2), "forma": "caixa", "rot": 0.0, "valor": 10,
				"nome": "p_queimar_estopa"}, Color.WHITE, "queimar")
			mare.t_forcado = 5.0
			var m_cheia := mare.mult_fogo(r)
			mare.t_forcado = 25.0
			var m_baixa := mare.mult_fogo(r)
			r.set_meta("molhado", true)
			var m_molhado := mare.mult_fogo(r)
			mare.t_forcado = -1.0
			var ok := m_cheia == 2.0 and m_baixa == 1.0 and m_molhado == 2.0
			print("TESTE porto_fogo_preco %s cheia=%.0fx baixa=%.0fx molhado_na_baixa=%.0fx bombadas_base=%d" % ["OK" if ok else "FALHOU",
				m_cheia, m_baixa, m_molhado, Feel.i("queimar_bombadas")])
		"maleta":
			# r25 (D058): o opcional que não foi na maleta não existe no local. Com --lab-ferr e --lab-maleta:
			# compara o que o local tem com o que a maleta leva e tenta guardar um 2º resto no balde.
			var rs: Array = provas.filter(func(x: Node) -> bool: return x is Resto and (x as Resto).tipo == "resto" and not (x as Resto).segurado)
			if rs.size() < 2:
				print("TESTE maleta FALHOU restos=%d" % rs.size())
				return
			var r1: Resto = rs[0]
			var r2: Resto = rs[1]
			r1.pegar()
			jog.segurado = r1
			jog._trocar_alvo(r2)
			jog._clique()
			var no_balde: int = jog.balde.size()
			var lb := Jogo.leva("balde")
			var lc := Jogo.leva("carrinho")
			var ok_b := (no_balde == 1) == lb and (jog._balde_vm != null) == lb and tem_no("balde") == lb
			var ok_c := tem_no("carrinho") == lc
			print("TESTE maleta %s maleta=%s balde_comprado=%s leva_balde=%s no_balde=%d balde_vm=%s leva_carrinho=%s" % [
				"OK" if ok_b and ok_c else "FALHOU", ",".join(Jogo.maleta), Jogo.nivel("balde") >= 0, lb, no_balde, jog._balde_vm != null, lc])
		"conserto_tocha_acende":
			# r24: a tocha apagada, consertada, mostra o estado aceso com a chama emissiva
			var toc: Dano = null
			for pr: Node in provas:
				if pr is Dano and str((pr as Dano).d["nome"]) == "p_dano_tocha":
					toc = pr
			if toc == null:
				print("TESTE conserto_tocha_acende FALHOU sem tocha")
				return
			var inst_t: Node3D = toc.get_meta("conserto_arte", null)
			var antes_e := inst_t != null and (inst_t.find_child("estado_estragado", true, false) as Node3D).visible
			fechar(toc, "martelo")
			await get_tree().process_frame
			var depois_c := inst_t != null and (inst_t.find_child("estado_consertado", true, false) as Node3D).visible
			var ch := inst_t.find_child("chama_0", true, false) as MeshInstance3D if inst_t else null
			var emite := ch != null and ch.material_override is StandardMaterial3D and (ch.material_override as StandardMaterial3D).emission_enabled
			var luz_t := inst_t.find_child("luz_conserto", true, false) as OmniLight3D if inst_t else null   # r41 (D098)
			print("TESTE conserto_tocha_acende %s apagada_antes=%s acesa_depois=%s chama_emissiva=%s luz=%s" % ["OK" if antes_e and depois_c and emite and luz_t != null else "FALHOU", antes_e, depois_c, emite, luz_t != null])
		"conserto_destrava_guardar":
			# r24: ferramenta no armário quebrado é recusada com aviso; consertado, entra
			if _armario == null:
				print("TESTE conserto_destrava_guardar FALHOU sem armario")
				return
			var fer: Resto = null
			for pr: Node in provas:
				if pr is Resto and (pr as Resto).classe == "ferramenta":
					fer = pr
			var sl: Dictionary = {}
			for s2: Dictionary in _slots:
				if s2["classe"] == "ferramenta" and s2["livre"] and _forma_ok(s2, fer):
					sl = s2
					break
			if fer == null or sl.is_empty():
				print("TESTE conserto_destrava_guardar FALHOU sem ferramenta ou lugar")
				return
			fer.freeze = true
			fer.global_position = sl["pos"]
			_checar_slot(fer)
			var recusou: bool = bool(sl["livre"]) and not fer.engolido
			fechar(_armario, "martelo")
			await get_tree().process_frame
			fer.global_position = sl["pos"]
			_checar_slot(fer)
			var aceitou: bool = not bool(sl["livre"]) and fer.engolido
			print("TESTE conserto_destrava_guardar %s recusou_quebrado=%s aceitou_consertado=%s" % ["OK" if recusou and aceitou else "FALHOU", recusou, aceitou])
		"pulo":
			# r23 (D045): altura e tempo no ar do pulo parado; depois sobe num caixote de 0,45 m e sai do outro lado
			var y0 := jog.global_position.y
			var ymax := y0
			Input.action_press("jump")
			await get_tree().physics_frame
			await get_tree().physics_frame
			Input.action_release("jump")
			var t_ar := 0.0
			var saiu := false
			for k in 120:
				await get_tree().physics_frame
				var dt := get_physics_process_delta_time()
				ymax = maxf(ymax, jog.global_position.y)
				if jog.global_position.y > y0 + 0.01:
					saiu = true
					t_ar += dt
				elif saiu and jog.is_on_floor():
					break
			print("TESTE pulo_altura %s altura=%.3f tempo_no_ar=%.3f" % ["OK" if absf(ymax - y0 - Feel.f("pulo_altura")) < 0.06 else "FALHOU", ymax - y0, t_ar])
			# caixote: 0,45 m de altura, 0,8 m à frente; anda para a frente, pula, fica em cima e desce do outro lado
			var fr := Vector3(-sin(jog.yaw), 0, -cos(jog.yaw))
			var cx := jog.global_position + fr * 1.1
			sala.caixa_colisao(Vector3(0.8, 0.45, 0.8), Vector3(cx.x, 0.225, cx.z), -jog.yaw * 180.0 / PI)
			var ym := 0.0
			Input.action_press("move_forward")
			await get_tree().create_timer(0.15).timeout
			Input.action_press("jump")
			await get_tree().physics_frame
			await get_tree().physics_frame
			Input.action_release("jump")
			var em_cima := false
			for k in 150:
				await get_tree().physics_frame
				ym = maxf(ym, jog.global_position.y)
				if jog.is_on_floor() and jog.global_position.y > 0.4:
					em_cima = true
			Input.action_release("move_forward")
			var passou := (jog.global_position - cx).dot(fr) > 0.6 and jog.global_position.y < 0.1
			print("TESTE pulo_caixote %s subiu=%s passou=%s y_max=%.2f" % ["OK" if em_cima and passou else "FALHOU", em_cima, passou, ym])
		"artefato_jogado":
			# r21d: segurado e jogado contra a parede a 6 m/s: solto, vale a regra de antes (componente normal) e quebra
			if artefato == null or not is_instance_valid(artefato):
				print("TESTE %s FALHOU sem artefato" % nome)
				return
			var tj := deg_to_rad(2.0)   # longe dos danos presos à parede
			jog.global_position = Vector3(2.6 * cos(tj), 0.05, 2.6 * sin(tj))
			jog.yaw = atan2(-cos(tj), -sin(tj))
			artefato.freeze = false
			artefato.global_position = jog.global_position + Vector3(cos(tj), 0.9, sin(tj)) * 0.6
			jog.segurado = artefato
			artefato.pegar()
			await get_tree().create_timer(1.0).timeout
			jog.segurado = null
			artefato.soltar(Vector3(cos(tj), 0.1, sin(tj)) * 6.0)
			await get_tree().create_timer(1.5).timeout
			print("TESTE %s %s quebrou=%s" % [nome, "OK" if artefato_quebrado else "FALHOU", artefato_quebrado])
		"artefato_parado_na_parede":
			# r21d: jogador parado, segurando o artefato, olhando a parede (o ponto da mão fica do outro lado), 3 s: não quebra
			if artefato == null or not is_instance_valid(artefato):
				print("TESTE %s FALHOU sem artefato" % nome)
				return
			var th := deg_to_rad(20.0)
			jog.global_position = Vector3(3.7 * cos(th), 0.05, 3.7 * sin(th))
			jog.yaw = atan2(-cos(th), -sin(th))
			artefato.freeze = false
			artefato.global_position = jog.global_position + Vector3(cos(th), 0.9, sin(th)) * 0.5
			jog.segurado = artefato
			artefato.pegar()
			await get_tree().create_timer(3.0).timeout
			var r_art := Vector2(artefato.global_position.x, artefato.global_position.z).length()
			print("TESTE %s %s quebrou=%s r_artefato=%.2f segurado=%s" % [nome, "OK" if not artefato_quebrado and artefato.segurado else "FALHOU", artefato_quebrado, r_art, artefato.segurado])
		"torre_artefato_parede", "torre_artefato_frente":
			if artefato == null or not is_instance_valid(artefato):
				print("TESTE %s FALHOU sem artefato" % nome)
				return
			artefato.freeze = false
			artefato.t_pegou_zero()
			if nome == "torre_artefato_parede":
				# raspando a parede curva: 3,4 m/s quase tangente (componente normal ~0,6 m/s)
				artefato.global_position = Sala._pol(4.0, 20.0, 0.5)
				var tg := Vector3(-sin(deg_to_rad(20.0)), 0, cos(deg_to_rad(20.0)))
				var nr := Vector3(cos(deg_to_rad(20.0)), 0, sin(deg_to_rad(20.0)))
				artefato.linear_velocity = tg * 3.4 + nr * 0.6
			else:
				# de frente na parede a 4,5 m/s
				artefato.global_position = Sala._pol(3.2, 2.0, 0.6)   # r23: θ 2°, longe dos danos presos à parede (15° e 340°)
				artefato.linear_velocity = Vector3(cos(deg_to_rad(2.0)), 0, sin(deg_to_rad(2.0))) * 4.5
			await get_tree().create_timer(1.5).timeout
			var quebrou := artefato_quebrado
			var esperado := nome == "torre_artefato_frente"
			print("TESTE %s %s quebrou=%s" % [nome, "OK" if quebrou == esperado else "FALHOU", quebrou])


# ---------- fechar provas e moedas ----------

func fechar(p: Node, modo: String, extra := 0) -> void:
	var _t0 := Time.get_ticks_usec()
	_fechar(p, modo, extra)
	if Jogo.lab.has("quadros"):
		print("  QDBG fechar() levou %.2f ms" % ((Time.get_ticks_usec() - _t0) / 1000.0))


func _fechar(p: Node, modo: String, extra := 0) -> void:
	if not provas.has(p):
		return
	provas.erase(p)
	p.fechada = true
	pedido_atual -= int(p.valor)
	if modo == "tapete":
		extra_tapete += extra
	else:
		extra_perfeito += extra
	var dur := t_local - float(p.t_inicio) if float(p.t_inicio) >= 0.0 else 0.0
	fechadas.append({"tipo": p.tipo, "nome": p.d["nome"], "valor": p.valor, "dur": dur, "t": t_local, "modo": modo, "extra": extra,
		"pregos": int(p.d.get("pregos", 0)) if p is Dano else 0, "vivo": p is Dano and (p.has_meta("conserto_arte") or p == _armario or str(p.d["nome"]) in PORTO_VIVOS)})
	provas_alteradas.emit()
	if bool((p.d as Dictionary).get("selo", false)):
		sala.abrir_atalho()   # r20: a estante da galeria gira à vista e abre a escadinha
		Jogo.log_lab("LAB atalho abriu t=%.2f" % t_local)
	var area := (" area=%.2fm2 marcos=%s" % [(p as Mancha).area_m2(), (p as Mancha).marcos]) if p is Mancha else ""
	Jogo.log_lab("LAB prova_fechada tipo=%s nome=%s valor=%d extra=%d dur=%.2f t=%.2f modo=%s restantes=%d%s quadro=%d" % [p.tipo, p.d["nome"], p.valor, extra, dur, t_local, modo, provas.size(), area, Engine.get_frames_drawn()])
	if _primeira < 0.0:
		_primeira = t_local
		Jogo.log_lab("LAB primeira_moeda t=%.2f" % t_local)
	var pos: Vector3 = p.pos_mundo()
	Jogo.medir_quadros("fechou_%s" % p.tipo)
	if p is Mancha:
		Som.tocar("ding")
		(p as Mancha).sumir()
		if p.has_meta("grude_obj") and is_instance_valid(p.get_meta("grude_obj")):
			grude_esfregados += 1
			(p.get_meta("grude_obj") as Resto).soltar_grude()   # r30: a poça fechou; o objeto solta
		_particulas(pos, Color(1, 1, 0.7), 14, 2.0)
		Som.chiado(0.0)
	elif p is Dano:
		(p as Dano).sumir()
		if p.has_meta("conserto_arte") or p == _armario:
			_consertou(p as Dano)
		if mare != null and str(p.d["nome"]) == "p_dano_grade_varanda":
			mare.abrir_grade(p as Node3D)   # r28: a grade consertada abre a varanda de carga
		if extra > 0:
			hud.avisar(Txt.t("perfeito"))
			Som.tocar("ding", 1.25)
	hud.ganho(pos, int(p.valor), pedido_atual, bolsa())
	if extra > 0:
		hud.texto(hud.tela(pos) + Vector2(0, -22), "+%d" % extra, UI.OURO)
	if p is Dano and (p as Dano).tipo == "goteira":
		_goteira = null


func _engolir(r: Resto) -> void:
	r.engolido = true
	r.freeze = true
	r.collision_layer = 0
	r.collision_mask = 0
	if jog.segurado == r:
		jog.segurado = null
	var tw := create_tween()
	tw.tween_property(r, "global_position", sala.boca + Vector3(0, 0, -0.4), Feel.f("ralo_succao"))
	tw.parallel().tween_property(r, "scale", Vector3.ONE * 0.1, Feel.f("ralo_succao"))
	tw.tween_callback(_arroto.bind(r))
	restos_vivos.erase(r)
	_fez["fornalha"] = true
	fechar(r, "ralo")


func _arroto(r: Resto) -> void:
	Som.tocar("arroto", _rng.randf_range(0.9, 1.15))
	_particulas(sala.boca + Vector3(0, 0.2, 0.1), Color(1.0, 0.6, 0.2), 10, 2.5)
	r.visible = false


## r45d: largado (não arremessado) a até ~1 m da área de entrega da carroça (raio 1,3 m), o artefato é puxado para
## dentro: quem joga solta encostado na carroça e conta como entregue (antes caía ao lado e podia quebrar).
const PUXAR_CARROCA := 2.3


func puxar_para_carroca(r: Resto) -> void:
	if artefato_entregue or r.engolido or not restos_vivos.has(r):
		return
	var p := r.global_position
	var dh := Vector2(p.x - sala.carroca.x, p.z - sala.carroca.z).length()
	if dh < PUXAR_CARROCA and p.y < 1.8 and p.y > sala.carroca.y - 0.3:
		if dh >= 1.3:
			Jogo.log_lab("LAB artefato puxado para a carroca d=%.2f t=%.2f" % [dh, t_local])
		_entregar(r)


func _entregar(r: Resto) -> void:
	r.engolido = true
	r.freeze = true
	r.collision_layer = 0
	artefato_entregue = true
	_fez["levar"] = true
	extra_artefato += r.valor
	restos_vivos.erase(r)
	var tw := create_tween()
	tw.tween_property(r, "global_position", sala.carroca + Vector3(0, 0.95, 0), 0.25)
	Jogo.log_lab("LAB artefato_entregue valor=%d t=%.2f" % [r.valor, t_local])
	var did := str(r.d.get("dono_id", ""))
	if did != "":
		Jogo.registrar_foto(did)
	Som.tocar("ding", 0.8)
	hud.ganho(r.global_position, r.valor, pedido_atual, bolsa(), UI.OURO, "+")


# ---------- r3: guardar ----------

## Encaixe magnético só no contorno certo (classe igual, livre, a até Feel.guardar_ima).
func _checar_slot(r: Resto) -> void:
	for s: Dictionary in _slots:
		if s["classe"] == "ferramenta" and r.classe == "ferramenta" and r.global_position.distance_to(s["pos"]) <= Feel.f("guardar_ima") * 2.0:
			if not _armario_ok and _armario != null:
				if jog.segurado == r:
					_armario_trava(r)   # o aviso só com a ferramenta na mão (uma largada perto do armário não fica avisando)
				return
		if s["classe"] == "prata" and r.classe == "prata" and not _aparador_ok and _aparador != null 				and r.global_position.distance_to(s["pos"]) <= Feel.f("guardar_ima") * 2.0:
			if jog.segurado == r and t_local - _aviso_armario > 1.2:
				_aviso_armario = t_local
				hud.avisar(Txt.t("conserte_antes"), Color(1, 0.6, 0.3), 1.2)
				Jogo.log_lab("LAB guardar bloqueado: conserte o aparador antes t=%.2f" % t_local)
			return
		if not s["livre"] or s["classe"] != r.classe or not _forma_ok(s, r):
			continue
		if r.global_position.distance_to(s["pos"]) <= Feel.f("guardar_ima"):
			s["livre"] = false
			if jog.segurado == r:
				jog.segurado = null
			r.engolido = true
			r.freeze = true
			r.collision_layer = 0
			restos_vivos.erase(r)
			r.endireitar()   # r34: o livro que estava deitado entra em pé
			var tw := create_tween()
			tw.tween_property(r, "global_position", s["pos"], 0.08)
			tw.parallel().tween_property(r, "rotation", s["rot"], 0.08)
			(s["no"] as Node3D).visible = false
			Som.tocar("clique", 0.7, 2.0)
			Som.tocar("martelo", 1.8, -8.0)
			hud.texto_mundo(s["pos"], Txt.t("clac"), Color(0.8, 1.0, 0.8))
			_fez["guardar"] = true
			fechar(r, "guardar")
			return


## r9: no painel da Noct, a ferramenta só encaixa no desenho da mesma forma.
func _forma_ok(s: Dictionary, r: Resto) -> bool:
	return s["classe"] != "ferramenta" or not Sala.arte_guardar() or str(s.get("forma", "")) == str(r.d.get("forma_lugar", ""))


## r4: o lugar livre da classe do objeto na mão (o HUD aponta para ele); INF sem objeto de guardar.
func slot_destino() -> Vector3:
	var seg: Resto = jog.segurado
	if seg == null or seg.tipo != "guardar":
		return Vector3.INF
	var melhor := Vector3.INF
	var md := 1e9
	for s2: Dictionary in _slots:
		if s2["livre"] and s2["classe"] == seg.classe and _forma_ok(s2, seg):
			var dd: float = (s2["pos"] as Vector3).distance_to(seg.global_position)
			if dd < md:
				md = dd
				melhor = s2["pos"]
	return melhor


func classe_segurada() -> String:
	return jog.segurado.classe if jog.segurado != null and jog.segurado.tipo == "guardar" else ""


## Contornos: brilham quando você segura um objeto da classe (até Feel.contorno_dist).
func _brilho_slots() -> void:
	var seg: Resto = jog.segurado
	var pul := 0.5 + 0.5 * sin(t_local * TAU * 2.0)
	for s: Dictionary in _slots:
		if not s["livre"]:
			continue
		var m: StandardMaterial3D = s["mat"]
		var cor: Color = Gerador.COR_GUARDAR[s["classe"]]
		var ativo: bool = seg != null and seg.tipo == "guardar" and seg.classe == s["classe"] and _forma_ok(s, seg) \
			and jog.global_position.distance_to(s["pos"]) <= Feel.f("contorno_dist")
		if Sala.arte_guardar():
			# r9: sem contorno parado; ao segurar, um brilho suave por cima da sombra pintada
			m.albedo_color = cor.lightened(0.5) * Color(1, 1, 1, 0.18 + 0.22 * pul) if ativo else Color(1, 1, 1, 0.0)
		else:
			m.albedo_color = cor.lightened(0.35 + 0.3 * pul) * Color(1, 1, 1, 0.6 + 0.4 * pul) if ativo else cor * Color(1, 1, 1, 0.16)


# ---------- r3: queimar (fole) ----------

func _entrar_fogo(r: Resto) -> void:
	if queimando != null:
		# já há uma prova no fogo: esta quica de volta
		r.linear_velocity = Vector3(0, 1.5, 2.0)
		return
	if jog.segurado == r:
		jog.segurado = null
	queimando = r
	r.no_fogo = true
	r.freeze = true
	r.global_position = _boca_fogo + Vector3(0, -0.05, 0.05)
	_ult_bomba = t_local
	if r.t_inicio < 0.0:
		r.t_inicio = t_local
	_fez["queimar"] = true
	Som.tocar("arroto", 1.3, -6.0)
	Jogo.log_lab("LAB fogo entrou %s queima=%.2f t=%.2f" % [r.d["nome"], r.queima, t_local])


## Há prova no fogo e você está perto da fornalha (o clique bombeia o fole).
func fole_ao_alcance() -> bool:
	if queimando == null or not is_instance_valid(queimando):
		return false
	return Vector2(jog.global_position.x - _boca_fogo.x, jog.global_position.z - _boca_fogo.z).length() <= Feel.f("fole_dist")


func bombear() -> void:
	if queimando == null:
		return
	var r := queimando
	_ult_bomba = t_local
	var bomb := Feel.f("queimar_bombadas") * float(nv("fole_nv", "fole"))   # r25: fole melhorado (loja)
	if mare != null:
		bomb *= mare.mult_fogo(r)   # r28: na cheia o breu está abafado (o dobro); molhado, o dobro
	r.queima = minf(1.0, r.queima + 1.0 / maxf(bomb - (Feel.f("bonus_fole") if bonus == "fole_rapido" else 0.0), 1.0))
	Som.tocar("puf", 1.7 + 0.3 * r.queima, -4.0)
	_particulas(_boca_fogo + Vector3(0, 0.15, 0.05), Color(1.0, 0.55, 0.15), 6, 2.0)
	Jogo.log_lab("LAB fole queima=%.2f t=%.2f" % [r.queima, t_local])
	if r.queima >= 1.0:
		queimando = null
		r.no_fogo = false
		r.engolido = true
		r.collision_layer = 0
		restos_vivos.erase(r)
		_fez["fole"] = true
		Som.tocar("arroto", 0.8)
		_particulas(_boca_fogo + Vector3(0, 0.3, 0.1), Color(1.0, 0.4, 0.1), 16, 3.5)
		r.visible = false
		fechar(r, "queimar")


func _fogo(delta: float) -> void:
	if queimando == null or not is_instance_valid(queimando):
		return
	var r := queimando
	var nome := Txt.t(str(r.d["nome"]))
	var dist := Vector2(jog.global_position.x - _boca_fogo.x, jog.global_position.z - _boca_fogo.z).length()
	if dist > Feel.f("fole_dist"):
		# você se afastou: a prova cai do fogo no chão; a barra fica parada (sem virar fuligem)
		queimando = null
		r.no_fogo = false
		r.freeze = false
		r.global_position = _boca_fogo + Vector3(0, 0.0, 0.75)
		r.linear_velocity = Vector3(0, 1.0, 1.2)
		(erros["caiu_fogo"] as Array).append(nome)
		Som.tocar("puf")
		hud.texto_mundo(r.global_position, Txt.t("caiu_fogo"), Color(1, 0.5, 0.3))
		Jogo.log_lab("LAB fogo caiu %s queima=%.2f t=%.2f" % [r.d["nome"], r.queima, t_local])
		return
	if t_local - _ult_bomba > Feel.f("fole_pausa") and r.queima > 0.0:
		var antes := r.queima
		r.queima = maxf(0.0, r.queima - Feel.f("queimar_queda") * delta)
		if not (erros["fole"] as Array).has(nome) and antes >= 0.05:
			(erros["fole"] as Array).append(nome)
			hud.texto_mundo(_boca_fogo + Vector3(0, 0.4, 0), "-", Color(1, 0.4, 0.3))
			Jogo.log_lab("LAB fole parou queima=%.2f t=%.2f" % [r.queima, t_local])
	r.scale = Vector3.ONE * lerpf(1.0, 0.45, r.queima)


# ---------- r3: levar ao carro (artefato que quebra) ----------

func quebrar_artefato(r: Resto, v: float) -> void:
	if r.engolido or artefato_quebrado:
		return
	artefato_quebrado = true
	if jog.segurado == r:
		jog.segurado = null
	r.engolido = true
	r.visible = false
	r.collision_layer = 0
	r.freeze = true
	restos_vivos.erase(r)
	var nome := Txt.t(str(r.d["nome"]))
	(erros["quebrou"] as Array).append([nome, v])
	Som.tocar("erro")
	Som.tocar("puf", 0.7)
	_particulas(r.global_position, Gerador.COR_ARTEFATO, 16, 2.5)
	hud.texto_mundo(r.global_position, Txt.t("quebrou"), Color(1, 0.3, 0.2))
	Jogo.log_lab("LAB artefato quebrou v=%.2f t=%.2f" % [v, t_local])
	var n := Feel.i("cacos_n")
	var cada := int(round(r.valor * 0.5 / n))
	for k in n:
		var cd := {"pos": r.global_position + Vector3(randf_range(-0.2, 0.2), 0.1, randf_range(-0.2, 0.2)), "tam": Vector3(0.14, 0.05, 0.12),
			"forma": "caixa", "rot": randf_range(0, TAU), "valor": cada, "nome": "caco"}
		var caco := _criar_resto(cd, Gerador.COR_ARTEFATO.darkened(0.2), "caco")
		caco.linear_velocity = Vector3(randf_range(-1.5, 1.5), 1.5, randf_range(-1.5, 1.5))


## Roubo: o tesouro ainda está no barril? (as pegadas contam em dobro no laudo)
func tesouro_no_barril() -> bool:
	if c["sinistro"] != "roubo" or artefato_entregue or artefato_quebrado or artefato == null:
		return false
	var b: Vector3 = Sala.barril_pos(Cenario.atual)
	return Vector2(artefato.global_position.x - b.x, artefato.global_position.z - b.z).length() < 0.8


func erro_prego(_dn: Dano) -> void:
	erros["prego"] = int(erros["prego"]) + 1
	Jogo.log_lab("LAB prego torto t=%.2f" % t_local)


func puf(r: Resto) -> void:
	var de_puf := r.global_position
	_particulas(r.global_position, Color(0.8, 0.8, 0.8), 12, 1.5)
	Som.tocar("puf")
	entalados += 1
	var alvo := Vector3(_rng.randf_range(-1.2, 1.2), 0.35, _rng.randf_range(0.2, 1.6))
	if not sala.pocos.is_empty():
		var pe: Array = Cenario.atual.get("pe_escada", [])
		alvo = Vector3(float(pe[0]) + _rng.randf_range(-0.3, 0.3), 0.4, float(pe[2]) + _rng.randf_range(-0.3, 0.3)) if pe.size() == 3 else sala.spawn + Vector3(0, 0.35, -1.0)   # r20: desce até o pé da escada
	elif not sala.canais.is_empty():
		alvo = sala.spawn + Vector3(_rng.randf_range(-0.5, 0.5), 0.35, _rng.randf_range(-1.2, -0.2))   # r18: na margem da porta
	r.global_position = alvo
	r.linear_velocity = Vector3.ZERO
	r.angular_velocity = Vector3.ZERO
	_particulas(alvo, Color(0.8, 0.8, 0.8), 12, 1.5)
	hud.texto_mundo(alvo, Txt.t("puf"), Color(0.9, 0.9, 0.9))
	Jogo.log_lab("LAB puf t=%.2f %s de=%s para=%s" % [t_local, r.d.get("nome", ""), de_puf, alvo])


# ---------- provas que crescem ----------

func _pingar() -> void:
	var base: Vector3 = _goteira.global_position
	var d := {"tipo": "mancha", "nome": "p_poca", "pos": Vector3(base.x + _rng.randf_range(-0.3, 0.3), 0.0, base.z + _rng.randf_range(-0.3, 0.3)),
		"normal": Vector3.UP, "sup": "chao", "tam": Vector3(0.7, 0.7, 0), "rot": _rng.randf_range(0, TAU),
		"valor": int(round(Feel.i("poca_gota_valor") * float(c["mult_mancha"]) * float(c["mult_valor"]))), "id": 100 + fechadas.size() + provas.size()}
	Som.tocar("gota")
	_crescer(d, null)


func _espalhar(b: Mancha) -> void:
	var d := {"tipo": "mancha", "nome": "p_mancha_dragao", "pos": b.global_position - Vector3(0, 0.006, 0), "normal": Vector3.UP, "sup": "chao",
		"tam": Vector3(1.1, 1.1, 0), "rot": _rng.randf_range(0, TAU),
		"valor": int(round(_rng.randi_range(Feel.i("mancha_min"), Feel.i("mancha_max")) * float(c["mult_mancha"]) * float(c["mult_valor"]))), "id": 120 + provas.size()}
	_crescer(d, b)


## Prova nova: o segurado aumenta o pedido; a bolsa encolhe.
func _crescer(d: Dictionary, substitui: Mancha) -> void:
	var delta_v: int = int(d["valor"])
	if substitui != null:
		provas.erase(substitui)
		substitui.fechada = true
		delta_v -= substitui.valor
		pedido_atual -= substitui.valor
		substitui.queue_free()
	var m := Mancha.new()
	m.setup(d, self, Gerador.COR_MANCHA["dragao"] if substitui != null else Gerador.COR_MANCHA["slime"], int(c["seed"]) + provas.size() * 7 + fechadas.size(),
		_base_gosma(d) if substitui == null else null)
	add_child(m)
	provas.append(m)
	if _final:
		m.brilhar(true)
	pedido_atual += int(d["valor"])
	provas_alteradas.emit()
	hud.perda(m.global_position, maxi(delta_v, 0), pedido_atual, bolsa())
	Jogo.log_lab("LAB prova_cresceu nome=%s valor=%d t=%.2f" % [d["nome"], d["valor"], t_local])


# ---------- nós e cláusulas ----------

func botas(pe: Vector3) -> void:
	for p: Node in provas:
		if p is Mancha and p.sup() == "chao":
			var m := p as Mancha
			if Vector2(m.global_position.x - pe.x, m.global_position.z - pe.z).length() < maxf(m.w, m.h) * 0.6:
				m.esfregar_mundo(Vector3(pe.x, m.global_position.y, pe.z), Feel.f("botas_raio"), Feel.f("esfregar_forca") * 0.5)


func _tapete(t: Resto) -> void:
	for p: Node in provas:
		if p is Mancha and p.sup() == "chao" and not p.fechada:
			var m := p as Mancha
			if Vector2(m.global_position.x - t.global_position.x, m.global_position.z - t.global_position.z).length() < 0.5:
				t.usado = true
				t.freeze = true
				t.global_position = Vector3(m.global_position.x, 0.03, m.global_position.z)
				t.rotation = Vector3.ZERO
				fechar(m, "tapete", -int(round(m.valor * (1.0 - Feel.f("tapete_frac")))))
				return


func cha_disponivel() -> bool:
	return tem_no("relogio_bolso") and not cha_usado


func hora_do_cha() -> void:
	if not cha_disponivel():
		return
	cha_usado = true
	cha_rest = Feel.f("cha_t")
	Som.tocar("sino", 1.5)
	hud.avisar(Txt.t("cha"), Color(0.6, 0.85, 1.0), 2.0)
	Jogo.log_lab("LAB hora_do_cha t=%.2f" % t_local)


func _goblin(r: Resto) -> void:
	Jogo.log_lab("LAB goblin leva %s t=%.2f" % [r.d["nome"], t_local])
	_goblin_ocupado = true
	r.freeze = true
	r.engolido = true
	restos_vivos.erase(r)
	var g := MeshInstance3D.new()
	var cm := CapsuleMesh.new()
	cm.radius = 0.18
	cm.height = 0.8
	g.mesh = cm
	var gm := StandardMaterial3D.new()
	gm.albedo_color = Color(0.3, 0.7, 0.25)
	g.material_override = gm
	var fig_j := _figura("juninho") if tem_no("juninho") else null
	if fig_j != null:
		# r14 (lote 4): o modelo do Juninho no lugar da cápsula (frente +Z: gira para olhar a fornalha)
		g.mesh = null
		g.add_child(fig_j)
		fig_j.position = Vector3(0, -0.4, 0)
		Som.tocar("sino", 1.8, -12.0)
	elif tem_no("juninho"):
		# r12 (Juninho Ajudante): greybox do estagiário (camisa branca, gravata vermelha, cabeça), cantarolando
		cm.radius = 0.16
		cm.height = 1.1
		gm.albedo_color = Color(0.95, 0.93, 0.86)
		var cab := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radius = 0.13
		sm.height = 0.26
		cab.mesh = sm
		var pm := StandardMaterial3D.new()
		pm.albedo_color = Color(0.96, 0.75, 0.57)
		cab.material_override = pm
		cab.position = Vector3(0, 0.66, 0)
		g.add_child(cab)
		var gr := MeshInstance3D.new()
		var gb := BoxMesh.new()
		gb.size = Vector3(0.05, 0.3, 0.02)
		gr.mesh = gb
		var grm := StandardMaterial3D.new()
		grm.albedo_color = Color(0.77, 0.23, 0.24)
		gr.material_override = grm
		gr.position = Vector3(0, 0.25, -0.17)
		g.add_child(gr)
		Som.tocar("sino", 1.8, -12.0)
	add_child(g)
	g.global_position = sala.porta + Vector3(0, 0.4, 0.4)
	var ini := r.global_position + Vector3(0, 0.4, 0)
	var destino := sala.boca + Vector3(0, -0.22, 0.7)
	var tw := create_tween()
	tw.tween_property(g, "global_position", ini, 0.4)
	tw.tween_callback(Som.tocar.bind("pegar", 0.7))
	tw.tween_method(_goblin_passo.bind(g, r, ini, destino), 0.0, 1.0, Feel.f("goblin_viagem"))
	tw.tween_callback(_goblin_fim.bind(g, r))


func _goblin_passo(t: float, g: Node3D, r: Resto, ini: Vector3, destino: Vector3) -> void:
	if g.get_child_count() > 0 and g.get_child(0) is Node3D and not (g.get_child(0) is MeshInstance3D):
		var alvo := Vector3(destino.x, g.global_position.y, destino.z)
		if alvo.distance_to(g.global_position) > 0.05:
			g.look_at(alvo, Vector3.UP)
			g.rotate_object_local(Vector3.UP, PI)   # o modelo olha +Z
		g.get_child(0).position.y = -0.4 + absf(sin(t * TAU * 4.0)) * 0.04   # passinhos
	var pos := ini.lerp(destino, t)
	g.global_position = pos
	r.global_position = pos + Vector3(0, 0.45, 0)


func _goblin_fim(g: Node3D, r: Resto) -> void:
	r.engolido = false
	_engolir(r)
	g.queue_free()
	_goblin_ocupado = false


func _corvo(delta: float) -> void:
	_corvo_t -= delta
	if _corvo_t > 0.0:
		for cv: Array in _corvos:
			var p: Node = cv[1]
			if is_instance_valid(p) and not p.fechada:
				(cv[0] as Node3D).global_position = p.pos_mundo() + Vector3(0, 0.45 + 0.05 * sin(t_local * 6.0), 0)
		return
	_corvo_t = 1.0
	for cv: Array in _corvos:
		(cv[0] as Node).queue_free()
	_corvos.clear()
	var ord := provas.duplicate()
	ord.sort_custom(func(a: Node, b: Node) -> bool: return int(a.valor) > int(b.valor))
	if not _corvo_logou and not ord.is_empty():
		_corvo_logou = true
		Jogo.log_lab("LAB corvo pousou sobre %d provas t=%.2f" % [mini(Feel.i("corvo_n"), ord.size()), t_local])
	for k in mini(Feel.i("corvo_n"), ord.size()):
		var fig_c := _figura("corvo")
		if fig_c != null:
			# r14 (lote 4): corvo pousado; frente +X
			var cv := Node3D.new()
			cv.add_child(fig_c)
			fig_c.rotation_degrees.y = 90 + _rng.randf_range(-40.0, 40.0)
			fig_c.position.y = -0.4
			add_child(cv)
			_corvos.append([cv, ord[k]])
			continue
		var corvo := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.22, 0.16, 0.3)
		corvo.mesh = bm
		var cm := StandardMaterial3D.new()
		cm.albedo_color = Color(0.05, 0.05, 0.08)
		cm.emission_enabled = true
		cm.emission = Color(0.3, 0.3, 0.6)
		corvo.material_override = cm
		var bico := MeshInstance3D.new()
		var bb := BoxMesh.new()
		bb.size = Vector3(0.05, 0.05, 0.12)
		bico.mesh = bb
		var bmat := StandardMaterial3D.new()
		bmat.albedo_color = Color(1.0, 0.8, 0.1)
		bico.material_override = bmat
		bico.position = Vector3(0, 0, -0.2)
		corvo.add_child(bico)
		add_child(corvo)
		_corvos.append([corvo, ord[k]])


# ---------- efeitos ----------

func espuma(p: Vector3) -> void:
	if _rng.randf() < 0.35:
		_particulas(p, Color(0.9, 0.95, 1.0), 2, 0.8)


func faisca(p: Vector3) -> void:
	_particulas(p + Vector3(0, 0.1, 0), Color(1.0, 0.75, 0.3), 16, 3.5)


## Partículas em pool (criadas e aquecidas no carregamento). Criar nó, malha e material
## na hora do fechamento custava um quadro longo ("travadinha" no fim da gosma).
const PART_MAX := 16
var _pool_part: Array[CPUParticles3D] = []
var _pool_i := 0
var mat_flash := Mancha.material_flash()
var _pool_p := 0


func _criar_pool_particulas() -> void:
	var qm := BoxMesh.new()
	qm.size = Vector3.ONE * 0.035
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.vertex_color_use_as_albedo = true
	for k in 14:
		var ps := CPUParticles3D.new()
		ps.one_shot = true
		ps.emitting = false
		ps.amount = 3 if k < 4 else PART_MAX   # 4 pequenas (espuma) e 10 grandes
		ps.lifetime = 0.45
		ps.explosiveness = 1.0
		ps.direction = Vector3.UP
		ps.spread = 70.0
		ps.gravity = Vector3(0, -6, 0)
		ps.mesh = qm
		ps.material_override = m
		add_child(ps)
		_pool_part.append(ps)


func _particulas(p: Vector3, cor: Color, n: int, vel: float) -> void:
	if Jogo.lab.has("dbg-sem-part"):
		return
	var ps: CPUParticles3D
	if n <= 4:
		ps = _pool_part[_pool_p]
		_pool_p = (_pool_p + 1) % 4
	else:
		ps = _pool_part[4 + _pool_i]
		_pool_i = (_pool_i + 1) % (_pool_part.size() - 4)
	ps.color = cor
	ps.initial_velocity_min = vel * 0.5
	ps.initial_velocity_max = vel
	ps.global_position = p
	ps.restart()


## Aquecimento: no 1º quadro, desenha cada material de efeito na frente da câmera
## (partículas, clarão da mancha, espuma), para compilar shader e subir buffers antes do jogo.
func _aquecer() -> void:
	var frente := jog.cam.global_position - jog.cam.global_basis.z * 1.2
	for ps: CPUParticles3D in _pool_part:
		_particulas(frente, Color(1, 1, 1, 0.01), 2, 0.01)
	# r12a: pré-aquece no carregamento o que o fechamento usa (no Web compila/rasteriza na 1ª vez):
	# os números que voam (as duas fontes, todos os dígitos) e as moedas
	hud.texto(Vector2(-200, -200), "+-0123456789", Color(1, 1, 1, 0.01))
	hud.texto(Vector2(-200, -200), "+-0123456789", Color(1, 1, 1, 0.01), 14)
	var mo := UI.img("moeda16")
	mo.position = Vector2(-100, -100)
	hud.add_child(mo)
	get_tree().create_timer(0.5).timeout.connect(mo.queue_free)
	var flash := Mancha.flash_novo(Vector2(0.05, 0.05), mat_flash)
	add_child(flash)
	flash.global_position = frente
	flash.look_at(jog.cam.global_position)
	# uma câmera de aquecimento gira pela sala: todo material (parede, rodapé, pilar, gosma,
	# provas, fornalha) é desenhado uma vez antes do jogo, e o shader compila aqui e não no meio da partida
	if Jogo.lab.has("dbg-antigo"):
		return
	var cam := Camera3D.new()
	cam.fov = 100.0
	add_child(cam)
	cam.global_position = jog.cam.global_position
	cam.current = true
	for ang: float in [0.0, 90.0, 180.0, 270.0]:
		for incl: float in [-55.0, 10.0]:
			cam.rotation_degrees = Vector3(incl, ang, 0.0)
			await get_tree().process_frame
	jog.cam.current = true
	cam.queue_free()
	flash.queue_free()
	Jogo.log_lab("LAB aquecimento ok t=%.2f" % t_local)


func _acao_jogador(nome: String, info: Dictionary) -> void:
	if nome == "esfregar_inicio":
		Som.tocar("pegar", 1.4, -6.0)
		_fez["esfregar"] = true
	elif nome == "martelada":
		_fez["martelo"] = true


func _mostra(acao: String) -> bool:
	return Jogo.modo_ajuda or not _fez[acao]


## Dicas curtas do 1º contrato da run; cada uma some quando a ação é feita.
func _onboarding() -> void:
	hud.dica_texto = ""
	hud.dica_fornalha = false
	# r5: a pista na mão sempre mostra como guardar (com ou sem modo ajuda)
	if jog.segurado != null and jog.segurado.tipo == "pista":
		hud.dica_texto = Txt.t("dica_bolso")
		hud.dica_pos = jog.segurado.global_position
		return
	if not dicas:
		return
	var a: Node = jog.alvo if is_instance_valid(jog.alvo) else null
	var seg: Resto = jog.segurado
	if queimando != null and _mostra("fole"):
		hud.dica_texto = Txt.t("dica_fole")
		hud.dica_pos = sala.boca
	elif seg != null and seg.tipo == "guardar" and _mostra("guardar"):
		hud.dica_texto = Txt.t("dica_guardar")
		hud.dica_pos = seg.global_position
	elif seg != null and seg.tipo == "queimar" and _mostra("queimar"):
		hud.dica_texto = Txt.t("dica_queimar")
		hud.dica_pos = sala.boca
		hud.dica_fornalha = true
	elif ((seg != null and seg.tipo == "artefato") or (a is Resto and (a as Resto).tipo == "artefato")) and _mostra("levar"):
		hud.dica_texto = Txt.t("dica_levar")
		hud.dica_pos = (seg if seg != null else a as Resto).global_position
	elif jog.segurado != null and jog.segurado.tipo == "resto" and _mostra("fornalha"):
		hud.dica_texto = Txt.t("dica_fornalha")
		hud.dica_pos = sala.boca
		hud.dica_fornalha = true
	elif a is Mancha and _mostra("esfregar") and jog.estado == "livre":
		hud.dica_texto = Txt.t("dica_esfregar")
		hud.dica_pos = (a as Mancha).global_position
	elif a is Resto and (a as Resto).tipo == "resto" and _mostra("fornalha"):
		hud.dica_texto = Txt.t("dica_fornalha")
		hud.dica_pos = (a as Resto).global_position
	elif a is Dano and _mostra("martelo"):
		hud.dica_texto = Txt.t("dica_anel")
		hud.dica_pos = (a as Dano).global_position


# ---------- fim ----------

func encerrar(motivo: String) -> void:
	if acabou or Passeio.ativo():   # r34b: no passeio não há fim de contrato nem laudo
		return
	acabou = true
	Som.chiado(0.0)
	if motivo == "sino":
		Som.tocar("sino")
	else:
		Som.tocar("sino", 0.7)
	for p: Node in provas:
		p.brilhar(true)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	Jogo.log_lab("LAB encerrar motivo=%s t=%.2f tempo_restante=%.1f restantes=%d bolsa=%d arremessos=%d entalados=%d" % [
		motivo, t_local, tempo, provas.size(), bolsa(), arremessos, entalados])
	var l := Laudo.new()
	l.local = self
	l.sobrou = tempo if motivo == "sino" else 0.0
	add_child(l)
	get_tree().paused = true


## Ponto nomeado para o LabProbe: "mancha", "resto", "dano", "fornalha", "carroca", "artefato";
## "perto:<nome>" devolve um lugar de pé para alcançar o alvo.
## Obstáculos para o robô: os do cenário e os móveis-prova no chão (mesa, gaveta, cofre).
func _obst_lab() -> Array:
	var out: Array = []
	for sid: String in Cenario.atual["ordem"]:
		out.append_array(Cenario.atual["salas"][sid]["obst"])
	for d: Dictionary in c["provas"]:
		if str(d["tipo"]) == "dano" and str(d.get("sup", "")) == "chao":
			var t: Vector3 = d["tam"]
			out.append([Vector2(d["pos"].x, d["pos"].z), maxf(t.x, t.z) * 0.55])
	return out


func _chao_livre_lab(p: Vector2, y := 0.0) -> bool:
	if not sala.pocos.is_empty() and y > 6.0:
		# r21b: no terraço (sebes, divisórias, canteiros) vale o teste físico: cápsula livre e chão embaixo
		var fy := _y_andar(y)
		var q := PhysicsShapeQueryParameters3D.new()
		var sh := SphereShape3D.new()
		sh.radius = 0.32
		q.shape = sh
		q.transform = Transform3D(Basis.IDENTITY, Vector3(p.x, fy + 0.6, p.y))
		q.collision_mask = 1 | 16 | 32
		if not get_world_3d().direct_space_state.intersect_shape(q, 1).is_empty():
			return false
		var rq := PhysicsRayQueryParameters3D.create(Vector3(p.x + 0.03, fy + 0.3, p.y + 0.03), Vector3(p.x + 0.03, fy - 0.3, p.y + 0.03), 1)
		return not get_world_3d().direct_space_state.intersect_ray(rq).is_empty()
	if not sala.pocos.is_empty() and y > 3.0 and y < 6.0:
		# r21: o laboratório da Torre é o anel norte entre o parapeito do poço e a borda das espirais
		var rl := p.length()
		if rl < 1.85 or rl > 2.95 or p.y > -0.7:
			return false
	var atn: Dictionary = Cenario.atual.get("atanor", {})
	if not atn.is_empty() and p.distance_to(Vector2(float(atn["pos"][0]), float(atn["pos"][2]))) < 1.0:
		return false   # r21: o atanor (no laboratório) não está na lista de obstáculos do térreo
	var sid := Cenario.sala_de(Cenario.atual, p)
	var sl: Dictionary = Cenario.atual["salas"].get(sid, {})
	if sl.is_empty() or not (sl["rect"] as Rect2).grow(-0.35).has_point(p):
		return false
	for o: Array in _obst_lab():
		if p.distance_to(o[0]) < float(o[1]) + 0.2:
			return false
	for q: Rect2 in sl.get("sem_provas", []):   # r18: o canal, o pé da escada e o mezanino
		if q.grow(0.25).has_point(p):
			return false
	return true


## r8: pontos de passagem (portas) de uma sala a outra, para o robô de laboratório.
## r19: robô vertical. O cenário diz os andares (y e retângulos) e as ligações entre eles
## (escada, rampa, escorregador só de descida). A rota é: trecho no andar de saída → ligações → trecho no andar
## de chegada. Cada trecho usa a grade do próprio andar (esfera a y+0,6 do piso daquele andar).
func andares_lab() -> Array:
	return Cenario.atual.get("andares", [])


func andar_de(y: float) -> int:
	var an := andares_lab()
	var melhor := 0
	var my := -INF
	for i in an.size():
		var fy := float((an[i] as Dictionary)["y"])
		if fy <= y + 0.6 and fy > my:
			my = fy
			melhor = i
	return melhor


## Caminho de andares: lista de ligações [{de: [andar, x, z], para: [...], via: [[x, z]...]}] já orientadas.
## r21: escolhe o caminho mais curto no total (andando no plano até cada ligação + o comprimento dela + até o destino),
## não o primeiro achado: com o atalho aberto, do térreo o robô sobe pela galeria e pela escadinha.
func _ligacoes_lab(a0: int, a1: int, de := Vector2.INF, ate := Vector2.INF) -> Array:
	var lig: Array = Cenario.atual.get("ligacoes", [])
	var melhor: Array = []
	var custo_melhor := INF
	var pilha: Array = [[a0, de, [], 0.0, {a0: true}]]
	while not pilha.is_empty():
		var cur: Array = pilha.pop_back()
		var andar := int(cur[0])
		var pos: Vector2 = cur[1]
		var custo := float(cur[3])
		if andar == a1:
			var fim := custo + (pos.distance_to(ate) if ate != Vector2.INF and pos != Vector2.INF else 0.0)
			if fim < custo_melhor:
				custo_melhor = fim
				melhor = cur[2]
			continue
		for l: Dictionary in lig:
			for sentido: int in [1, -1]:
				if sentido == -1 and bool(l.get("mao_unica", false)):
					continue   # escorregador: só desce
				if str(l.get("requer", "")) == "atalho" and not sala.atalho_aberto:
					continue   # r20: a escadinha só existe depois que a estante-selo gira
				if str(l.get("requer", "")) == "onda2" and not (onda != null and onda.aberta(2)):
					continue   # r29: o andar de cima da Mansão só depois da onda 2
				if str(l.get("tipo", "")) == "calha" and jog.segurado != null and jog.segurado.tipo == "artefato":
					continue   # r21b: a calha barra quem carrega o artefato; o robô desce pela espiral
				var de_l: Array = l["de"] if sentido == 1 else l["para"]
				var pa_l: Array = l["para"] if sentido == 1 else l["de"]
				if int(de_l[0]) != andar or (cur[4] as Dictionary).has(int(pa_l[0])):
					continue
				var via: Array = (l.get("via", []) as Array).duplicate()
				if sentido == -1:
					via.reverse()
				var p0 := Vector2(float(de_l[1]), float(de_l[2]))
				var c := custo + (pos.distance_to(p0) if pos != Vector2.INF else 0.0)
				var ant := p0
				for v: Array in via:
					var pv := Vector2(float(v[0]), float(v[1]))
					c += ant.distance_to(pv)
					ant = pv
				var p1 := Vector2(float(pa_l[1]), float(pa_l[2]))
				c += ant.distance_to(p1)
				var caminho: Array = (cur[2] as Array).duplicate()
				caminho.append({"de": de_l, "para": pa_l, "via": via})
				var vis: Dictionary = (cur[4] as Dictionary).duplicate()
				vis[int(pa_l[0])] = true
				pilha.append([int(pa_l[0]), p1, caminho, c, vis])
	return melhor


var _andar_grade := 0


func lab_rota(de: Vector3, ate: Vector3) -> Array:
	var an := andares_lab()
	if an.size() > 1:
		var a0 := andar_de(de.y)
		var a1 := andar_de(ate.y)
		if a0 != a1:
			var pernas := _ligacoes_lab(a0, a1, Vector2(de.x, de.z), Vector2(ate.x, ate.z))
			if not pernas.is_empty():
				var out: Array = []
				var cur := de
				for l: Dictionary in pernas:
					var dl: Array = l["de"]
					var pl: Array = l["para"]
					var ini := Vector3(float(dl[1]), float((an[int(dl[0])] as Dictionary)["y"]), float(dl[2]))
					out.append_array(_rota_andar(cur, ini, int(dl[0])))
					out.append(Vector2(ini.x, ini.z))
					for v: Array in l["via"]:
						out.append(Vector2(float(v[0]), float(v[1])))
					cur = Vector3(float(pl[1]), float((an[int(pl[0])] as Dictionary)["y"]), float(pl[2]))
					out.append(Vector2(cur.x, cur.z))
				out.append_array(_rota_andar(cur, ate, a1))
				Jogo.log_lab("LAB rota vertical andar %d -> %d (%d ligações)" % [a0, a1, pernas.size()])
				return out
		return _rota_andar(de, ate, a0)
	return _rota_andar(de, ate, 0)


func _rota_andar(de: Vector3, ate: Vector3, andar: int) -> Array:
	_andar_grade = andar
	var a := Vector2(de.x, de.z)
	var z := Vector2(ate.x, ate.z)
	var pts: Array = [a]
	if andar == 0:
		pts.append_array(Cenario.rota(Cenario.atual, a, z))   # portas só no térreo
	pts.append(z)
	# r16: em cada trecho entre portas, A* numa grade de 0,25 m testada contra a colisão real (a mó do
	# moinho é grande demais para o desvio de um ponto só). Sem caminho na grade, cai no desvio antigo.
	var por_grade: Array = [a]
	var ok_grade := true
	for k in range(pts.size() - 1):
		_raio_grade = 0.38
		var tr := _astar_lab(pts[k], pts[k + 1])
		if tr.is_empty():
			_raio_grade = 0.31   # passagem justa: a cápsula tem 0,3
			tr = _astar_lab(pts[k], pts[k + 1])
		if tr.is_empty() and andar > 0:
			_raio_grade = 0.26   # r21: a galeria da Torre ao lado da escadinha (0,74 m livres)
			tr = _astar_lab(pts[k], pts[k + 1])
		_raio_grade = 0.38
		if tr.is_empty():
			ok_grade = false
			break
		por_grade.append_array(tr)
	if ok_grade:
		return por_grade.slice(1, por_grade.size() - 1)
	# contorna obstáculos grandes (fornalha, bigorna, caixotes, carroça): um ponto ao lado de cada um no caminho
	for volta in 4:
		var mudou := false
		var k := 0
		while k < pts.size() - 1:
			var p0: Vector2 = pts[k]
			var p1: Vector2 = pts[k + 1]
			var desvio := _desvio_lab(p0, p1)
			if desvio != Vector2.INF and pts.size() < 14 and desvio.distance_to(p0) > 0.25 and desvio.distance_to(p1) > 0.25:
				pts.insert(k + 1, desvio)
				mudou = true
				k += 1
			k += 1
		if not mudou:
			break
	return pts.slice(1, pts.size() - 1)


const GRADE_LAB := 0.25
var _grade_lab: Dictionary = {}


## Célula livre para a cápsula (esfera r 0,38: cápsula 0,3 + folga a 0,6 m do chão contra a colisão estática, camada 1).
var _raio_grade := 0.38


func _livre_grade(c: Vector2i) -> bool:
	var chave := Vector3i(c.x, c.y, int(_raio_grade * 100) + 1000 * _andar_grade)
	if _grade_lab.has(chave):
		return bool(_grade_lab[chave])
	var p := Vector2(c) * GRADE_LAB
	var dentro := false
	var y_andar := 0.0
	if _andar_grade > 0:
		# r19: andar de cima: só os retângulos do andar
		var an: Dictionary = andares_lab()[_andar_grade]
		y_andar = float(an["y"])
		for q: Array in an.get("ret", []):
			if Rect2(float(q[0]), float(q[1]), float(q[2]) - float(q[0]), float(q[3]) - float(q[1])).grow(0.05).has_point(p):
				dentro = true
	for sid: String in ([] if _andar_grade > 0 else Cenario.atual["ordem"]):
		if bool(Cenario.atual["salas"][sid].get("travada", false)):
			continue   # r38 (CR-11): sala travada não é chão para o robô (o "perto da carroça" caía do lado de fora)
		if (Cenario.atual["salas"][sid]["rect"] as Rect2).grow(0.2).has_point(p):
			dentro = true
			break
	if not dentro:
		for po: Dictionary in Cenario.atual["portas"]:   # o vão da porta (e a ponte) fica entre dois retângulos
			if p.distance_to(po["pos"]) < 0.7:
				dentro = true
				break
	var livre := dentro
	if dentro:
		var q := PhysicsShapeQueryParameters3D.new()
		var sh := SphereShape3D.new()
		sh.radius = _raio_grade
		q.shape = sh
		q.transform = Transform3D(Basis.IDENTITY, Vector3(p.x, y_andar + 0.6, p.y))
		q.collision_mask = 1 | 16 | 32   # r18: borda do canal; r19/r20: a rampa é parede na grade de qualquer andar (ela é caminho só pela ligação)
		livre = get_world_3d().direct_space_state.intersect_shape(q, 1).is_empty()
		if livre and not sala.pocos.is_empty():
			# r21b (Torre): a cabeça também (embaixo da espiral a rampa passa a 1,7 m do chão)
			var qh := PhysicsShapeQueryParameters3D.new()
			var shh := SphereShape3D.new()
			shh.radius = minf(_raio_grade, 0.3)
			qh.shape = shh
			qh.transform = Transform3D(Basis.IDENTITY, Vector3(p.x, y_andar + 1.45, p.y))
			qh.collision_mask = 1 | 32
			livre = get_world_3d().direct_space_state.intersect_shape(qh, 1).is_empty()
		if livre and not sala.pocos.is_empty():
			# r21 (Torre): dano baixo no chão (degrau rachado, 0,2 m) passa por baixo da esfera, mas trava a cápsula
			var qb := PhysicsShapeQueryParameters3D.new()
			var bb := CylinderShape3D.new()
			bb.radius = _raio_grade
			bb.height = 0.3
			qb.shape = bb
			qb.transform = Transform3D(Basis.IDENTITY, Vector3(p.x, y_andar + 0.23, p.y))
			qb.collision_mask = 1
			livre = get_world_3d().direct_space_state.intersect_shape(qb, 1).is_empty()
		if livre and _andar_grade > 0:
			# r21: andar de cima: a célula precisa de chão embaixo (fora do guarda-corpo é o ar sobre o térreo)
			var qc := PhysicsShapeQueryParameters3D.new()
			var bc := BoxShape3D.new()
			bc.size = Vector3(0.12, 0.06, 0.12)   # uma caixinha (o raio passava entre duas faixas da laje)
			qc.shape = bc
			qc.transform = Transform3D(Basis.IDENTITY, Vector3(p.x, y_andar - 0.06, p.y))
			qc.collision_mask = 1
			livre = not get_world_3d().direct_space_state.intersect_shape(qc, 1).is_empty()
	_grade_lab[chave] = livre
	return livre


func _celula_livre_perto(c: Vector2i) -> Vector2i:
	if _livre_grade(c):
		return c
	for r in range(1, 5):
		for dx in range(-r, r + 1):
			for dz in range(-r, r + 1):
				var n := c + Vector2i(dx, dz)
				if _livre_grade(n):
					return n
	return c


func _reta_livre(a: Vector2, b: Vector2) -> bool:
	var n := int(ceil(a.distance_to(b) / (GRADE_LAB * 0.5)))
	for i in range(1, n):
		var p := a.lerp(b, float(i) / n)
		if not _livre_grade(Vector2i(roundi(p.x / GRADE_LAB), roundi(p.y / GRADE_LAB))):
			return false
	return true


## Trecho a→b: [] se não achou; senão os pontos de passagem (sem a, com b), já esticados.
func _astar_lab(a: Vector2, b: Vector2) -> Array:
	if _reta_livre(a, b):
		return [b]
	var ca := _celula_livre_perto(Vector2i(roundi(a.x / GRADE_LAB), roundi(a.y / GRADE_LAB)))
	var cb := _celula_livre_perto(Vector2i(roundi(b.x / GRADE_LAB), roundi(b.y / GRADE_LAB)))
	var aberto: Array[Vector2i] = [ca]
	var g: Dictionary = {ca: 0.0}
	var veio: Dictionary = {}
	var vizinhos: Array[Vector2i] = [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1), Vector2i(1, 1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(-1, -1)]
	var achou := false
	var it := 0
	while not aberto.is_empty() and it < 6000:
		it += 1
		var mi := 0
		var mf := INF
		for i in aberto.size():
			var f: float = float(g[aberto[i]]) + Vector2(aberto[i]).distance_to(Vector2(cb))
			if f < mf:
				mf = f
				mi = i
		var cur: Vector2i = aberto[mi]
		aberto.remove_at(mi)
		if cur == cb:
			achou = true
			break
		for v: Vector2i in vizinhos:
			var n := cur + v
			if not _livre_grade(n):
				continue
			if v.x != 0 and v.y != 0 and not (_livre_grade(cur + Vector2i(v.x, 0)) and _livre_grade(cur + Vector2i(0, v.y))):
				continue
			var ng: float = float(g[cur]) + Vector2(v).length()
			if not g.has(n) or ng < float(g[n]):
				g[n] = ng
				veio[n] = cur
				if not aberto.has(n):
					aberto.append(n)
	if not achou:
		if Jogo.lab.has("grade-debug"):
			for zz in range(-18, 2):
				var lin := ""
				for xx in range(-16, 16):
					lin += "." if _livre_grade(Vector2i(xx, zz)) else "#"
				Jogo.log_lab("GRADE z=%.2f %s" % [zz * GRADE_LAB, lin])
		if Jogo.lab.has("grade-debug"):
			for pt: Vector2 in [Vector2(4.11, -0.38), Vector2(4.05, -0.1), Vector2(4.0, 0.1)]:
				var q := PhysicsShapeQueryParameters3D.new()
				var sh := SphereShape3D.new()
				sh.radius = 0.32
				q.shape = sh
				q.transform = Transform3D(Basis.IDENTITY, Vector3(pt.x, 8.6, pt.y))
				q.collision_mask = 1 | 16 | 32
				for h: Dictionary in get_world_3d().direct_space_state.intersect_shape(q, 8):
					var col: Node = h["collider"]
					Jogo.log_lab("HIT %s %s %s" % [pt, col.get_path(), (col as Node3D).global_position])
			for cs: Node in find_children("*", "CollisionShape3D", true, false):
				var gp: Vector3 = (cs as Node3D).global_position
				if gp.x > 4.6 and gp.x < 7.6 and gp.z > -1.6 and gp.z < 1.0:
					var co := cs.get_parent() as CollisionObject3D
					Jogo.log_lab("CS %s %s pai=%s camada=%d forma=%s" % [cs.get_path(), gp, co.name if co else "-", co.collision_layer if co else -1, (cs as CollisionShape3D).shape])
		Jogo.log_lab("LAB grade sem caminho %s -> %s (livre %s %s, it %d)" % [a, b, _livre_grade(ca), _livre_grade(cb), it])
		return []
	var cel: Array = [cb]
	var c := cb
	while veio.has(c):
		c = veio[c]
		cel.push_front(c)
	# estica: de cada ponto, pula para o mais distante que ainda se vê em linha reta
	var out: Array = []
	var atual := a
	var i0 := 0
	while i0 < cel.size():
		var j := cel.size() - 1
		while j > i0 and not _reta_livre(atual, Vector2(cel[j]) * GRADE_LAB):
			j -= 1
		atual = Vector2(cel[j]) * GRADE_LAB
		out.append(atual)
		i0 = j + 1
	out[out.size() - 1] = b
	return out


func _desvio_lab(p0: Vector2, p1: Vector2) -> Vector2:
	if true:
		for o: Array in _obst_lab():
			var oc: Vector2 = o[0]
			var r: float = float(o[1])
			if oc.distance_to(p0) < r or oc.distance_to(p1) < r:
				continue   # a ponta está dentro do obstáculo: o desvio lateral do robô resolve
			var q := Geometry2D.get_closest_point_to_segment(oc, p0, p1)
			if q.distance_to(oc) < r + 0.4:
				var perp := (q - oc).normalized() if q.distance_to(oc) > 0.01 else (p1 - p0).orthogonal().normalized()
				for lado: float in [1.0, -1.0]:
					var w := oc + perp * lado * (r + 0.55)
					if _chao_livre_lab(w):
						return w
	return Vector2.INF


## r21: o robô lê o Relógio de Flores. Evita o canteiro que dorme (a menos que acorde antes de ele chegar)
## e o que vai dormir antes de ele chegar e terminar (aviso de 3 s + viagem + ~2 s de trabalho).
func _lab_canteiro_evitar(k: int, de: Vector3, alvo: Vector3) -> bool:
	if k < 0 or sala.canteiros.is_empty():
		return false
	# r21b: estima a chegada (no plano a ~3,5 m/s; cada 4 m de altura custa ~8 s de espiral) e confere o relógio
	# da chegada (menos o aviso) até o fim do trabalho (~3 s): se o canteiro dorme em algum momento, deixa para depois.
	var ciclo := Feel.f("relogio_ciclo")
	var viagem := Vector2(alvo.x - de.x, alvo.z - de.z).length() / 3.5 + absf(alvo.y - de.y) * 2.0
	var t0 := _rel_t + viagem - Feel.f("relogio_aviso")
	var t1 := _rel_t + viagem + 3.0
	var t := maxf(_rel_t, t0)
	while t <= t1:
		if int(t / ciclo) % sala.canteiros.size() == k:
			return true
		t += 0.5
	return int(t1 / ciclo) % sala.canteiros.size() == k


const PORTO_VIVOS := ["p_dano_grade_varanda", "p_dano_lampiao", "p_dano_bote"]   # r28: consertos vivos do Porto


func _lab_candidato(p: Node, n: String, de: Vector3) -> bool:
	if p is Resto and ((p as Resto).segurado or (p as Resto).no_fogo or (p as Resto).engolido):
		return false
	if onda != null and not onda.ala_aberta(onda.ala_de(p)):
		return false   # r29: a ala ainda está em festa (a porta de onda fechada)
	if p is Resto and (p as Resto).has_meta("devolvendo"):
		return false
	if p is Resto and mare != null and ((p as Resto).has_meta("lama") or mare.devolvendo.has(p) \
			or (p as Resto).voando > 0.0 or mare.no_mar((p as Resto).global_position)):
		return false   # r28: na lama (volta na cheia), a caminho do ponto de devolução, ou ainda voando para o mar
	if not (p.tipo == n or (n == "brasa" and str(p.d.get("tipo", "")) == "brasa")):   # r19: a brasa é uma Mancha (tipo "mancha")
		return false
	# r30 (CR-06): o robô segue a política do grude: ou esfrega a poça (e espera o objeto soltar) ou arranca
	if p is Mancha and p.has_meta("grude_obj") and is_instance_valid(p.get_meta("grude_obj")) 			and _lab_grude_arranca(p.get_meta("grude_obj") as Resto):
		return false
	if p is Resto and (p as Resto).grudado and not _lab_grude_arranca(p as Resto):
		return false
	if p is Resto and jog.balde.has(p):
		return false   # r30: já está no balde
	if p is Dano and (p as Dano).fechada:
		return false
	var dd: Dictionary = p.get("d") if p.get("d") is Dictionary else {}
	if bool(dd.get("sob", false)) and _coberta(p):
		return false   # r25: mancha por baixo de um resto: primeiro tira o resto
	return not _lab_canteiro_evitar(int(dd.get("canteiro", -1)), de, p.pos_mundo())


## r25: a mancha "sob" ainda tem um resto em cima (a menos de 0,45 m no chão)?
func _coberta(m: Node) -> bool:
	var mp: Vector3 = m.pos_mundo()
	for r: Node in provas:
		if r is Resto and (r as Resto).tipo in ["resto", "guardar", "queimar"] and not ((r as Resto).segurado or (r as Resto).no_fogo 				or (r as Resto).engolido or (r as Resto).fechada):
			var rp := (r as Resto).global_position
			if Vector2(rp.x - mp.x, rp.z - mp.z).length() < 0.45 and absf(rp.y - mp.y) < 1.0:
				return true
	return false


## r21: o LabProbe pergunta se ainda há tarefa desse tipo que valha agora (o passo "se_tem" pula o bloco se não).
## r39c: o robô deixava o artefato para o fim e às vezes o relógio acabava com ele ainda na sala (quem joga entrega
## antes). Quando o relógio restante fica menor que a ida estimada até a carroça + 15 s, as tarefas que faltam são
## puladas e ele vai ao passo "levar ao carro".
var _lab_urgente_log := false


func _lab_urgente() -> bool:
	if artefato_entregue or artefato == null or not is_instance_valid(artefato) or artefato.engolido:
		return false
	if jog.segurado == artefato:
		return false   # r45b: já está levando; pular para "levar ao carro" soltava o artefato na espiral (quebrava)
	if _deslizando or not jog.is_on_floor():
		return false   # no disco (ou no ar) a conta da ida não vale: espera pousar
	var a := artefato.global_position
	var car := sala.carroca
	# a rota de portas e a escada custam mais que a reta: 2,2× a distância carregando e 5 s por metro de altura
	# (na Torre G o artefato nasce na biblioteca, a 4 m; com 1,6× o robô ainda chegava atrasado)
	# a parte que depende de onde o robô está (escada, disco) inflava a conta e disparava cedo demais: 10 s fixos até
	# o artefato, mais a ida carregando
	var ida := 10.0 + Vector2(a.x - car.x, a.z - car.z).length() * 2.6 / Feel.f("artefato_vel") + absf(a.y - car.y) * 5.0
	var urg := tempo < ida + 15.0
	if urg and not _lab_urgente_log:
		_lab_urgente_log = true
		Jogo.log_lab("LAB urgente: leva o artefato (restam %.1f s, ida ~%.1f s) t=%.2f" % [tempo, ida, t_local])
	return urg


## r39c: o LabProbe pergunta a cada quadro; verdadeiro uma vez quando o relógio fica curto (larga o que tem na mão).
func lab_urgente_agora() -> bool:
	if not Jogo.lab.has("scenario") or not _lab_urgente():
		return false
	if jog.segurado != null and jog.segurado != artefato:
		jog.largar_para_porta()
	return true


func lab_tem(n: String) -> bool:
	if n not in ["fogo_aceso", "esfregando", "arrancar", "mao_vazia", "segurando_guardar", "balde_cabe", "onda_fechada", "artefato_pendente"] 			and Jogo.lab.has("scenario") and _lab_urgente():
		return false
	if n == "fogo_aceso":
		return queimando != null and is_instance_valid(queimando)   # r28: ainda há prova no fogo (o breu pede o dobro)
	if n == "esfregando":
		return jog.estado == "esfregando"
	if n == "arrancar":
		return jog.alvo is Resto and (jog.alvo as Resto).grudado   # r30: mirando um grudado (a política já escolheu arrancar)
	if n == "mao_vazia":
		return jog.segurado == null
	if n == "segurando_guardar":
		return jog.segurado != null and jog.segurado.tipo == "guardar"   # r31: não encaixou de 1,25 m; chega mais perto
	if n == "balde_cabe":
		return tem_no("balde") and jog.segurado != null and jog.segurado.tipo == "resto" 			and jog.balde.size() + 1 < int(nv("balde_cap_nv", "balde")) and _tem_candidato("resto", jog.global_position)   # r29: mancha alta (parede) ainda aberta depois da 1ª passada do robô
	if n == "artefato_pendente":
		# r44: o robô só toca o sino depois de entregar o artefato (as médias do relógio passam a valer)
		return not artefato_entregue and not artefato_quebrado and artefato != null and is_instance_valid(artefato) and not artefato.engolido
	if n == "onda_fechada":
		return onda != null and not onda.todas_abertas()   # r29: o robô espera a porta de onda antes da repassada
	var de := jog.global_position
	var rep := n.begins_with("rep:")
	if rep:
		n = n.substr(4)
		if onda != null:
			# r29: a repassada da Mansão é o andar de cima, depois que a onda abre
			for p: Node in provas:
				if _lab_candidato(p, n, de):
					return true
			return false
		if sala.canteiros.is_empty():
			# r25: sem jardim, a repassada só volta para a mancha que estava por baixo de um resto
			for p: Node in provas:
				if _lab_candidato(p, n, de) and bool((p.get("d") as Dictionary).get("sob", false)):
					return true
			return false
		if tempo < 50.0:
			return false   # r22: com menos de 50 s, o robô não começa outra viagem ao jardim (um jogador tocaria o sino)
	for p: Node in provas:
		if _lab_candidato(p, n, de):
			if rep and int((p.get("d") as Dictionary).get("canteiro", -1)) < 0:
				continue   # a repassada é só para o que ficou nos canteiros
			return true
	return false


func _tem_candidato(n: String, de: Vector3) -> bool:
	for p: Node in provas:
		if _lab_candidato(p, n, de):
			return true
	return false


func lab_point(nome: String, de: Vector3) -> Vector3:
	var perto := nome.begins_with("perto:")
	var n := nome.substr(6) if perto else nome
	var alvo := Vector3.ZERO
	var normal := Vector3.UP
	var achou: Node = null
	match n:
		"fornalha":
			alvo = sala.boca
			normal = Vector3(0, 0, 1)
			var seg_f: Resto = jog.segurado
			if onda != null and not (seg_f != null and seg_f.tipo == "queimar"):
				var am: Dictionary = onda.alvo_robo(de)   # r29: a lareira, a pia ou a boca do monta-pratos
				return am["pe"] if perto else am["mira"]
			if mare != null and (not (seg_f != null and seg_f.tipo == "queimar") or Jogo.lab.has("tudo-mar")):
				# r28: o mar; na cheia a borda mais perto, na baixa a varanda (grade aberta) ou o pé da carreira
				var ar: Dictionary = mare.alvo_robo(de)
				return ar["pe"] if perto else ar["mira"]
			if mare != null and perto:
				return sala.boca + Vector3(-0.95, -0.25, 0.0)   # r28: de pé na carreira, a oeste da caldeira
			if not sala.pocos.is_empty() and not (seg_f != null and seg_f.tipo == "queimar"):
				# r20: o parapeito do poço no andar do robô; ele para a 1,9 m do centro
				var fy0 := _y_andar(de.y)
				var dd0 := Vector2(de.x, de.z)
				var d0 := dd0.normalized() if dd0.length() > 0.1 else Vector2(0, 1)
				if not perto:
					return Vector3(0, fy0 + 0.9, 0)
				return Vector3(d0.x * 1.9, fy0, d0.y * 1.9)
			if not sala.pocos.is_empty() and seg_f != null and seg_f.tipo == "queimar" and perto:
				var pc2 := sala.boca + sala.boca_frente * 1.0   # r21: na frente da boca (antes: rumo ao centro, que caía fora do piso)
				return Vector3(pc2.x, _y_andar(sala.boca.y), pc2.z)
			if not sala.canais.is_empty() and not (seg_f != null and seg_f.tipo == "queimar"):
				# r18: a água mais perto, na margem de onde o robô está; ele para a 1,1 m da borda e mira no meio do canal
				var qc := ponto_canal(de)
				alvo = (qc["p"] as Vector3) + Vector3(0, 0.25, 0)
				var lado := signf(de.x - alvo.x) if absf(de.x - alvo.x) > 0.05 else 1.0
				if not perto:
					return alvo
				return Vector3(alvo.x + lado * 1.45, 0, alvo.z)
		"poco":
			alvo = Vector3(0, _y_andar(de.y) + 0.9, 0)
		"selo":
			for pr: Node in provas:
				if pr is Resto and bool((pr.get("d") as Dictionary).get("selo", false)) and not (pr as Resto).segurado:
					achou = pr
		"tremonha":
			alvo = sala.tremonha
			normal = Vector3(0, 0, 1)
			var mzp: Dictionary = (Cenario.atual["salas"].get("moenda", {}) as Dictionary).get("mezanino", {})
			if perto and not mzp.is_empty():
				return Vector3(alvo.x + 0.3, float(mzp["y"]), alvo.z + 0.95)   # r19: de pé no mezanino, diante da boca
		"carroca":
			alvo = sala.carroca + Vector3(0, 0.6, 0)
			# chega pelo lado de onde o jogador vem
			var dc := Vector3(de.x - alvo.x, 0, de.z - alvo.z)
			normal = dc.normalized() if dc.length() > 0.1 else Vector3(0, 0, -1)
			# r39: com o carrinho estacionado na porta (CR-11), a carroça só se alcança por dentro da porta. Chegar
			# "pelo lado de onde vem" mandava o robô do lado oeste do Moinho para fora da casa: sem caminho, ele
			# tentava em linha reta, entalava na beira do canal e o artefato caía na água
			for tv: Dictionary in Cenario.atual.get("travas", []):
				if str(tv["tipo"]) == "carrinho":
					var pt: Vector2 = tv["pos"]
					var dv := Vector3(pt.x - alvo.x, 0, pt.y - alvo.z)
					if dv.length() < 3.0:
						normal = dv.normalized()
		"artefato":
			achou = artefato
			if artefato == null or artefato.engolido:
				for r: Resto in restos_vivos:
					if r.tipo == "caco":
						achou = r
						break
		"pista":
			achou = pista if pista != null and is_instance_valid(pista) and not pista.engolido else null
		"fogo":
			alvo = sala.boca + Vector3(0, -0.05, 0.05)
			normal = Vector3(0, 0, 1)
		"slot", "slot_perto":
			if mare != null and Jogo.lab.has("tudo-mar"):
				var ar_s: Dictionary = mare.alvo_robo(de)   # r29: o robô que joga tudo no mar
				return ar_s["pe"] if perto else ar_s["mira"]
			# contorno livre da classe do objeto na mão
			var seg: Resto = jog.segurado
			for s: Dictionary in _slots:
				if s["livre"] and seg != null and s["classe"] == seg.classe and _forma_ok(s, seg):
					alvo = s["pos"]
					normal = sala.estante_frente if s["classe"] != "ferramenta" else Vector3(0, 0, 1)
					if s.get("normal") != null:
						normal = s["normal"]   # r31b: lugar de uma peça da arte (aparador, bengaleiro, estante de pastas): a frente dela
					break
		_:
			var md := 1e9
			for p: Node in provas:
				if not _lab_candidato(p, n, de):
					continue
				if true:
					var dd: float = p.pos_mundo().distance_to(de)
					if dd < md:
						md = dd
						achou = p
	if achou != null and mare != null and achou is Dano and perto:
		# r28: a grade se conserta do lado do armazém; o bote, do lado leste (o oeste encosta no guarda-corpo)
		match str((achou as Dano).d["nome"]):
			"p_dano_grade_varanda":
				var pg: Vector3 = achou.pos_mundo()
				return Vector3(pg.x, 0.0, -1.7)   # de frente para o meio da grade (de lado, a mira raspava a parede)
			"p_dano_bote":
				var pb: Vector3 = achou.pos_mundo()
				return Vector3(pb.x + 1.35, Cenario.chao_y(Cenario.atual, pb.x + 1.35, pb.z), pb.z)
	if achou != null:
		alvo = achou.pos_mundo()
		if achou is Resto and (achou as Resto).grudado and not perto:
			alvo += Vector3(0, float((achou.d["tam"] as Vector3).y) * 0.3, 0)   # r30: mira no corpo do grudado, longe da borda da poça
		if achou is Mancha:
			normal = (achou as Mancha).global_basis.z
			if achou.has_meta("grude_obj") and not perto:
				# r30: a poça de grude se mira pela borda (no meio está o objeto, que arrancaria)
				var bd := Vector3(de.x - alvo.x, 0, de.z - alvo.z)
				alvo += (bd.normalized() if bd.length() > 0.05 else Vector3(0, 0, 1)) * (Feel.f("grude_poca") * 0.5 - 0.03)
		elif achou is Dano:
			normal = (achou as Dano).d.get("normal", Vector3.UP)
	if not perto:
		return alvo
	if absf(normal.y) > 0.5:
		# chão/teto: fica a 0,9 m do alvo, do lado de onde o jogador vem (o caminho já está livre)
		var dir := Vector3(de.x - alvo.x, 0, de.z - alvo.z)
		if dir.length() < 0.1:
			dir = Vector3(0, 0, 1)
		var dist := 0.9 if normal.y > 0 else 0.3
		# r8: se o ponto cai num obstáculo do cenário (bigorna, caixotes...), gira em volta do alvo até achar chão livre
		var base := dir.normalized()
		var angs: Array = [0.0, 0.5, -0.5, 1.0, -1.0, 1.6, -1.6, 2.3, -2.3, PI]
		var dists: Array = [dist]
		if not sala.pocos.is_empty() and alvo.y > 6.0:
			# r21b: no terraço, entre sebes, procura mais fino e mais perto
			angs = []
			for k in 16:
				angs.append(float(k) * TAU / 16.0 * (1.0 if k % 2 == 0 else -1.0))
			dists = [dist, 0.7, 1.1]
		for dd: float in dists:
			for ang: float in angs:
				var q := alvo + base.rotated(Vector3.UP, ang) * dd
				if _chao_livre_lab(Vector2(q.x, q.z), alvo.y):
					if normal.y < -0.5:
						q.y = 0.0   # r23: prova no teto (goteira): o robô fica de pé no chão, não no andar da altura do teto
					elif not sala.pocos.is_empty():
						q.y = _y_andar(alvo.y)   # r21b, só na Torre (no Moinho a goteira do teto apontava o mezanino)
					return q
		var qf := alvo + base * dist
		if normal.y < -0.5:
			qf.y = 0.0
		if not sala.pocos.is_empty() and Vector2(qf.x, qf.z).length() < 1.8:
			var rq2 := Vector2(qf.x, qf.z)
			rq2 = (rq2.normalized() if rq2.length() > 0.05 else Vector2(0, 1)) * 1.85   # r21: nunca dentro do parapeito do poço
			qf = Vector3(rq2.x, qf.y, rq2.y)
		if not sala.canais.is_empty() and absf(qf.x) < 1.35 and qf.z > -9.0 and qf.z < 3.0:
			qf.x = 1.35 if alvo.x >= 0.0 else -1.35   # r18: nunca dentro do canal; fica na margem da prova
		return qf
	if n == "slot" or n == "slot_perto":
		# de pé na frente do contorno: o objeto (1,4 m à frente do olho) chega a ele
		var dist_slot := 0.65 if not sala.pocos.is_empty() else (0.85 if n == "slot_perto" else 1.25)   # r20: a galeria é estreita
		var ps := Vector3(alvo.x, 0, alvo.z) + Vector3(normal.x, 0, normal.z).normalized() * dist_slot
		ps.y = _y_andar(alvo.y, Vector2(ps.x, ps.z))   # r20: o andar de onde se alcança o lugar (a galeria, não o laboratório)
		return ps
	var fora := 1.1 if n != "fornalha" else 2.4
	var nh := Vector3(normal.x, 0, normal.z).normalized()
	var pfo := Vector3(alvo.x, 0, alvo.z) + nh * fora
	if n != "fornalha" and not _chao_livre_lab(Vector2(pfo.x, pfo.z), alvo.y):
		# r30: prova de parede atrás de um móvel (o barril da Forja): anda ao longo da parede até achar chão livre
		var tg := nh.cross(Vector3.UP)
		for desl: float in [0.5, -0.5, 0.9, -0.9, 1.3, -1.3]:
			for fd: float in [1.1, 0.8, 1.4]:
				var q := Vector3(alvo.x, 0, alvo.z) + nh * fd + tg * desl
				if _chao_livre_lab(Vector2(q.x, q.z), alvo.y):
					q.y = _y_andar(alvo.y, Vector2(q.x, q.z))
					return q
	pfo.y = _y_andar(alvo.y, Vector2(pfo.x, pfo.z))
	return pfo
