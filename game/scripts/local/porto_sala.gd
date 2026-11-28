class_name PortoSala
extends RefCounted
## r28 (CR-07, conceito/porto-r2.md): o greybox do Porto, P e M. Monta as 14 peças mínimas (G0) em caixa:
## galpão de duas naves, varanda de carga, carreira (rampa de 11°), baixio em patamar, canal e vala, plano d'água,
## régua de maré (2), boia, estacas com fita, caldeira de breu, pontos de devolução, cais com caixotes, estacas com cabo.
## A arte entra peça por peça depois (cen.pecas); até lá, caixa na medida certa.
## A água é um plano opaco de cor chapada (sem textura rolando, barato no Web) que sobe e desce com a maré.

# r28 (D066): dia de verão, claro: cal, madeira clareada, mar turquesa claro (a paleta da arte entra depois)
const COR_TABUA := Color("#e6dfcf")      # parede caiada
const COR_PISO := Color("#c9b48e")       # tábua clareada pelo sol
const COR_VIGA := Color("#7a5a3c")       # vigas e postes de madeira (contraste com a cal)
const COR_LAMA := Color("#a8946e")       # areia molhada do baixio
const COR_FUNDO := Color("#3d8f94")
const COR_RASO := Color("#5fc4bc")
const COR_FUNDA := Color("#2f9aa6")
const AGUA_RAMPA_RASO := [Color("#3aa8a6"), Color("#8ee0d6")]   # recolor dos quadros da arte (do mais escuro ao mais claro)
const AGUA_RAMPA_FUNDA := [Color("#1f7e8c"), Color("#5cc0c4")]
const DIR_AGUA := "res://assets/modelos/porto/agua/"
const COR_ESPUMA := Color("#d8d0ba")
const COR_BOIA := Color("#c8321e")       # vermelho de boia: só régua, boia, fitas e pontos de devolução
const COR_CORDA := Color("#d8cfae")
const COR_BREU := Color("#2a2420")

var s: Node3D           # a Sala
var tem_cais := false
var agua_rasa: MeshInstance3D
var agua_funda: MeshInstance3D
var espumas: Array = []
var _quadros_raso: Array = []    # D065: 2 quadros da água trocados em passos (pixel art, sem interpolação)
var _quadros_funda: Array = []
var _faixas: Array = []          # D065: espuma na batida, ao longo das bordas (cais, varanda, carreira, canal)
var _mat_faixa: StandardMaterial3D
var reguas: Array = []  # [{marca: Node3D, y0, y1, arte, base_y}]
var boia: Node3D
var caldeira: Node3D     # arte do lote 1 (estados brasa_viva / brasa_abafada)
var _espuma_q: Array = []   # D065: quadros da espuma de batida (0 chega, 1 estoura, 2 espalha, 3 some)
var _batidas: Array = []    # quads de espuma colados nas faces: {no, mat, canal, atraso}
var grade_col: StaticBody3D
var brasa_mat: StandardMaterial3D
var chama: Chama   # r32: chama animada + fumaça (no lugar da caixa "fumaca")
var _aneis: Array = []     # r32 (arte r4): anel de espuma no pé das estacas e das pedras {no, mat, fase}
var _anel_q: Array = []
var farol_mat: StandardMaterial3D
var coca: Node3D = null   # r32 (P18/D071): a coca fundeada além do cais, subindo e descendo com a maré
var sinais: Array = []   # r29 (lote 3): mastros de sinal de maré {bola, alto, baixo} (bola içada na cheia, arriada na baixa)


func montar(sala: Node3D) -> void:
	s = sala
	var cen: Dictionary = s.cen
	tem_cais = (cen["salas"] as Dictionary).has("cais")
	var mare: Dictionary = cen.get("mare", {})
	s.boca = Cenario.v3(mare.get("caldeira", [1.3, 0.3, -5.8]))
	s.boca_frente = Vector3(-1, 0, 0)
	# --- chão ---
	# r29 (lote 3): o piso chapado estourava a luz de verão; tábua e calçada pintadas no lugar das caixas lisas
	var tab := _ladrilhos("piso_tabua_2x2", [-9.0, -7.0, -5.0, -3.0, -1.0, 1.0], [-2.0, 0.0, 2.0], 90.0)
	_chao(Vector3(12, 0.2, 6), Vector3(-4, -0.1, 0), COR_PISO, not tab)                 # armazém (as duas naves)
	# r28: a arte do lote 1 (porto/) entra onde há peça; a colisão continua a das caixas do greybox
	var a_varanda := _g("varanda", Vector3(-6.0, 0, -3.0))
	_chao(Vector3(4.9, 0.2, 2.0), Vector3(-6.05, -0.1, -4.0), COR_PISO, a_varanda == null)   # varanda de carga
	_g("vao_carga", Vector3(-6.0, 0, -3.0))
	var xs_rua: Array = []
	for k in 14:
		xs_rua.append(-9.0 + 2.0 * k)
	var rua := _ladrilhos("calcada_2x2", xs_rua, [4.0, 6.0], 180.0)
	_chao(Vector3(28, 0.2, 4.0), Vector3(4, -0.1, 5.0), Color("#b8ae9c"), not rua)      # rua (passagem lisa)
	if tem_cais:
		var mods := 0
		for xm: float in [4.0, 8.0, 12.0, 16.0]:
			if _g("cais", Vector3(xm, 0, -1.0)) != null:
				mods += 1
		if mods == 4:
			# r37 (teste assentar): as tábuas da arte do cais sobem até 5 mm; a panela deitada afundava nelas
			s.caixa_colisao(Vector3(16, 0.2, 6), Vector3(10, -0.094, 0))
			if not _ladrilhos("calcada_2x2", [3.0, 5.0, 7.0, 9.0, 11.0, 13.0, 15.0, 17.0], [2.0], 180.0):
				_caixa(Vector3(16, 0.2, 2.0), Vector3(10, -0.1, 2.0), Color("#9e9686"), false)   # faixa de terra do cais (z 1..3)
		else:
			_caixa(Vector3(16, 0.2, 6), Vector3(10, -0.1, 0), COR_PISO.darkened(0.08))
	# carreira: rampa de 11° (desce 0,8 m em 4 m) até a vala
	var ang := atan2(0.8, 4.0)
	var rampa: StaticBody3D = s.caixa_colisao(Vector3(4.0, 0.2, 4.0 / cos(ang)), Vector3(0, -0.4 - 0.1 / cos(ang), -5.0))
	rampa.rotation.x = -ang
	if _g("carreira", Vector3(0, 0, -3.0)) == null:
		var rm := _malha(Vector3(4.0, 0.2, 4.0 / cos(ang)), COR_PISO.darkened(0.15))
		rampa.add_child(rm)
	# --- paredes do armazém (3,5 m) e telhado ---
	var h := 3.5
	_parede(Vector3(1.5, h, 0.2), Vector3(-9.25, h / 2, -3.1))   # norte, nave de carga (oeste do vão)
	_parede(Vector3(1.6, h, 0.2), Vector3(-2.8, h / 2, -3.1))    # norte, entre o vão e a carreira
	if a_varanda == null:
		_caixa(Vector3(4.9, 0.6, 0.25), Vector3(-6.05, 3.2, -3.1), COR_VIGA, false)   # verga do vão de carga
	if _g("verga_4m", Vector3(0, 2.6, -3.1)) == null:   # r32 (P09, arte r4): a verga da arte (topo em 3,2)
		_caixa(Vector3(4.0, 0.6, 0.25), Vector3(0, 3.2, -3.1), COR_VIGA, false)       # verga da carreira
	_parede(Vector3(2.8, h, 0.2), Vector3(-8.6, h / 2, 3.1))     # sul, oeste da porta de terra
	_parede(Vector3(6.8, h, 0.2), Vector3(-1.4, h / 2, 3.1))     # sul, leste da porta
	_parede(Vector3(0.2, h, 6.4), Vector3(-10.1, h / 2, 0))      # oeste
	if tem_cais:
		_parede(Vector3(0.2, h, 3.7), Vector3(2.1, h / 2, 1.15))   # leste, com o vão para o cais (z −3..−0,7)
		var v2 := _g("verga_2m", Vector3(2.1, 2.6, -1.85))   # r32 (P10, arte r4)
		if v2:
			v2.rotation_degrees.y = 90.0
		else:
			_caixa(Vector3(0.25, 0.6, 2.3), Vector3(2.1, 3.2, -1.85), COR_VIGA, false)
	else:
		_parede(Vector3(0.2, h, 6.4), Vector3(2.1, h / 2, 0))
	if not _kit_armazem():
		_caixa(Vector3(12.4, 0.1, 6.4), Vector3(-4, 3.05, 0), COR_TABUA.darkened(0.45), false)   # forro (a goteira pinga dele)
		for x: float in [-10.0, -6.0, -2.0, 2.0]:
			_caixa(Vector3(0.18, 0.25, 6.4), Vector3(x, 2.9, 0), COR_VIGA, false)   # tesouras
	# r32 (D073, P06/P07): com o telhado e as tesouras da arte, sem forro nem vigas do greybox (tapavam a arte)
	for z: float in [-0.3, 2.0]:   # longe do barril do roubo (−1,5; −1,9): perto dele, o salvado na mão batia no pilar
		if _g("pilar", Vector3(-2.0, 0, z)) != null:   # r32 (P08, arte r4): as mãos-francesas correm em Z
			s.caixa_colisao(Vector3(0.4, 3.0, 0.4), Vector3(-2.0, 1.5, z))
		else:
			_caixa(Vector3(0.4, 3.0, 0.4), Vector3(-2.0, 1.5, z), COR_VIGA)        # pilares entre as naves
	_g("viga_6m", Vector3(-2.0, 3.0, 0.0))   # r32 (P07): a viga em cima dos pilares
	_armazem_arte()
	# --- barreiras visíveis de 1,0 m (só o jogador; os restos passam por cima) ---
	var var_arte := a_varanda != null   # r32 (P14): a varanda da arte já traz o guarda-corpo
	_guarda(Vector3(-8.5, 0, -5.0), Vector3(-3.6, 0, -5.0), false, not var_arte)     # varanda, frente
	_guarda(Vector3(-8.5, 0, -5.0), Vector3(-8.5, 0, -3.0), false, not var_arte)     # varanda, oeste
	_guarda(Vector3(-3.6, 0, -5.0), Vector3(-3.6, 0, -3.0), false, not var_arte)     # varanda, leste
	# r32 (P13, arte r4): cerca de estacas com cabo na rampa (2 módulos de 2 m por lado, descendo 0,4 m cada)
	var rampa_arte := _arte("estacas_cabo_rampa") and _arte("estacas_cabo_1m")
	_guarda(Vector3(-2.0, 0, -3.0), Vector3(-2.0, -0.8, -7.0), false, not rampa_arte)  # carreira, oeste
	_guarda(Vector3(2.0, 0, -3.0), Vector3(2.0, -0.8, -7.0), false, not rampa_arte)    # carreira, leste
	_guarda(Vector3(-2.0, -0.8, -7.0), Vector3(2.0, -0.8, -7.0), false, not rampa_arte)  # pé da carreira (a vala fica além)
	if rampa_arte:
		for xc: float in [-2.0, 2.0]:
			for kk in 2:
				var er := _g("estacas_cabo_rampa", Vector3(xc, -0.4 * kk, -3.0 - 2.0 * kk))
				if er:
					er.rotation_degrees.y = 90.0   # o módulo corre em +X e desce; girado, desce para −Z
		for xp: float in [-2.0, -1.0, 0.0, 1.0]:
			_g("estacas_cabo_1m", Vector3(xp, -0.8, -7.0))   # o pé da carreira, em 4 fechos de 1 m
	if tem_cais:
		var cabo_arte := ResourceLoader.exists(DIR_PORTO + "estacas_cabo.glb")
		_guarda(Vector3(2.0, 0, -3.0), Vector3(18.0, 0, -3.0), true, not cabo_arte)   # estacas com cabo na borda do cais
		if cabo_arte:
			for xc: float in [4.0, 6.0, 8.0, 10.0, 12.0, 14.0, 16.0]:
				_g("estacas_cabo", Vector3(xc, 0, -2.88))
			_g("estaca_cabo_ponta", Vector3(17.0, 0, -2.88))
		_cerca(Vector3(18.0, 0, -3.0), Vector3(18.0, 0, 3.0))
		_cerca(Vector3(2.0, 0, 3.0), Vector3(11.0, 0, 3.0))     # cerca do cais para a rua (portão em x 11..13)
		_cerca(Vector3(13.0, 0, 3.0), Vector3(18.0, 0, 3.0))
		# caixotes de 0,40 m (x 6..11), uma falha só em x 8,5
		for k in 6:
			var x: float = [6.3, 7.0, 7.7, 9.3, 10.0, 10.7][k]
			if _g("caixote_marcado" if k % 2 == 0 else "caixote", Vector3(x, 0, -0.6)) != null:
				s.caixa_colisao(Vector3(0.6, 0.4, 0.6), Vector3(x, 0.2, -0.6))
			else:
				_caixa(Vector3(0.6, 0.4, 0.6), Vector3(x, 0.2, -0.6), Color("#7c5e44"))
				_caixa(Vector3(0.62, 0.05, 0.1), Vector3(x, 0.3, -0.29), COR_BREU, false)   # marca preta-breu
		var bpx := _g("banca_peixe", Vector3(4.5, 0, 2.4))   # r32 (P17): a banca da arte (a frente para o mar)
		if bpx:
			bpx.rotation_degrees.y = 180.0
			s.caixa_colisao(Vector3(3.0, 1.0, 1.0), Vector3(4.5, 0.5, 2.4))
		else:
			_caixa(Vector3(3.0, 1.0, 1.0), Vector3(4.5, 0.5, 2.4), Color("#9a8f78"))      # banca de peixe
		if _g("guindaste", Vector3(15.6, 0, -1.6)) != null:
			s.caixa_colisao(Vector3(1.6, 4.5, 1.6), Vector3(15.6, 2.25, -1.9))   # a colisão (e o obst) do greybox ficam
		else:
			_caixa(Vector3(1.6, 4.5, 1.6), Vector3(15.6, 2.25, -1.9), Color("#5a4632"))   # guindaste (parado)
		for kc in 3:   # cabeços de amarração entre as estacas da borda
			var cb := _g("cabeco", Vector3(5.0 + 4.0 * kc, 0, -2.45))
			if cb:
				cb.rotation_degrees.y = [20.0, -35.0, 160.0][kc]
				s.caixa_colisao(Vector3(0.55, 0.6, 0.5), Vector3(5.0 + 4.0 * kc, 0.3, -2.45))
		for pb: Vector3 in [Vector3(12.0, 0, 0.5), Vector3(12.8, 0, 0.9)]:
			if _g("barril_porto", pb):
				s.caixa_colisao(Vector3(0.7, 1.0, 0.7), pb + Vector3(0, 0.5, 0))
		var pc := _g("placa_carga", Vector3(3.0, 0, 0.7))
		var pc2 := _g("placa_carga", Vector3(16.9, 0, 0.7))
		if pc2:
			pc2.rotation_degrees.y = 180.0
		if pc:
			s.caixa_colisao(Vector3(0.3, 2.0, 0.3), Vector3(3.0, 1.0, 0.7))
			s.caixa_colisao(Vector3(0.3, 2.0, 0.3), Vector3(16.9, 1.0, 0.7))
		_sinal(Vector3(17.4, 0, -2.3), 1.2, 3.05)
		# r32 (P18): o trapiche além da ponta do cais e a coca fundeada ao lado (cenário; fora do alcance, sem colisão)
		var tr := _g("trapiche", Vector3(19.4, -0.006, -1.0))   # r37 (z-fighting): a tábua dele cobria a do cais no mesmo plano
		if tr:
			tr.rotation_degrees.y = 90.0
		# r32b (N1): a coca sai do nível até a arte entregar casco e mastro (só o convés lia como caixote boiando)
		# r32b (arte r5): a coca voltou como barco inteiro (casco, mastro de 9 m, vela ferrada); pivô no meio da popa,
		# y 0 = cais, quilha no patamar. Fica parada (na baixa assenta na lama). Cenário: a cerca de x 18 fecha o
		# acesso pelo cais e o convés (1,2 m) fica longe do trapiche, então não ganha colisão andável
		coca = _g("coca_conves", Vector3(20.6, 0, -4.5))
		if coca:
			coca.rotation_degrees.y = -90.0
			var berco := _g("coca_berco", Vector3(20.6, 0, -4.5))   # r38 (arte r6): os montes de lama e as escoras do casco
			if berco:
				berco.rotation_degrees.y = -90.0
		if not _cais_quente():
			_caixa(Vector3(3.2, 0.06, 1.4), Vector3(4.5, 2.2, 2.3), COR_CORDA, false)     # toldo
			_caixa(Vector3(3.0, 0.08, 0.08), Vector3(14.0, 1.9, 2.5), COR_CORDA, false)   # varal de redes
			_caixa(Vector3(0.1, 1.9, 0.1), Vector3(12.5, 0.95, 2.5), COR_VIGA)
			_caixa(Vector3(0.1, 1.9, 0.1), Vector3(15.5, 0.95, 2.5), COR_VIGA, false)
	else:
		_cerca(Vector3(-10.0, 0, 3.0), Vector3(-10.0, 0, 7.0))
	_cerca(Vector3(-10.0, 0, 7.0), Vector3(18.0, 0, 7.0))   # fundo da rua
	_cerca(Vector3(-10.0, 0, 3.0), Vector3(-10.0, 0, 7.0))
	_cerca(Vector3(18.0, 0, 3.0), Vector3(18.0, 0, 7.0))
	if not tem_cais:
		_cerca(Vector3(2.0, 0, 3.0), Vector3(2.0, 0, 7.0))   # no P a rua acaba no fim do armazém
	# r32 (P18): lampiões de poste na rua (pela frente do armazém)
	for xl: float in [-7.5, -1.5, 6.0, 14.0]:
		if not tem_cais and xl > 2.0:
			continue
		var lp := _g("lampiao_poste", Vector3(xl, 0, 6.6))
		if lp:
			lp.rotation_degrees.y = 180.0
			_poste_aceso(lp)
			s.caixa_colisao(Vector3(0.3, 2.4, 0.3), Vector3(xl, 1.2, 6.6))
	# o barril do roubo (o tesouro fica em cima dele, Sala.MODELOS["barril"]): barril de peixe na nave da carreira
	var bp: Vector3 = Sala.MODELOS["barril"][0]
	var brr := _g("barril_porto", bp)   # r32 (P12): o barril do roubo é o da arte (na altura de 0,9 m do tesouro)
	if brr:
		brr.scale = Vector3(0.9, 0.9 / 1.01, 0.9)
		s.caixa_colisao(Vector3(0.66, 0.9, 0.66), bp + Vector3(0, 0.45, 0))
	else:
		_caixa(Vector3(0.66, 0.9, 0.66), bp + Vector3(0, 0.45, 0), Color("#6a4a30"))
	# barris de vinho (perto do vinho derramado)
	# r29: a arte do lote 3 sugeria o canto norte (−9,3; −1,6…); lá moram a âncora da mesa e da gaveta, então
	# os barris ficam onde o greybox já tinha (e o obst) estava, perto do vinho derramado
	for z: float in [1.3, 2.3]:
		var br := _g("barril_porto", Vector3(-9.3, 0, z))
		if br:
			br.rotation_degrees.y = 40.0 * z
			s.caixa_colisao(Vector3(0.7, 1.0, 0.7), Vector3(-9.3, 0.5, z))
		else:
			_caixa(Vector3(0.7, 1.0, 0.7), Vector3(-9.3, 0.5, z), Color("#5a3424"))
	# o sinal de maré da varanda: curso baixo (0,9–1,9 m) para a bola aparecer no vão de carga nas duas marés
	_sinal(Vector3(-7.3, 0, -4.7), 0.9, 1.9)
	# --- o mar: baixio em patamar (y −1,0), canal fundo, vala do bote ---
	var py := float(mare.get("patamar_y", -1.0))
	var cz := float(mare.get("canal_z", -10.5))
	var vala: Array = mare.get("vala", [-0.6, -10.5, 0.6, -7.0])
	var vis_mar := _g("baixio", Vector3.ZERO) == null   # a arte do baixio (patamar, talude, canal e vala) no mundo
	_chao(Vector3(9.4, 0.2, -3.0 - cz), Vector3(-5.3, py - 0.1, (cz - 3.0) * 0.5), COR_LAMA, vis_mar)   # baixio oeste
	_chao(Vector3(29.4, 0.2, -3.0 - cz), Vector3(15.3, py - 0.1, (cz - 3.0) * 0.5), COR_LAMA, vis_mar)  # baixio leste
	_chao(Vector3(1.2, 0.2, 4.0), Vector3(0, py - 0.1, -5.0), COR_LAMA, vis_mar)                        # sob a carreira
	_chao(Vector3(80, 0.2, 50), Vector3(10, -2.9, cz - 25.0), COR_FUNDO, vis_mar)                        # fundo do canal
	_chao(Vector3(1.2, 0.2, float(vala[3]) - float(vala[1])), Vector3(0, -2.9, (float(vala[1]) + float(vala[3])) * 0.5), COR_FUNDO, vis_mar)
	# estacas com fita vermelha na beira do canal ("além das estacas, o mar leva sempre")
	var x := -10.0
	while x <= 30.0:
		var ef := _g("estacas_fita", Vector3(x, py, cz + 0.25))
		if ef != null:
			ef.rotation_degrees.y = float(int(x) * 37 % 360)
			_anel(Vector3(x, py, cz + 0.25), int(x))
		else:
			_caixa(Vector3(0.14, 1.6, 0.14), Vector3(x, -0.6, cz), Color("#3a3028"), false)
			_caixa(Vector3(0.16, 0.12, 0.16), Vector3(x, 0.05, cz), COR_BOIA, false)
		x += 2.0
	# plano d'água: raso (sobre o baixio) e fundo (o canal), cor chapada, sem sombra
	agua_rasa = _plano(Vector2(44, -3.0 - cz), Vector3(10, py, (cz - 3.0) * 0.5), COR_RASO)
	# r32 (D071): o mar vai até o horizonte em toda a volta (um plano de 300 m; o anel do horizonte tem raio 140)
	agua_funda = _plano(Vector2(300, 300), Vector3(10, py - 0.004, 0), COR_FUNDA)
	# D065: os quadros da arte (agua_mar/agua_raso + _b), recoloridos para o turquesa claro do verão (D066)
	_quadros_raso = _carregar(["agua_raso_0", "agua_raso_1", "agua_raso_2", "agua_raso_3"])
	_quadros_funda = _carregar(["agua_mar_0", "agua_mar_1", "agua_mar_2", "agua_mar_3"])
	_espuma_q = _carregar(["espuma_batida_0", "espuma_batida_1", "espuma_batida_2", "espuma_batida_3"])
	if _quadros_raso.is_empty():
		_quadros_raso = _quadros(["agua_raso", "agua_raso_b"], AGUA_RAMPA_RASO)
		_quadros_funda = _quadros(["agua_mar", "agua_mar_b"], AGUA_RAMPA_FUNDA)
	# r32 (D069): o raso usa a cor do oceano até a borda (sem a faixa mais clara/verde); o movimento fica
	_quadros_raso = _quadros_funda
	_vestir(agua_rasa, _quadros_raso, Vector2(44, -3.0 - cz) / 2.0)
	_vestir(agua_funda, _quadros_funda, Vector2(300, 300) / 2.0)
	agua_rasa.visible = false   # o mar grande cobre o raso com a mesma textura (dois planos iguais brigariam no z)
	agua_rasa.position.z = 0.0
	_terra_continua()
	_borda_pedras(py, cz)
	_orlas_areia(py, cz, vala)
	if not Jogo.lab.has("sem-vida"):
		vida = (load("res://scripts/local/porto_vida.gd") as GDScript).new()   # r37 (D078): gaivotas e golfinho
		vida.name = "vida_mar"
		vida.set_meta("sem_deco", true)
		vida.nivel = py
		s.add_child(vida)
	_fundo_arte()
	if _espuma_q.is_empty():
		_espuma_bordas(cz)
	else:
		_espuma_batida(cz)
	if _espuma_q.is_empty():   # sem a arte da espuma, 3 faixas lisas andando para a borda
		for k in 3:
			var e := _plano(Vector2(40, 0.25), Vector3(10, py + 0.01, cz + 2.0 * k), COR_ESPUMA)
			espumas.append(e)
	# --- régua de maré (2: canto da carreira e ponta leste do cais) e boia ---
	_regua(Vector3(2.45, 0, -2.75))
	if tem_cais:
		_regua(Vector3(17.6, 0, -2.75))
	else:
		_regua(Vector3(-8.9, 0, -5.3))
	boia = _g("boia_sino", Vector3(-3.0, py - 0.27, -9.5))
	if boia == null:
		boia = _malha(Vector3(0.5, 0.9, 0.5), COR_BOIA)
		s.add_child(boia)
		boia.position = Vector3(-3.0, py + 0.3, -9.5)
	boia.name = "boia"
	# --- caldeira de breu com tripé (sempre acesa) ---
	var cb: Vector3 = s.boca
	var cy := Cenario.chao_y(cen, cb.x, cb.z)
	caldeira = _g("caldeira_breu", Vector3(cb.x, cy, cb.z))
	if caldeira != null:
		# a arte é maior que o conceito (1,23 × 2,21 × 1,09): a boca sobe para o nó "boca"; a colisão é a caixa de 0,9
		var nb := caldeira.find_child("boca", true, false) as Node3D
		if nb:
			s.boca = nb.global_position if nb.is_inside_tree() else Vector3(cb.x, cy + 1.13, cb.z)
			cb = s.boca
		s.caixa_colisao(Vector3(0.9, 1.0, 0.9), Vector3(cb.x, cy + 0.5, cb.z))
		_emissivo(caldeira.find_child("brasa_viva", true, false), 1.4, Color(1.0, 0.45, 0.15))   # o foco único do Porto (r32b: 3,5 estourava em branco)
	else:
		_caixa(Vector3(0.9, cb.y - cy - 0.1, 0.9), Vector3(cb.x, (cb.y + cy - 0.1) * 0.5, cb.z), Color("#3c3430"))
	var br := _malha(Vector3(0.6, 0.12, 0.6), Color(1.0, 0.45, 0.12))
	brasa_mat = br.material_override
	brasa_mat.emission_enabled = true
	brasa_mat.emission = Color(1.0, 0.45, 0.12)
	brasa_mat.emission_energy_multiplier = 2.0
	br.name = "brasa_breu"
	br.visible = caldeira == null
	s.add_child(br)
	br.position = cb + Vector3(0, -0.02, 0)
	# r32 (D073): chama animada embaixo do tacho e fumaça em baforadas (a caixa translúcida "não se entendia")
	chama = Chama.new()
	chama.name = "chama_caldeira"
	s.add_child(chama)
	chama.position = Vector3(cb.x, cy + 0.12, cb.z)
	# r32 (arte r4): a base da chama no nó "brasa" (0,68 m acima do pé); a fumaça sai do nó "fumaca"
	var nbr := caldeira.find_child("brasa", true, false) as Node3D if caldeira else null
	var nfu := caldeira.find_child("fumaca", true, false) as Node3D if caldeira else null
	var bv := caldeira.find_child("brasa_viva", true, false) as Node3D if caldeira else null
	if nbr:
		# r32b: base no nó "brasa" e chama mais larga que o tacho (1,1 m): as línguas lambem os lados do tacho
		# (com 0,5 m o tacho escondia a chama inteira e só a ponta saía pela boca)
		chama.global_position = nbr.global_position + Vector3(0, 0.01, 0)
		chama.largura = 1.5   # r37 (D075): "reduza a chama do caldeirão" (era 2,2)
		chama.altura = 0.65
	elif bv:
		chama.global_position = bv.global_position + Vector3(0, 0.02, 0)
	if nfu:
		chama.fumaca_base = nfu.global_position.y - chama.global_position.y
	chama.fumaca_ligada = true
	var luz := OmniLight3D.new()
	luz.light_color = Color(1.0, 0.55, 0.2)
	luz.light_energy = 1.2
	luz.omni_range = 4.0
	luz.position = cb + Vector3(0, 0.5, 0)
	s.add_child(luz)
	s.fogo = luz
	# --- pontos de devolução (quadrado de corda vermelho, 1,2 m) ---
	for d: Array in cen.get("devolucao", []):
		var dp := Vector3(float(d[0]), Cenario.chao_y(cen, float(d[0]), float(d[1])) + 0.01, float(d[1]))
		if _g("ponto_devolucao", dp - Vector3(0, 0.01, 0)) != null:
			continue
		_caixa(Vector3(1.2, 0.02, 0.08), dp + Vector3(0, 0, -0.56), COR_BOIA, false)
		_caixa(Vector3(1.2, 0.02, 0.08), dp + Vector3(0, 0, 0.56), COR_BOIA, false)
		_caixa(Vector3(0.08, 0.02, 1.2), dp + Vector3(-0.56, 0, 0), COR_BOIA, false)
		_caixa(Vector3(0.08, 0.02, 1.2), dp + Vector3(0.56, 0, 0), COR_BOIA, false)
	# --- luz de tarde nublada: um lampião âmbar no armazém (a 2ª omni é o breu) ---
	var lamp := OmniLight3D.new()
	lamp.light_color = Color(1.0, 0.78, 0.5)
	lamp.light_energy = 1.3
	lamp.omni_range = 7.0
	lamp.position = Vector3(-6.0, 2.6, 0.0)
	s.add_child(lamp)
	var sol := DirectionalLight3D.new()
	sol.light_color = Color(1.0, 0.97, 0.9)
	sol.light_energy = 1.05
	sol.shadow_enabled = not Jogo.lab.has("sem-sombra")
	sol.directional_shadow_max_distance = 40.0   # r28: o mapa do Porto é aberto; a sombra só perto (custo no Web)
	sol.rotation_degrees = Vector3(-68, 150, 0)   # D066: sol alto de verão, sombras curtas
	s.add_child(sol)
	# --- anel de mundo mínimo: 2 ilhas e o farol no horizonte (o céu de meio-dia da arte já traz ilhas e farol) ---
	if ResourceLoader.exists(DIR_PORTO + "fundo/ceu_porto.png"):
		_horizonte()
		return
	_caixa(Vector3(22, 3, 6), Vector3(-30, -1.0, -70), Color("#3c4a46"), false)
	_caixa(Vector3(14, 2, 5), Vector3(35, -1.4, -80), Color("#3a4644"), false)
	_caixa(Vector3(1.2, 7, 1.2), Vector3(38, 2.5, -78), Color("#d8d0ba"), false)
	var fa := _malha(Vector3(1.6, 1.2, 1.6), Color(1.0, 0.9, 0.6))
	farol_mat = fa.material_override
	farol_mat.emission_enabled = true
	farol_mat.emission = Color(1.0, 0.9, 0.6)
	s.add_child(fa)
	fa.position = Vector3(38, 6.6, -78)


## Grade emperrada da varanda (M): o dano dela fecha o vão; consertada, o vão abre (o dano some da colisão).
func abrir_grade(dn: Node3D) -> void:
	if dn is CollisionObject3D:
		(dn as CollisionObject3D).collision_layer = 0
	if dn.has_meta("conserto_arte"):
		return   # a arte basculante troca de estado sozinha (estado_consertado: vira toldo)
	var tw := dn.create_tween()
	tw.tween_property(dn, "position", dn.position + Vector3(0, 2.3, 0), 0.6)


## Uma vez por quadro: nível da água, espuma, régua, boia, fumaça do breu, farol.
func passo(t: float, nivel: float, cheia: bool, frac_fase: float) -> void:
	# D065: ondas leves. O nível da maré + uma ondulação de 3 cm em 4 passos (sem interpolação suave); os 2 quadros
	# da textura trocam a cada 0,6 s e a textura anda 1 texel a cada passo (o movimento fica nos pixels)
	var passo_onda := int(t / 0.6)
	var bob: float = [0.0, 0.015, 0.03, 0.015][passo_onda % 4]
	agua_rasa.position.y = nivel + bob
	agua_funda.position.y = nivel + bob
	if vida:
		vida.set("nivel", nivel)
	if coca:
		coca.position.y = 0.0
	for sg: Dictionary in sinais:   # r29: a bola sobe na cheia e desce na baixa (corre ~1,5 s depois da virada)
		var bola: Node3D = sg["bola"]
		var alvo: Vector3 = sg["alto"] if cheia else sg["baixo"]
		bola.position = bola.position.move_toward(alvo, float(sg["vel"]) * 0.016)
	if Jogo.lab.has("sem-ondas"):
		return   # lab r28: mede o tempo de quadro sem a animação da água e da espuma
	var quadro := int(t / 0.3)   # LEIA-ME da arte: 0,30 s por quadro; as marolas andam nos quadros, a UV fica parada
	for par: Array in [[agua_rasa, _quadros_raso], [agua_funda, _quadros_funda]]:
		var q: Array = par[1]
		if not q.is_empty():
			var m: StandardMaterial3D = (par[0] as MeshInstance3D).material_override
			m.albedo_texture = q[quadro % q.size()]
	for b: Dictionary in _batidas:
		# r32 (D070): a fita deitada segue o nível; os quadros trocam devagar e a franja respira com a onda
		var mi2: MeshInstance3D = b["no"]
		mi2.visible = bool(b["canal"]) != cheia
		mi2.position.y = nivel + bob + 0.015 + 0.0015 * float(b.get("k", 0))   # r37: duas fitas que se cruzam no canto não brigam
		var qb: Array = b["quadros"]
		var mb: StandardMaterial3D = b["mat"]
		if bool(b.get("arte", false)):
			mb.albedo_texture = qb[quadro % qb.size()]   # r32 (arte r4): no passo da água (0 chega, 1 estoura, 2 espalha, 3 some)
			continue
		var fq := int(t / 0.6 + float(b["fase"])) % qb.size()
		mb.albedo_texture = qb[fq]
		var onda := 0.5 + 0.5 * sin(t * TAU / 2.4 + float(b["fase"]))
		mb.alpha_scissor_threshold = lerpf(0.45, 0.55, onda)
		mb.uv1_offset.x = float(int(t / 0.6)) * 0.03
	# r37 (D075): a língua de água na beira da areia aparece com a água na altura do patamar; o anel do casco
	# segue o nível
	var py_o := float((s.cen.get("mare", {}) as Dictionary).get("patamar_y", -1.0))
	var onda_o := 0.5 + 0.5 * sin(t * TAU / 2.4)
	for o: Dictionary in _orlas:
		var mo: MeshInstance3D = o["no"]
		if bool(o.get("casco", false)):
			mo.position.y = nivel + bob + 0.014
			mo.visible = nivel > py_o - 0.6
		elif bool(o.get("pe", false)):
			mo.position.y = nivel + bob + 0.012
			mo.visible = nivel < py_o - 0.03
		else:
			mo.visible = nivel < py_o + 0.04   # na baixa inteira: a beira da areia fica molhada e com a língua de espuma
			mo.position.y = py_o + 0.008
		(o["mat"] as ShaderMaterial).set_shader_parameter("forca", onda_o)
	for an: Dictionary in _aneis:
		var ma: MeshInstance3D = an["no"]
		ma.position.y = nivel + bob + 0.012
		(an["mat"] as StandardMaterial3D).albedo_texture = _anel_q[(quadro + int(an["fase"])) % _anel_q.size()]
	# espuma na batida: a faixa segue a linha d'água; pulsa quando a onda chega (4 passos por onda de 2,4 s)
	var fase_onda := int(t / 0.6) % 4
	var forca: float = [0.25, 0.9, 1.0, 0.45][fase_onda]
	for f: Dictionary in _faixas:
		var mi: MeshInstance3D = f["no"]
		var na_borda: bool = bool(f["canal"]) != cheia   # cheia: bate nas bordas; baixa: bate na beira do canal
		mi.visible = na_borda
		mi.position.y = nivel + bob + 0.012
		mi.scale = Vector3(1, 1, 0.6 + 0.6 * forca)
	for f2: Dictionary in _faixas:
		(f2["mat"] as StandardMaterial3D).albedo_color.a = forca
	var cz := float((s.cen.get("mare", {}) as Dictionary).get("canal_z", -10.5))
	for k in espumas.size():
		var e: MeshInstance3D = espumas[k]
		var f := fposmod(t * 0.12 + k / 3.0, 1.0)
		# cheia: as faixas andam para a borda e somem; baixa: ficam na beira do canal
		e.position = Vector3(10, nivel + 0.01, lerpf(cz + 0.5, -3.3, f) if cheia else cz - 0.3 - 0.6 * k)
		e.visible = cheia or k == 0
	for r: Dictionary in reguas:
		var m: Node3D = r["marca"]
		if bool(r.get("arte", false)):
			# a arte: o cursor marca o nível (y = nível + 1,0 sobre o pé da régua); a faixa "limiar" é o patamar.
			# A distância do cursor à faixa encolhe até a virada. No aviso de 3 s, o cursor pisca.
			m.global_position.y = float(r["base_y"]) + nivel + 1.0
			m.visible = not (frac_fase > 0.85 and int(t * 4.0) % 2 == 0)
		else:
			m.position.y = lerpf(float(r["y0"]), float(r["y1"]), frac_fase)
			(m.material_override as StandardMaterial3D).albedo_color = COR_BOIA if frac_fase > 0.85 and int(t * 4.0) % 2 == 0 else Color("#111111")
	if cheia:
		boia.position.y = nivel - 0.27
		boia.rotation_degrees.z = 0.0
	else:
		boia.position.y = -0.58
		boia.rotation_degrees.z = 74.0   # deitada na lama
	if caldeira:
		var viva := caldeira.find_child("brasa_viva", true, false) as Node3D
		var abaf := caldeira.find_child("brasa_abafada", true, false) as Node3D
		if viva:
			viva.visible = not cheia
		if abaf:
			abaf.visible = cheia
	# a cheia abafa: chama baixa e fumaça branca de vapor; a baixa: chama alta e fumaça escura de breu
	chama.intensidade = 0.45 if cheia else 1.0
	chama.chama_ligada = not cheia   # r32 (arte r4): na cheia (brasa abafada) só a brasa
	chama.cor_fumaca = Color(0.88, 0.88, 0.86, 0.5) if cheia else Color(0.36, 0.33, 0.31, 0.6)
	brasa_mat.emission_energy_multiplier = 0.8 if cheia else 2.2
	if farol_mat:
		farol_mat.emission_energy_multiplier = 3.0 if int(t * 0.8) % 2 == 0 else 0.3


# ---------- água (D065) ----------
## Os quadros da arte, recoloridos pela ordem de valor numa rampa (o mais escuro vira a ponta escura da rampa).
func _quadros(nomes: Array, rampa: Array) -> Array:
	var out: Array = []
	for n: String in nomes:
		var cam: String = DIR_AGUA + n + ".png"
		if not ResourceLoader.exists(cam):
			continue
		var img: Image = (load(cam) as Texture2D).get_image()
		if img == null:
			continue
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
			mapa[ordem[i]] = (rampa[0] as Color).lerp(rampa[1], float(i) / maxf(1.0, ordem.size() - 1.0))
		for y in img.get_height():
			for x in img.get_width():
				img.set_pixel(x, y, mapa[img.get_pixel(x, y).to_html(false)])
		if Jogo.vis.has("mip"):
			img.generate_mipmaps()   # r39e (?mip): de longe o pixel branco piscava; com mipmap ele faz média
		out.append(ImageTexture.create_from_image(img))
	return out


func _vestir(mi: MeshInstance3D, quadros: Array, repete: Vector2) -> void:
	if quadros.is_empty():
		return
	var m: StandardMaterial3D = mi.material_override
	m.albedo_color = Color.WHITE
	m.albedo_texture = quadros[0]
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
	m.texture_repeat = true
	m.uv1_scale = Vector3(repete.x, repete.y, 1)


## Faixas de espuma onde a água encosta: borda do armazém, da varanda, da carreira, do cais (M) e a beira do canal.
func _espuma_bordas(cz: float) -> void:
	var cam := DIR_AGUA + "espuma_faixa.png"
	_mat_faixa = StandardMaterial3D.new()
	_mat_faixa.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_mat_faixa.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_mat_faixa.albedo_color = Color(1, 1, 1, 1)
	if ResourceLoader.exists(cam):
		_mat_faixa.albedo_texture = load(cam)
		_mat_faixa.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		_mat_faixa.texture_repeat = true
	else:
		_mat_faixa.albedo_color = COR_ESPUMA
	var bordas: Array = [
		[Vector3(-10.0, 0, -3.25), Vector3(-8.5, 0, -3.25), false],
		[Vector3(-8.5, 0, -5.25), Vector3(-3.6, 0, -5.25), false],
		[Vector3(-3.6, 0, -3.25), Vector3(-2.0, 0, -3.25), false],
		[Vector3(-8.75, 0, -5.0), Vector3(-8.75, 0, -3.0), false],
		[Vector3(-3.35, 0, -5.0), Vector3(-3.35, 0, -3.0), false],
		[Vector3(-2.25, 0, -3.0), Vector3(-2.25, 0, -7.0), false],
		[Vector3(2.25, 0, -3.0), Vector3(2.25, 0, -7.0), false],
		[Vector3(-10.0, 0, cz + 0.2), Vector3(30.0, 0, cz + 0.2), true],
	]
	if tem_cais:
		bordas.append([Vector3(2.0, 0, -3.25), Vector3(18.0, 0, -3.25), false])
	for b: Array in bordas:
		var a: Vector3 = b[0]
		var c: Vector3 = b[1]
		var comp := Vector2(c.x - a.x, c.z - a.z).length()
		var mi := MeshInstance3D.new()
		var pm := PlaneMesh.new()
		pm.size = Vector2(comp, 0.4)
		mi.mesh = pm
		var m := _mat_faixa.duplicate() as StandardMaterial3D
		m.uv1_scale = Vector3(comp / 2.0, 1, 1)
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.position = Vector3((a.x + c.x) * 0.5, -1.0, (a.z + c.z) * 0.5)
		mi.rotation_degrees.y = rad_to_deg(atan2(c.x - a.x, c.z - a.z)) - 90.0
		s.add_child(mi)
		_faixas.append({"no": mi, "canal": b[2], "mat": m})


# ---------- arte do lote 2 (r28): armazém e o quente do cais ----------
func _armazem_arte() -> void:
	if not ResourceLoader.exists(DIR_PORTO + "parede_2x3.glb"):
		return
	# paredes na frente das caixas do greybox (a face da arte fica 14 cm para dentro; a caixa só aparece nos vãos)
	for p: Array in [["parede_2x3", Vector3(-9.5, 0, -3.0), 0.0], ["parede_2x3", Vector3(-2.8, 0, -3.0), 0.0],
			["parede_janela_2x3", Vector3(-9.0, 0, 3.0), 180.0],
			["parede_janela_2x3", Vector3(-3.0, 0, 3.0), 180.0],
			# r32c (P04 no P): a quina sudeste é o que se vê da ponta da rua no P (pano liso de 4–6 m): janela + maresia
			["parede_2x3" if tem_cais else "parede_janela_2x3", Vector3(-1.0, 0, 3.0), 180.0],
			["parede_2x3" if tem_cais or not _arte("parede_2x3_maresia") else "parede_2x3_maresia", Vector3(1.0, 0, 3.0), 180.0],
			["parede_2x3", Vector3(-10.0, 0, -2.0), 90.0], ["parede_janela_2x3", Vector3(-10.0, 0, 0.0), 90.0],
			["parede_2x3", Vector3(-10.0, 0, 2.0), 90.0]]:
		var n := _g(str(p[0]), p[1])
		if n:
			n.rotation_degrees.y = float(p[2])
			if p.size() > 3:
				n.scale.x = float(p[3])
	# r32 (P01, arte r4): a porta do carrinho é um módulo só de 4 m (x −8..−4), as folhas abertas para a rua
	var car := _g("parede_carroca_4x3", Vector3(-6.0, 0, 3.0))
	if car:
		car.rotation_degrees.y = 180.0
	else:
		for p2: Array in [["parede_portao_2x3", -6.0, 1.0], ["parede_2x3", -7.5, 0.5], ["parede_2x3", -4.5, 0.5]]:
			var n4 := _g(str(p2[0]), Vector3(float(p2[1]), 0, 3.0))
			if n4:
				n4.rotation_degrees.y = 180.0
				n4.scale.x = float(p2[2])
	var leste := [Vector3(2.0, 0, 2.0)] if tem_cais else [Vector3(2.0, 0, -2.0), Vector3(2.0, 0, 0.0), Vector3(2.0, 0, 2.0)]
	for pl: Vector3 in leste:
		var n2 := _g("parede_2x3", pl)
		if n2:
			n2.rotation_degrees.y = -90.0
	# r32b (P04, arte r5): a face de fora da parede leste (era pano liso). Módulos virados para fora (+X), 2 cm além
	# da face, alternando maresia, lisa e janela (1 a cada 3–4); no M o vão do cais (z −3..−0,7) fica livre
	if _arte("parede_2x3_maresia"):
		var fora: Array = [[2.0, "parede_2x3_maresia"]] if tem_cais else [[-2.0, "parede_2x3_maresia"], [0.0, "parede_janela_2x3"], [2.0, "parede_2x3_maresia"]]
		if tem_cais:
			fora.append([0.15, "parede_2x3"])
		for f: Array in fora:
			var nf := _g(str(f[1]), Vector3(2.3, 0, float(f[0])))
			if nf:
				nf.rotation_degrees.y = 90.0
				if float(f[0]) == 0.15:
					nf.scale.x = 0.85
	if tem_cais:
		# r32 (P05, arte r4): o trecho z −0,7..1,0 (entre o vão do cais e a parede de z 2): 1 m + 0,7 m de meia parede
		for pz: Array in [[-0.2, 1.0], [0.65, 0.7]]:
			var n3 := _g("parede_1x3", Vector3(2.0, 0, float(pz[0])))
			if n3 == null:
				n3 = _g("parede_2x3", Vector3(2.0, 0, 0.15)) if float(pz[0]) < 0.0 else null
				if n3:
					n3.scale.x = 0.85
			if n3:
				n3.rotation_degrees.y = -90.0
				n3.scale.x = float(pz[1]) if n3.name.contains("1x3") else n3.scale.x
				if float(pz[0]) > 0.0:
					n3.position.x -= 0.004   # r37 (z-fighting): o pedaço de 0,7 m cobre 10 cm dos vizinhos no mesmo plano
	var x := -9.0
	while x <= 1.01:
		for r: float in [0.0, 180.0]:
			var t := _g("telhado_agua", Vector3(x, 3.0, 0.0))
			if t:
				t.rotation_degrees.y = r
		x += 2.0
	# r32 (P06/P07, D073, arte r4): tesouras em x −10, −6 e 2 (em x −2 a viga dos pilares), e a empena fecha o
	# triângulo das pontas (o "quadrado com shader" era a caixa da parede vista pelo vão do telhado)
	for xt: float in ([-10.0, -6.0, 2.0] if _arte("empena") else [-6.0, -2.0]):
		_g("tesoura", Vector3(xt, 3.0, 0.0))
	for xe: float in [-10.0, 2.0]:
		_g("empena", Vector3(xe, 3.0, 0.0))


## Lona, pilhas de caixotes, rolos de corda e o varal de rede (o quente do cais na altura do olho).
func _cais_quente() -> bool:
	if not ResourceLoader.exists(DIR_PORTO + "toldo_lona.glb"):
		return false
	_g("estrado_carga", Vector3(9.0, 0, 0.3))
	if _g("toldo_lona", Vector3(9.0, 0, 0.2)):
		# r32b (N8): de cima de um caixote a câmera entrava na lona; uma laje só para o jogador (camada 16) na
		# altura da lona impede subir nos caixotes debaixo dela (os restos jogados continuam passando)
		var tl: StaticBody3D = s.caixa_colisao(Vector3(4.1, 0.5, 2.7), Vector3(9.0, 2.2, 0.42))
		tl.collision_layer = 16
	for p: Vector3 in [Vector3(12.6, 0, -1.3), Vector3(5.2, 0, 0.5)]:
		if _g("pilha_caixotes", p):
			s.caixa_colisao(Vector3(2.1, 0.88, 0.81), p + Vector3(0, 0.44, 0))
	for p2: Vector3 in [Vector3(5.6, 0, -2.1), Vector3(11.4, 0, 0.6)]:
		if _g("rolo_corda", p2):
			s.caixa_colisao(Vector3(1.0, 0.3, 0.76), p2 + Vector3(0, 0.15, 0))
	var vr := _g("varal_rede", Vector3(14.6, 0, 0.7))
	if vr:
		_recorte(vr)   # a rede é recorte de alpha: garante alpha scissor (o import pode vir como blend)
	return true


## Materiais com alpha viram alpha scissor (pixel art: 0 ou 255).
func _recorte(n: Node) -> void:
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
		var m3 := mi as MeshInstance3D
		if m3.mesh == null:
			continue
		for i in m3.mesh.get_surface_count():
			var mat := m3.mesh.surface_get_material(i)
			if mat is StandardMaterial3D and (mat as StandardMaterial3D).transparency != BaseMaterial3D.TRANSPARENCY_DISABLED:
				var c := (mat as StandardMaterial3D).duplicate() as StandardMaterial3D
				c.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
				c.alpha_scissor_threshold = 0.5
				c.cull_mode = BaseMaterial3D.CULL_DISABLED
				m3.set_surface_override_material(i, c)


## Emissivo forte na própria textura (a brasa viva da caldeira).
func _emissivo(n: Node, energia: float, cor := Color(1, 1, 1)) -> void:
	if n == null:
		return
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false) + ([n] if n is MeshInstance3D else []):
		var m3 := mi as MeshInstance3D
		if m3.mesh == null:
			continue
		for i in m3.mesh.get_surface_count():
			var mat := m3.mesh.surface_get_material(i)
			if mat is StandardMaterial3D:
				var c := (mat as StandardMaterial3D).duplicate() as StandardMaterial3D
				c.emission_enabled = true
				c.emission = cor
				c.emission_texture = c.albedo_texture
				c.emission_energy_multiplier = energia
				m3.set_surface_override_material(i, c)


# ---------- arte do lote 1 (r28) ----------
const DIR_PORTO := "res://assets/modelos/porto/"
const LOTE3 := ["piso_tabua_2x2", "calcada_2x2", "guindaste", "cabeco", "barril_porto", "placa_carga", "mastro_sinal"]


## Instancia a peça da arte, se existir (e a arte ligada); senão null (o greybox fica).
## r37 (D075, "z-fighting nos portais de madeira"): ombreira, padieira, batente, moldura e poste da arte têm as
## faces de frente e de trás no mesmo plano da parede (a auditoria achou ombreira × pano, padieira × pano e
## poste do vão de carga × pano a 0 mm). A peça engrossa 8 mm em Z (4 mm para cada lado) e fica na frente.
const PORTAL_PECAS := ["ombreira", "padieira", "batente", "moldura", "poste", "verga", "frechal"]


func _engrossar_portal(raiz: Node3D) -> void:
	for c: Node in raiz.find_children("*", "MeshInstance3D", true, false):
		var mi := c as MeshInstance3D
		var nm := str(mi.name)
		var eh := false
		for pp: String in PORTAL_PECAS:
			if nm.begins_with(pp):
				eh = true
				break
		if not eh or mi.mesh == null:
			continue
		var sc := mi.global_transform.basis.get_scale() if mi.is_inside_tree() else Vector3.ZERO
		var esp := mi.get_aabb().size.z * absf(sc.z)
		var lar := mi.get_aabb().size.x * absf(sc.x)
		if esp <= 0.0 or lar <= 0.0:
			continue
		mi.scale.z *= (esp + 0.008) / esp
		if lar < 0.5:
			mi.scale.x *= (lar + 0.008) / lar   # poste e ombreira: o lado também encosta na ponta do pano


func _g(nome: String, pos: Vector3) -> Node3D:
	var cam := DIR_PORTO + nome + ".glb"
	if not bool(Feel.FEEL.get("arte_noct", false)) or not ResourceLoader.exists(cam):
		return null
	if Jogo.lab.has("sem-lote3") and nome in LOTE3:
		return null   # lab r29: o "antes" do lote 3 na mesma câmera
	var n: Node3D = s._glb(cam)
	if n == null:
		return null
	n.name = "porto_" + nome
	s.add_child(n)
	n.position = pos
	_engrossar_portal(n)
	if nome == "parede_2x3_maresia":
		_dessaturar(n, 0.8)   # r35: 0,8 (com a regravação da arte, 0,55 deixava o limo cinza); r32c: o limo verde gritava no sol (a arte ofereceu regravar; aqui é no material)
	return n


## r29 (lote 3): módulos 2 × 2 de piso nas posições dadas; gira "giro" graus em módulos alternados
## (quebra a fila). Devolve false se a peça não existe (a caixa do greybox fica).
func _ladrilhos(nome: String, xs: Array, zs: Array, giro: float) -> bool:
	if not bool(Feel.FEEL.get("arte_noct", false)) or not ResourceLoader.exists(DIR_PORTO + nome + ".glb") or (Jogo.lab.has("sem-lote3") and nome in LOTE3):
		return false
	var k := 0
	for z: float in zs:
		for x: float in xs:
			var n := _g(nome, Vector3(x, 0, z))
			if n and k % 2 == 1:
				n.rotation_degrees.y = giro
			k += 1
		k += 1   # a fila seguinte começa desencontrada
	return true


## r29 (lote 3): mastro de sinal de maré. O grupo "bola" corre entre y0 e y1 (m) pelo nó "alto"/"baixo" da peça.
func _sinal(p: Vector3, y0: float, y1: float) -> void:
	var m := _g("mastro_sinal", p)
	if m == null:
		return
	var bola := m.find_child("bola", true, false) as Node3D
	var alto := m.find_child("alto", true, false) as Node3D
	if bola == null or alto == null:
		return
	var esc := alto.position.y / 3.05   # a peça vem em unidades de pixel (escala no nó raiz)
	var a := Vector3(alto.position.x, y1 * esc, alto.position.z)
	var b := Vector3(alto.position.x, y0 * esc, alto.position.z)
	bola.position = a
	s.caixa_colisao(Vector3(0.3, 3.0, 0.3), p + Vector3(0, 1.5, 0))
	sinais.append({"bola": bola, "alto": a, "baixo": b, "vel": (y1 - y0) * esc / 1.5})


## Chão: colisão sempre; a caixa visível só sem arte.
func _chao(tam: Vector3, pos: Vector3, cor: Color, visivel: bool) -> void:
	if visivel:
		_caixa(tam, pos, cor)
	else:
		s.caixa_colisao(tam, pos)


func _carregar(nomes: Array) -> Array:
	var out: Array = []
	for n: String in nomes:
		var cam: String = DIR_AGUA + n + ".png"
		if ResourceLoader.exists(cam):
			out.append(load(cam))
		else:
			var img := Image.load_from_file(ProjectSettings.globalize_path(cam)) if FileAccess.file_exists(cam) else null
			if img != null:
				if Jogo.vis.has("mip"):
					img.generate_mipmaps()   # r39e (?mip): de longe o pixel branco piscava; com mipmap ele faz média
				out.append(ImageTexture.create_from_image(img))
	return out if out.size() == nomes.size() else []


## r32 (D070): espuma como FITA contínua deitada na água, seguindo cada linha d'água (borda da varanda, do armazém,
## da carreira, do cais e a beira do canal), com recorte de alpha irregular (franja de ruído, sem degrau de 2 m).
## Antes eram quads em pé de 2 m, cada um piscando no seu tempo: liam como blocos ("Minecraft").
func _espuma_batida(cz: float) -> void:
	# [início xz, fim xz, normal para fora (onde está a água), canal?]
	var linhas: Array = [
		[Vector2(-10.0, -3.0), Vector2(-8.5, -3.0), Vector2(0, -1), false], [Vector2(-3.6, -3.0), Vector2(-2.0, -3.0), Vector2(0, -1), false],
		[Vector2(-8.5, -5.0), Vector2(-3.6, -5.0), Vector2(0, -1), false],
		[Vector2(-8.5, -3.0), Vector2(-8.5, -5.0), Vector2(-1, 0), false], [Vector2(-3.6, -3.0), Vector2(-3.6, -5.0), Vector2(1, 0), false],
		[Vector2(-2.0, -3.0), Vector2(-2.0, -7.0), Vector2(-1, 0), false], [Vector2(2.0, -3.0), Vector2(2.0, -7.0), Vector2(1, 0), false],
		[Vector2(-10.0, cz), Vector2(30.0, cz), Vector2(0, -1), true],
	]
	if tem_cais:
		linhas.append([Vector2(2.0, -3.0), Vector2(18.0, -3.0), Vector2(0, -1), false])
		linhas.append([Vector2(18.0, -3.0), Vector2(18.0, 3.0), Vector2(1, 0), false])
	# r32 (arte r4): espuma_borda_0..3 (128 x 24 px = 4 x 0,75 m, v = 0 encosta na borda); sem ela, a fita gerada
	var quadros := _carregar(["espuma_borda_0", "espuma_borda_1", "espuma_borda_2", "espuma_borda_3"])
	var arte := not quadros.is_empty()
	if not arte:
		quadros = _fita_quadros()
	var larg := 0.75 if arte else 0.8
	for l: Array in linhas:
		var a: Vector2 = l[0]
		var b: Vector2 = l[1]
		var nn: Vector2 = l[2]
		var comp := a.distance_to(b)
		var mi := MeshInstance3D.new()
		var pm := PlaneMesh.new()
		pm.size = Vector2(comp, larg)
		mi.mesh = pm
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		m.alpha_scissor_threshold = 0.5
		if arte:
			# r32b (arte r5): traço fino, discreto: alfa 0,65 por cima da água (mistura, sem sombra)
			m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			m.albedo_color = Color(1, 1, 1, 0.65)
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		m.texture_repeat = true
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
		m.uv1_scale = Vector3(comp / (4.0 if arte else 3.0), 1, 1)
		m.albedo_texture = quadros[0]
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var meio := (a + b) * 0.5 + nn * larg * 0.5
		mi.position = Vector3(meio.x, 0, meio.y)
		var dir := (b - a).normalized()
		# o eixo X do plano corre ao longo da linha; o V (franja) cresce para a água (−Z local = longe da borda)
		mi.rotation.y = atan2(-dir.y, dir.x)
		if Vector2(0, 1).rotated(-mi.rotation.y).dot(nn) < 0.0:
			mi.scale = Vector3(1, 1, -1)
		s.add_child(mi)
		_batidas.append({"no": mi, "mat": m, "canal": l[3], "quadros": quadros, "fase": a.x * 0.37 + a.y * 0.11, "arte": arte, "k": _batidas.size() % 4})


## 4 quadros da fita (128 x 16 px): a borda colada na madeira é cheia; a franja para o mar é ruído (sem degrau).
func _fita_quadros() -> Array:
	var out: Array = []
	for k in 4:
		var img := Image.create(128, 16, false, Image.FORMAT_RGBA8)
		var rng := RandomNumberGenerator.new()
		rng.seed = 4040 + k
		var fase := k * 0.9
		for x in 128:
			var u := float(x) / 128.0 * TAU
			var prof := 7.0 + 2.5 * sin(u * 3.0 + fase) + 1.5 * sin(u * 7.0 - fase * 1.3) + rng.randf_range(-1.0, 1.0)
			for y in 16:
				var dentro := float(y) < prof
				var ilha := float(y) < prof + 4.0 and rng.randf() < 0.18 * (1.0 - float(y) / 16.0)
				if dentro or ilha:
					var c := Color("#f4f1e6") if dentro and float(y) < prof - 1.5 else Color("#d9e8ec")
					img.set_pixel(x, y, c)
		if Jogo.vis.has("mip"):
			img.generate_mipmaps()   # r39e (?mip): de longe o pixel branco piscava; com mipmap ele faz média
		out.append(ImageTexture.create_from_image(img))
	return out


## r32 (D071): o lado de terra ganha chão contínuo até o horizonte (calçada da arte, ou terra chapada), com uma
## "saia" vertical onde a terra encontra o mar, para não se ver o vão por baixo. Os encaixes para o fundo da arte
## (morro, casario em cartão, ilhazinha) ficam no nó "fundo_encaixes".
func _terra_continua() -> void:
	var tex: Texture2D = null
	var cal: Node3D = s._glb(DIR_PORTO + "calcada_2x2.glb") if ResourceLoader.exists(DIR_PORTO + "calcada_2x2.glb") else null
	if cal:
		for c: Node in cal.find_children("*", "MeshInstance3D", true, false):
			var mm := (c as MeshInstance3D).mesh.surface_get_material(0)
			if mm is BaseMaterial3D and (mm as BaseMaterial3D).albedo_texture:
				tex = (mm as BaseMaterial3D).albedo_texture
				break
		cal.queue_free()
	var z0 := 2.0
	var mi := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(300, 150)
	mi.mesh = pm
	var m := StandardMaterial3D.new()
	m.albedo_color = Color.WHITE
	# a textura da calçada é um atlas (repetida inteira vira grade de tábua): terra batida em cor chapada, um tom
	# abaixo da rua, que a distância e a névoa fecham; o casario do horizonte da arte já faz o fundo de terra
	# chão de terra batida em pixels (2 tons + pedrinhas), 4 m por repetição; escuro o bastante para não estourar no sol
	var img := Image.create(64, 64, false, Image.FORMAT_RGBA8)
	var rng := RandomNumberGenerator.new()
	rng.seed = 7171
	for y in 64:
		for x in 64:
			var v := rng.randf()
			var c := Color("#5e5648") if v < 0.55 else (Color("#544c40") if v < 0.9 else Color("#6a6150"))
			img.set_pixel(x, y, c)
	tex = ImageTexture.create_from_image(img)
	m.albedo_texture = tex
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
	m.texture_repeat = true
	m.uv1_scale = Vector3(75, 37.5, 1)
	m.roughness = 1.0
	mi.material_override = m
	mi.name = "terra_continua"
	mi.position = Vector3(10, -0.03, z0 + 75.0)
	s.add_child(mi)
	# a saia: da borda da terra até o fundo, onde não há cais nem armazém na frente (x < -10 e x > 18)
	for faixa: Array in [[-140.0, -10.0], [18.0, 160.0]]:
		var sk := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(float(faixa[1]) - float(faixa[0]), 4.0, 0.4)
		sk.mesh = bm
		var ms := StandardMaterial3D.new()
		ms.albedo_color = Color("#6f6455")
		ms.roughness = 1.0
		sk.material_override = ms
		sk.position = Vector3((float(faixa[0]) + float(faixa[1])) * 0.5, -2.05, z0 + 0.2)
		s.add_child(sk)
	var enc := Node3D.new()
	enc.name = "fundo_encaixes"   # morro/casario (terra, z ≥ 30) e ilhazinha (mar, z ≤ −60): a arte entra aqui
	s.add_child(enc)


## r32 (D070, P29, arte r4): anel de espuma (1 m) deitado na água no pé de uma estaca ou pedra.
const ORLA_SHADER := preload("res://scripts/local/orla.gdshader")
var vida: Node3D
var _orlas: Array = []


## r37 (D075): a língua de água + espuma por cima de cada beira reta da areia (o lado da carreira, a vala do bote
## e a beira do canal) e o anel de espuma no casco da coca.
func _orlas_areia(py: float, cz: float, vala: Array) -> void:
	# [a, b, direção para dentro da areia]
	var linhas: Array = [
		[Vector2(-2.0, -4.0), Vector2(-2.0, -7.2), Vector2(-1, 0)], [Vector2(2.0, -4.0), Vector2(2.0, -7.2), Vector2(1, 0)],
		[Vector2(float(vala[0]), float(vala[1])), Vector2(float(vala[0]), float(vala[3])), Vector2(-1, 0)],
		[Vector2(float(vala[2]), float(vala[1])), Vector2(float(vala[2]), float(vala[3])), Vector2(1, 0)],
		[Vector2(-10.0, cz), Vector2(float(vala[0]), cz), Vector2(0, 1)],
		[Vector2(float(vala[2]), cz), Vector2(30.0, cz), Vector2(0, 1)],
	]
	var k := 0
	var todas: Array = []
	if _arte("borda_areia_4m"):
		# r38 (arte r6): a beira de areia da arte (deita 0,45 m no patamar e desce até a água, alcance ondulado)
		# cobre as arestas retas; a língua de água do shader sai (as duas juntas brigavam)
		_bordas_areia(linhas, py)
		linhas = []
	for l: Array in linhas:
		todas.append([l[0], l[1], l[2], false])
		todas.append([l[0], l[1], -(l[2] as Vector2), true])   # "pé": na baixa, a espuma bate no pé do barranco
	for l: Array in todas:
		var a: Vector2 = l[0]
		var b: Vector2 = l[1]
		var inw: Vector2 = l[2]
		var pe := bool(l[3])
		var comp := a.distance_to(b)
		var larg := 1.1 if not pe else 0.9
		var mi := MeshInstance3D.new()
		var pm := PlaneMesh.new()
		pm.size = Vector2(comp, larg)
		mi.mesh = pm
		var m := ShaderMaterial.new()
		m.shader = ORLA_SHADER
		m.set_shader_parameter("comp", comp)
		m.set_shader_parameter("larg", larg)
		m.set_shader_parameter("semente", float(k) * 3.7)
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.name = "orla_areia"
		var dx := Vector3(b.x - a.x, 0, b.y - a.y).normalized()
		var dz := Vector3(inw.x, 0, inw.y)
		var bs := Basis(dx, Vector3.UP, dz)
		if bs.determinant() < 0.0:
			bs = Basis(-dx, Vector3.UP, dz)
		var mid := (a + b) * 0.5 + inw * larg * 0.5
		s.add_child(mi)
		mi.transform = Transform3D(bs, Vector3(mid.x, py + 0.008, mid.y))
		if pe:
			m.set_shader_parameter("cor_agua", Color(0.85, 0.95, 1.0, 0.18))
			m.set_shader_parameter("cor_molhado", Color(0.85, 0.95, 1.0, 0.0))
		_orlas.append({"no": mi, "mat": m, "pe": pe})
		k += 1
	if coca:
		var bb := AABB()
		var tem := false
		for c: Node in coca.find_children("*", "MeshInstance3D", true, false):
			var mc := c as MeshInstance3D
			if mc.mesh == null:
				continue
			var ab: AABB = mc.global_transform * mc.get_aabb()
			if ab.size.y > 6.0:
				continue   # mastro
			bb = ab if not tem else bb.merge(ab)
			tem = true
		if tem:
			var mi2 := MeshInstance3D.new()
			var pm2 := PlaneMesh.new()
			var lx := bb.size.x * 1.25
			var lz := bb.size.z * 1.25
			pm2.size = Vector2(lx, lz)
			mi2.mesh = pm2
			var m2 := ShaderMaterial.new()
			m2.shader = ORLA_SHADER
			m2.set_shader_parameter("anel", true)
			m2.set_shader_parameter("comp", lx)
			m2.set_shader_parameter("larg", lz)
			mi2.material_override = m2
			mi2.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			mi2.name = "espuma_casco"
			s.add_child(mi2)
			mi2.position = Vector3(bb.get_center().x, py, bb.get_center().z)
			_orlas.append({"no": mi2, "mat": m2, "casco": true})


## r38 (arte r6): peças de borda ao longo de cada beira [a, b, direção para dentro da areia]: pivô no meio do
## comprimento, na aresta do patamar (y −1,0), +X para a água; 4 m, 2 m e a língua alternando, 15 cm de sobra.
func _bordas_areia(linhas: Array, py: float) -> void:
	var tipos := [["borda_areia_4m", 4.0], ["borda_areia_lingua", 1.6], ["borda_areia_4m", 4.0], ["borda_areia_2m", 2.0]]
	var k := 0
	for l: Array in linhas:
		var a: Vector2 = l[0]
		var b: Vector2 = l[1]
		var agua: Vector2 = -(l[2] as Vector2)
		var comp := a.distance_to(b)
		var dir := (b - a).normalized()
		var giro := atan2(-agua.y, agua.x)
		var d := 0.0
		while d < comp - 0.2:
			var t: Array = tipos[k % tipos.size()]
			var lg: float = minf(float(t[1]), comp - d + 0.15)
			var c := a + dir * (d + lg * 0.5)
			var n := _g(str(t[0]), Vector3(c.x, py, c.y))
			if n:
				n.rotation.y = giro
				n.set_meta("sem_deco", true)   # é chão (a praia que desce para a água), não obstáculo
				if lg < float(t[1]) - 0.01:
					n.scale.z = lg / float(t[1])
			d += lg - 0.15
			k += 1


func _anel(p: Vector3, fase: int) -> void:
	if _anel_q.is_empty():
		_anel_q = _carregar(["espuma_anel_0", "espuma_anel_1", "espuma_anel_2", "espuma_anel_3"])
		if _anel_q.is_empty():
			return
	var mi := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(1.0, 1.0)
	mi.mesh = pm
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA   # r32b (arte r5): anel em 2 arcos finos, alfa 0,65
	m.albedo_color = Color(1, 1, 1, 0.65)
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	m.albedo_texture = _anel_q[0]
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.position = p
	mi.rotation.y = float(fase) * 1.3
	mi.name = "anel_espuma"
	s.add_child(mi)
	_aneis.append({"no": mi, "mat": m, "fase": absi(fase) % 4})


## r32 (P29, arte r4): enrocamento ao pé das bordas retas (cais, carreira, varanda, armazém, canal), com a pedra de
## limo alternando e nos cantos. Só visual (a água e os restos passam como antes). +Z da peça encosta na face.
func _borda_pedras(py: float, cz: float) -> void:
	if not _arte("borda_pedras_2m"):
		return
	# [início x/z, fim x/z, normal para a água]
	var linhas: Array = [
		[Vector2(-10.0, -3.0), Vector2(-8.5, -3.0), Vector2(0, -1)], [Vector2(-3.6, -3.0), Vector2(-2.0, -3.0), Vector2(0, -1)],
		[Vector2(-8.5, -5.0), Vector2(-3.6, -5.0), Vector2(0, -1)],
		[Vector2(-8.5, -3.0), Vector2(-8.5, -5.0), Vector2(-1, 0)], [Vector2(-3.6, -3.0), Vector2(-3.6, -5.0), Vector2(1, 0)],
		[Vector2(-2.0, -4.0), Vector2(-2.0, -7.0), Vector2(-1, 0)], [Vector2(2.0, -4.0), Vector2(2.0, -7.0), Vector2(1, 0)],
		[Vector2(-10.0, cz), Vector2(30.0, cz), Vector2(0, 1)],   # beira do canal: as pedras no patamar, de costas para o fundo
	]
	# r37b (auditoria: "a vala do bote continua uma faixa reta"): pedras na beira de areia dos 2 lados da vala,
	# deitadas no patamar e mordendo a borda (quebram a linha reta até a peça de borda da arte chegar)
	var vala: Array = (s.cen.get("mare", {}) as Dictionary).get("vala", [-0.6, -10.5, 0.6, -7.0])
	linhas.append([Vector2(float(vala[0]), float(vala[3])), Vector2(float(vala[0]), float(vala[1])), Vector2(-0.5, 0)])
	linhas.append([Vector2(float(vala[2]), float(vala[3])), Vector2(float(vala[2]), float(vala[1])), Vector2(0.5, 0)])
	if tem_cais:
		linhas.append([Vector2(2.6, -3.0), Vector2(18.0, -3.0), Vector2(0, -1)])
	# r32b (N2, arte r5): o trio pedra_borda_g/m/p em grupos espaçados (vão 1,5–4 m), giro Y livre, escala 0,85–1,15,
	# pivô no patamar. A g (topo 0,15 m acima da cheia) marca o grupo; m e p só aparecem na baixa. Sem fila.
	var trio := _arte("pedra_borda_g") and _arte("pedra_borda_m") and _arte("pedra_borda_p")
	var k := 0
	for l: Array in linhas:
		var a: Vector2 = l[0]
		var b: Vector2 = l[1]
		var nn: Vector2 = l[2]
		var comp := a.distance_to(b)
		var dir := (b - a).normalized()
		var canal := nn.y > 0.5
		var d := 0.4 + 1.2 * float((k * 31 + 3) % 100) / 100.0
		var g_ate := 0.0   # a próxima g só depois de ~8 m
		while d < comp - 0.3:
			var h := float((k * 37 + 11) % 100) / 100.0   # 0..1, determinístico
			var h2 := float((k * 59 + 23) % 100) / 100.0
			var nome := "borda_pedras_2m"
			if trio:
				nome = "pedra_borda_g" if d >= g_ate else ("pedra_borda_m" if h < 0.5 else "pedra_borda_p")
				if nome == "pedra_borda_g":
					g_ate = d + 7.0 + 2.0 * h
			var tam_n := {"pedra_borda_g": 1.9, "pedra_borda_m": 1.26, "pedra_borda_p": 0.8, "borda_pedras_2m": 2.3}[nome] as float
			var c := a + dir * d + nn * ((0.6 if canal else 0.55) + 0.25 * h2)
			var pe := _g(nome, Vector3(c.x, py, c.y))
			if pe:
				pe.rotation.y = h * TAU
				var e := 0.85 + 0.3 * h2
				pe.scale = Vector3.ONE * e
				if not trio:
					_escurecer(pe, 0.55)
				if nome == "pedra_borda_g":
					_anel(Vector3(c.x, py, c.y), k)
			d += tam_n * 0.9 + 1.5 + 2.5 * h2   # vão de 1,5 a 4 m entre grupos
			k += 1
	# r32b (P29 d, e): a vala e a ponta leste do baixio deixam de ser arestas retas na baixa: pedras de limo
	# miúdas nos lábios da vala (sem fechar a passagem do bote, que é água) e enrocamento no degrau de x 36
	var j := 0
	var zv := -7.4
	while zv > cz + 0.2:
		for lado: float in [-1.0, 1.0]:
			var hv := float((j * 41 + 5) % 100) / 100.0
			var vt := "pedra_borda_p" if (j % 3 != 0) else "pedra_borda_m"
			var pv := _g(vt if _arte(vt) else "pedra_limo", Vector3(lado * (0.95 + 0.2 * hv), py, zv - 0.4 * hv))
			if pv:
				pv.rotation.y = hv * TAU
				pv.scale = Vector3.ONE * (0.85 + 0.3 * hv)
			j += 1
		zv -= 1.3
	var zl := -3.2
	while zl > cz - 1.0:
		var hl := float((j * 29 + 3) % 100) / 100.0
		var lt := ["pedra_borda_g", "pedra_borda_m", "pedra_borda_p"][j % 3] as String
		var pl2 := _g(lt if _arte(lt) else "borda_pedras_2m", Vector3(36.3 + 0.5 * hl, py, zl))
		if pl2:
			pl2.rotation.y = hl * TAU
			pl2.scale = Vector3.ONE * (0.85 + 0.3 * hl)
		j += 1
		zl -= 1.6 + hl
	var cantos: Array = [Vector3(-2.4, py, -7.2), Vector3(2.4, py, -7.2), Vector3(2.8, py, -3.4), Vector3(-1.0, py, -10.0), Vector3(1.0, py, -10.0)]
	if tem_cais:
		cantos.append(Vector3(18.4, py, -3.4))
	for pl: Vector3 in cantos:
		var pk := _g("pedra_limo", pl - Vector3(0, 0.3, 0))   # a borda_pedras/limo do r4 fica só nos cantos (arte r5)
		if pk:
			pk.rotation.y = pl.x * 0.7
			pk.scale = Vector3.ONE * 0.8


func _praca_calcada() -> bool:
	if not _arte("calcada_2x2"):
		return false
	var cal := _g("calcada_2x2", Vector3.ZERO)
	if cal == null:
		return false
	var fonte: MeshInstance3D = null
	for c: Node in cal.find_children("*", "MeshInstance3D", true, false):
		fonte = c as MeshInstance3D
		break
	if fonte == null:
		cal.queue_free()
		return false
	var base := cal.global_transform.affine_inverse() * fonte.global_transform   # a malha no espaço do módulo
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = fonte.mesh
	var pos: Array = []
	var fila := 0
	var x_rua := 17.0 if tem_cais else 1.0
	for zr: float in [4.0, 6.0]:   # a faixa da rua (z 3..7) fora das pontas da rua também vira calçada
		var xr := -39.0
		while xr <= 47.0:
			if xr < -9.5 or xr > x_rua + 0.5:
				pos.append([Vector3(xr, 0, zr), int(xr + zr) % 4 == 1])
			xr += 2.0
	var z := 8.0
	while z <= 47.0:
		var x := -39.0
		var k := fila
		while x <= 47.0:
			pos.append([Vector3(x, 0, z), k % 2 == 1])
			x += 2.0
			k += 1
		z += 2.0
		fila += 1
	mm.instance_count = pos.size()
	var xfs: Array = []
	for i in pos.size():
		var t := Transform3D(Basis(Vector3.UP, PI if bool(pos[i][1]) else 0.0), pos[i][0]) * base
		mm.set_instance_transform(i, t)
		xfs.append(t)
	var mmi := MultiMeshInstance3D.new()
	mmi.set_meta("xfs", xfs)   # r37: o teste assentar lê daqui (no servidor de render vazio o MultiMesh não guarda)
	mmi.multimesh = mm
	mmi.name = "praca_calcada"
	if fonte.get_surface_override_material_count() > 0 and fonte.get_surface_override_material(0):
		mmi.material_override = fonte.get_surface_override_material(0)
	s.add_child(mmi)
	_mipmaps_mm(mmi)
	cal.queue_free()
	return true


func _mipmaps_mm(mmi: MultiMeshInstance3D) -> void:
	var mat := mmi.multimesh.mesh.surface_get_material(0)
	if mat is BaseMaterial3D:
		var c := (mat as BaseMaterial3D).duplicate() as BaseMaterial3D
		c.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC
		mmi.material_override = c


## r32b (arte r5, tabela do item 4): a praça além da cerca da rua ganha 6 objetos já existentes (cenário, sem
## colisão: a cerca de z 7 fecha a rua). Coordenadas puxadas para antes do casario perto (z 15).
func _praca() -> void:
	for it: Array in [["pilha_caixotes", Vector3(6, 0, 11.5), 20.0], ["pilha_caixotes", Vector3(-10, 0, 12.5), -35.0],
			["barril_porto", Vector3(12, 0, 10.5), 0.0], ["barril_porto", Vector3(12.8, 0, 11.1), 70.0], ["barril_porto", Vector3(12.3, 0.36, 12.0), 0.0],
			["toldo_lona", Vector3(0, 0, 13.4), 180.0], ["banca_peixe", Vector3(-4, 0, 11.0), 90.0],
			["lampiao_poste", Vector3(-14, 0, 10.0), 180.0], ["lampiao_poste", Vector3(16, 0, 10.0), 180.0]]:
		var n := _g(str(it[0]), it[1])
		if n == null:
			continue
		n.rotation_degrees.y = float(it[2])
		if str(it[0]) == "barril_porto" and (it[1] as Vector3).y > 0.1:
			n.rotation_degrees = Vector3(90, 35, 0)   # um deitado
		if str(it[0]) == "lampiao_poste":
			_poste_aceso(n)
	var cr: Node3D = s._glb("res://assets/modelos/guardar/carroca.glb") if ResourceLoader.exists("res://assets/modelos/guardar/carroca.glb") else null
	if cr:
		s.add_child(cr)
		cr.position = Vector3(9, 0, 13.0)
		cr.rotation_degrees.y = 60.0


## r32b (arte r5): lampião de poste do cenário: estado consertado e a chama acesa (sem luz nova).
func _poste_aceso(lp: Node3D) -> void:
	var e := lp.find_child("estado_estragado", true, false) as Node3D
	var c := lp.find_child("estado_consertado", true, false) as Node3D
	if e:
		e.visible = false
	if c:
		c.visible = true
	_emissivo(lp.find_child("vidro", true, false), 2.0)
	_emissivo(lp.find_child("chama", true, false), 2.5, Color(1.0, 0.75, 0.35))


const SHADER_DESSATURA := """
shader_type spatial;
uniform sampler2D tex : source_color, filter_nearest;
uniform float sat = 0.55;
void fragment() {
	vec3 c = texture(tex, UV).rgb;
	float l = dot(c, vec3(0.299, 0.587, 0.114));
	ALBEDO = mix(vec3(l), c, sat);
	ROUGHNESS = 1.0;
}
"""
static var _sh_dessatura: Shader = null


## r32c: baixa a saturação da textura da peça (limo da parede de maresia), mantendo o valor.
func _dessaturar(n: Node, sat: float) -> void:
	if _sh_dessatura == null:
		_sh_dessatura = Shader.new()
		_sh_dessatura.code = SHADER_DESSATURA
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
		var m3 := mi as MeshInstance3D
		if m3.mesh == null:
			continue
		for i in m3.mesh.get_surface_count():
			var mat := m3.mesh.surface_get_material(i)
			if mat is BaseMaterial3D and (mat as BaseMaterial3D).albedo_texture:
				var sm := ShaderMaterial.new()
				sm.shader = _sh_dessatura
				sm.set_shader_parameter("tex", (mat as BaseMaterial3D).albedo_texture)
				sm.set_shader_parameter("sat", sat)
				m3.set_surface_override_material(i, sm)


## r32b: textura em pixel com mipmap (o chão grande ao longe).
func _mipmaps(n: Node) -> void:
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
		var m3 := mi as MeshInstance3D
		if m3.mesh == null:
			continue
		for i in m3.mesh.get_surface_count():
			var mat := m3.mesh.surface_get_material(i)
			if mat is BaseMaterial3D:
				var c := (mat as BaseMaterial3D).duplicate() as BaseMaterial3D
				c.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC
				m3.set_surface_override_material(i, c)


## r32b: escurece a peça (pedra molhada): multiplica a cor de cada material.
func _escurecer(n: Node, f: float) -> void:
	for mi: Node in n.find_children("*", "MeshInstance3D", true, false):
		var m3 := mi as MeshInstance3D
		if m3.mesh == null:
			continue
		for i in m3.mesh.get_surface_count():
			var mat := m3.mesh.surface_get_material(i)
			if mat is StandardMaterial3D:
				var c := (mat as StandardMaterial3D).duplicate() as StandardMaterial3D
				c.albedo_color = c.albedo_color * Color(f, f, f * 1.05, 1.0)
				c.roughness = 0.45
				m3.set_surface_override_material(i, c)


## r32 (D071, arte r4): o mundo até o horizonte: a rua que continua (calçada de 88 x 40 m), casario em 2 filas,
## o morro, 2 navios e a ilha em cartão (sem luz, recorte de alpha, 1 draw call cada).
func _fundo_arte() -> void:
	if not bool(Feel.FEEL.get("arte_noct", false)):
		return
	# r32c (N5): a praça é a mesma calçada da rua, sem emenda (o rua_fundo creme liso fazia degrau de dois tons):
	# os módulos calcada_2x2 num MultiMesh (1 draw call), alternando o giro como na rua, até z 47 e x −40..48
	if not _praca_calcada():
		var rf := _g("rua_fundo", Vector3.ZERO)   # já em coordenadas do mundo (x −40..48, z 7..47, topo em 0)
		if rf:
			_mipmaps(rf)   # r32b (N5): de longe o ladrilho fazia moiré (pixel sem mipmap)
	_praca()
	var enc := s.get_node_or_null("fundo_encaixes")
	var pai: Node3D = enc if enc else s
	# [arquivo, largura de 1 repetição, altura, repetições, centro (x, base y, z), giro y]
	for c: Array in [
			# r32b (N5): o casario perto vem para z 15 (8 m de praça depois da cerca, não 17) e o longe para z 26
			["fundo_casario_perto", 32.0, 8.0, 3, Vector3(4.0, 0.0, 15.0), 180.0],
			# arte r5: a 2ª fileira é um card de 64 x 22 m (alturas variadas), recuada para z 42, base em 0
			["fundo_casario_longe", 64.0, 22.0, 2, Vector3(4.0, 0.0, 42.0), 180.0],
			["fundo_casario_longe", 64.0, 22.0, 1, Vector3(-40.0, 0.0, 30.0), 90.0],
			["fundo_casario_longe", 64.0, 22.0, 1, Vector3(48.0, 0.0, 30.0), -90.0],
			["fundo_morro", 128.0, 32.0, 2, Vector3(4.0, 0.0, 70.0), 180.0],
			["navio_longe_a", 48.0, 36.0, 1, Vector3(-60.0, -0.3, -180.0), 0.0],
			["navio_longe_b", 32.0, 28.0, 1, Vector3(70.0, -0.3, -240.0), 0.0],
			["ilha_longe", 192.0, 48.0, 1, Vector3(110.0, -0.3, -320.0), 0.0]]:
		var cam := DIR_PORTO + "fundo/" + str(c[0]) + ".png"
		if not ResourceLoader.exists(cam):
			continue
		var mi := MeshInstance3D.new()
		var q := QuadMesh.new()
		var nrep := int(c[3])
		q.size = Vector2(float(c[1]) * nrep, float(c[2]))
		q.center_offset = Vector3(0, float(c[2]) * 0.5, 0)
		mi.mesh = q
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		m.alpha_scissor_threshold = 0.5
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		m.texture_repeat = true
		m.uv1_scale = Vector3(nrep, 1, 1)
		m.albedo_texture = load(cam)
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.name = "fundo_" + str(c[0])
		pai.add_child(mi)
		mi.position = c[4]
		mi.rotation_degrees.y = float(c[5])


## Horizonte da arte num anel de raio 140 m (u 0,5 = o mar, −Z); o céu é o panorama de meio-dia.
func _horizonte() -> void:
	var cam := DIR_PORTO + "fundo/horizonte_porto.png"
	if not ResourceLoader.exists(cam):
		return
	var cil := CylinderMesh.new()
	cil.top_radius = 140.0
	cil.bottom_radius = 140.0
	cil.height = 110.0
	cil.cap_top = false
	cil.cap_bottom = false
	cil.radial_segments = 48
	var mi := MeshInstance3D.new()
	mi.mesh = cil
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	m.alpha_scissor_threshold = 0.5
	m.cull_mode = BaseMaterial3D.CULL_FRONT   # vê-se o lado de dentro do anel
	m.albedo_texture = load(cam)
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.position = Vector3(10, 55.0 - 1.0 - 110.0 * 8.0 / 128.0, -5)   # a linha d'água do desenho (8 px do pé) no nível do mar
	mi.name = "horizonte_porto"
	s.add_child(mi)


# ---------- peças ----------
func _malha(tam: Vector3, cor: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = tam
	mi.mesh = bm
	var m := StandardMaterial3D.new()
	m.albedo_color = cor
	m.roughness = 1.0
	mi.material_override = m
	return mi


func _caixa(tam: Vector3, pos: Vector3, cor: Color, colide := true) -> void:
	s._caixa_visivel(tam, pos, cor, colide)


func _parede(tam: Vector3, pos: Vector3) -> void:
	if _kit_armazem():
		s.caixa_colisao(tam, pos)   # r32 (P01/P04/P11): a arte veste as duas faces; a caixa fica só como colisão
	else:
		_caixa(tam, pos, COR_TABUA)


func _arte(nome: String) -> bool:
	return bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_PORTO + nome + ".glb")


func _kit_armazem() -> bool:
	return bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_PORTO + "parede_2x3.glb") and ResourceLoader.exists(DIR_PORTO + "telhado_agua.glb")


## r32 (P15/P16): cerca de estacas com cabo da arte (módulos de 2 m ao longo da linha); a colisão é a da guarda.
func _cerca(a: Vector3, b: Vector3) -> void:
	var arte := bool(Feel.FEEL.get("arte_noct", false)) and ResourceLoader.exists(DIR_PORTO + "estacas_cabo.glb")
	_guarda(a, b, true, not arte)
	if not arte:
		return
	var d := b - a
	var comp := Vector2(d.x, d.z).length()
	var dir := Vector3(d.x, 0, d.z).normalized()
	var n := maxi(1, int(round(comp / 2.0)))
	var passo := comp / n
	for k in n:
		var c := a + dir * (passo * (k + 0.5))
		var e := _g("estacas_cabo", c)
		if e:
			e.rotation.y = atan2(-dir.z, dir.x)
			e.scale.x = passo / 2.0


func _plano(tam: Vector2, pos: Vector3, cor: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = tam
	mi.mesh = pm
	var m := StandardMaterial3D.new()
	m.albedo_color = cor
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.position = pos
	s.add_child(mi)
	return mi


## Guarda-corpo ou estacas com cabo de 1,0 m entre a e b: visível, e barra só o jogador (camada 16).
func _guarda(a: Vector3, b: Vector3, estacas := false, visivel := true) -> void:
	var m := (a + b) * 0.5
	var d := b - a
	var comp := Vector2(d.x, d.z).length()
	var rot := rad_to_deg(atan2(d.x, d.z))
	var sb: StaticBody3D = s.caixa_colisao(Vector3(0.12, 2.0, comp), Vector3(m.x, m.y + 1.0, m.z), rot)
	sb.collision_layer = 16
	if not visivel:
		return
	# corrimão (ou cabo) e postes a cada 2 m
	var comp3 := d.length()
	var ci := _malha(Vector3(0.06 if estacas else 0.1, 0.06 if estacas else 0.1, comp3), COR_CORDA if estacas else COR_VIGA)
	s.add_child(ci)
	ci.position = Vector3(m.x, m.y + 1.0, m.z)
	ci.rotation_degrees.y = rot
	ci.rotation.x = -atan2(d.y, comp)   # r32 (P13): na rampa da carreira, o corrimão acompanha a inclinação
	var n := maxi(1, int(comp / 2.0))
	for k in n + 1:
		var p := a.lerp(b, float(k) / n)
		var po := _malha(Vector3(0.14, 1.05, 0.14), Color("#3a3028") if estacas else COR_VIGA)
		s.add_child(po)
		po.position = Vector3(p.x, p.y + 0.5, p.z)


func _regua(p: Vector3) -> void:
	var rg := _g("regua_mare", p)
	if rg != null:
		var mk := rg.find_child("marca", true, false) as Node3D
		if mk:
			reguas.append({"marca": mk, "arte": true, "base_y": p.y})
			return
	var y0 := -1.9
	var y1 := 0.7
	_caixa(Vector3(0.22, y1 - y0, 0.06), Vector3(p.x, (y0 + y1) * 0.5, p.z), COR_ESPUMA, false)
	_caixa(Vector3(0.26, 0.14, 0.07), Vector3(p.x, y1 - 0.2, p.z), COR_BOIA, false)   # faixa vermelha (o limiar)
	for k in 6:
		_caixa(Vector3(0.12, 0.02, 0.08), Vector3(p.x - 0.05, y0 + (y1 - y0) * k / 6.0, p.z), Color("#111111"), false)
	var mk := _malha(Vector3(0.36, 0.06, 0.1), Color("#111111"))
	mk.name = "marca_regua"
	s.add_child(mk)
	mk.position = Vector3(p.x, y0, p.z + 0.02)
	reguas.append({"marca": mk, "y0": y0 + 0.1, "y1": y1 - 0.2})
