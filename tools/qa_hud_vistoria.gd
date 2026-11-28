extends SceneTree
## Rodar com --path game --script CAMINHO -- --lab-sem-save --lab-jump=local
## --lab-contrato-seed=1 --lab-lang=pt (ou en) --lab-evidencia=PASTA.

var jogo: Node
var local: Node
var idioma: String
var pasta: String
var erros: Array[String] = []
var etapas: Array[Dictionary] = []
const GRUPOS := ["limpar", "consertar", "recolher", "guardar", "queimar", "outros"]


func _initialize() -> void:
	_rodar.call_deferred()


func _rodar() -> void:
	jogo = root.get_node("Jogo")
	if not jogo.lab.has("sem-save") or not jogo.lab.has("evidencia"):
		push_error("Informe o modo sem save e a pasta de evidência.")
		quit(2)
		return
	pasta = str(jogo.lab["evidencia"])
	idioma = str(jogo.lab.get("lang", "en"))
	if change_scene_to_file("res://cenas/main.tscn") != OK:
		quit(2)
		return
	for _quadro in 240:
		await process_frame
		if is_instance_valid(jogo.tela) and jogo.tela.name == "Local":
			local = jogo.tela
			break
	if local == null:
		erros.append("O contrato não abriu.")
		_finalizar()
		return
	if local.hud.get("_tarefas_numero") == null or local.hud.get("_linhas") == null:
		erros.append("O HUD não contém as linhas da vistoria.")
		_finalizar()
		return
	await create_timer(1.1).timeout
	var inicio: int = local.provas.size()
	await _registrar("entrada", inicio)
	await _tecla(KEY_TAB)
	await _registrar("lista", inicio, true)
	await _tecla(KEY_TAB)
	if local.hud._expandida:
		erros.append("Tab deveria recolher o resumo.")
	await _tecla(KEY_TAB)
	await _tecla(KEY_ESCAPE)
	if not paused or local.hud._expandida:
		erros.append("A pausa deve recolher o resumo.")
	await _tecla(KEY_ESCAPE)
	if paused or local.hud._expandida:
		erros.append("A retomada deve manter o resumo recolhido.")

	var mancha: Node
	for prova: Node in local.provas:
		if prova.has_method("esfregar"):
			mancha = prova
			break
	if mancha == null or local._goteira == null:
		erros.append("O contrato de teste exige uma mancha e uma goteira.")
		_finalizar()
		return
	var dados_mancha: Dictionary = mancha.d.duplicate(true)
	_esfregar(mancha)
	await _registrar("limpeza", inicio - 1)

	# Antecipa o próximo pingo. O passo de física cria a poça e ajusta o pedido.
	local._gota_t = float(root.get_node("Feel").f("gota_intervalo"))
	await physics_frame
	await physics_frame
	await _registrar("goteira", inicio)
	var limpas := 0
	var recolhidas := 0
	var guardadas := 0
	for prova: Node in local.provas.duplicate():
		if prova.has_method("esfregar") and limpas < 4:
			_esfregar(prova)
			limpas += 1
		elif prova.tipo == "resto" and recolhidas < 3:
			local._engolir(prova)
			recolhidas += 1
		elif prova.tipo == "guardar":
			local.fechar(prova, "qa_vistoria")
			guardadas += 1
	var restantes := inicio - limpas - recolhidas - guardadas
	await create_timer(1.4).timeout
	await _registrar("parcial", restantes)
	await _tecla(KEY_TAB)
	await _registrar("parcial-detalhes", restantes, true)
	await _tecla(KEY_TAB)
	for prova: Node in local.provas.duplicate():
		local.fechar(prova, "qa_vistoria")
	await create_timer(1.4).timeout
	await _registrar("zero", 0)

	# Usa a mesma rotina de inserção da goteira para isolar a volta de 0 a 1.
	local._crescer(dados_mancha, null)
	await _registrar("reabertura", 1)
	var anterior := local.get_instance_id()
	jogo.lab["contrato-seed"] = "2"
	jogo.novo_contrato()
	jogo.ir("local")
	for _quadro in 120:
		await process_frame
		if is_instance_valid(jogo.tela) and jogo.tela.get_instance_id() != anterior and jogo.tela.get_script().resource_path == "res://scripts/local/local.gd":
			local = jogo.tela
			break
	if not is_instance_valid(local) or local.c["seed"] != 2:
		erros.append("O segundo contrato não abriu.")
	else:
		await create_timer(0.8).timeout
		await _tecla(KEY_TAB)
		await _registrar("incineracao", local.provas.size(), true)
		if not local.hud._linhas.queimar.raiz.is_visible_in_tree():
			erros.append("O segundo contrato não mostra a categoria de incineração.")
		root.size = Vector2i(1440, 720)
		local.tempo = 605.0
		await create_timer(0.3).timeout
		await _registrar("janela-larga", local.provas.size(), true)
	_finalizar()


func _esfregar(mancha: Node) -> void:
	for _passe in 15:
		for linha in range(0, int(mancha._rh), 2):
			mancha.esfregar(Vector2(-2, linha), Vector2(int(mancha._rw) + 2, linha))
		if mancha.fechada:
			return
	erros.append("A mancha do contrato permaneceu aberta após esfregar.")


func _tecla(tecla: Key) -> void:
	for pressionado: bool in [true, false]:
		var evento := InputEventKey.new()
		evento.keycode = tecla
		evento.physical_keycode = tecla
		evento.pressed = pressionado
		root.push_input(evento)
		await process_frame


func _registrar(estado: String, esperado: int, lista_aberta := false) -> void:
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	var numero: Label = local.hud.get("_tarefas_numero")
	var visivel := numero.is_visible_in_tree() and root.get_visible_rect().encloses(numero.get_global_rect())
	var obtido := numero.text
	var provas: int = local.provas.size()
	var pt := idioma == "pt"
	var texto_total := ("%d em aberto" if pt else "%d open") % esperado
	if esperado == 0:
		texto_total = "Tudo em dia" if pt else "All clear"
	if not visivel or provas != esperado or obtido != texto_total:
		erros.append("%s: esperado %d, provas %d, visível %s, HUD %s" % [estado, esperado, provas, visivel, obtido])
	var titulo: String = local.hud._tit_tarefas.text
	if titulo != ("Trabalho feito" if pt else "Work done"):
		erros.append("Título incorreto em " + estado)
	var cabecalho: Label = local.hud._tit_tarefas
	var fonte := cabecalho.get_theme_font("font")
	var largura_titulo := fonte.get_string_size(titulo, HORIZONTAL_ALIGNMENT_LEFT, -1, cabecalho.get_theme_font_size("font_size")).x
	if largura_titulo > cabecalho.size.x:
		erros.append("%s: título ocupa %s de %s px" % [estado, largura_titulo, cabecalho.size.x])
	if bool(local.hud._expandida) != lista_aberta:
		erros.append("%s: estado de expansão incorreto" % estado)
	if local.hud._valores.is_visible_in_tree() != lista_aberta:
		erros.append("%s: Tab deve controlar a abertura do extrato" % estado)
	var arquivo := "%s-%s.png" % [idioma, estado]
	var imagem := root.get_texture().get_image()
	var relogio := _conferir_relogio(estado)
	var categorias := _conferir_linhas(estado, lista_aberta, imagem)
	if imagem == null or imagem.save_png(pasta.path_join(arquivo)) != OK:
		erros.append("Falha ao gravar " + arquivo)
	etapas.append({"etapa": estado, "esperado": esperado, "provas": provas, "hud": obtido, "visivel": visivel,
		"titulo": titulo, "largura_titulo": largura_titulo, "largura_rotulo": cabecalho.size.x,
		"expandida": local.hud._expandida, "categorias": categorias, "relogio": relogio})
	print("QA VISTORIA ", idioma, " ", etapas.back())


func _conferir_relogio(estado: String) -> Dictionary:
	var visor: Label = local.hud.relogio
	var retangulo := visor.get_global_rect()
	var tela := root.get_visible_rect()
	var corpo := visor.get_theme_font_size("font_size")
	var largura := visor.get_theme_font("font").get_string_size(visor.text, HORIZONTAL_ALIGNMENT_LEFT, -1, corpo).x
	var meio := retangulo.get_center().x
	match visor.horizontal_alignment:
		HORIZONTAL_ALIGNMENT_LEFT: meio = retangulo.position.x + largura / 2.0
		HORIZONTAL_ALIGNMENT_RIGHT: meio = retangulo.end.x - largura / 2.0
	var desvio := absf(meio - tela.get_center().x)
	if desvio > 1.0 or corpo <= 14 or retangulo.position.y > tela.size.y * 0.12:
		erros.append("%s: posição ou tamanho do relógio divergente (x %s, y %s, corpo %d)" % [estado, meio, retangulo.position.y, corpo])
	if not visor.is_visible_in_tree() or not tela.encloses(retangulo) or largura > visor.size.x:
		erros.append("%s: relógio %s fora da caixa visível" % [estado, visor.text])
	if retangulo.intersects(local.hud._folha.get_global_rect()):
		erros.append("%s: relógio sobrepõe a ficha" % estado)
	return {"texto": visor.text, "centro_x": meio, "largura_logica": tela.size.x, "y": retangulo.position.y,
		"corpo": corpo, "largura_texto": largura, "largura_caixa": visor.size.x}


func _grupo(tipo: String) -> String:
	match tipo:
		"mancha", "brasa": return "limpar"
		"dano", "goteira": return "consertar"
		"resto": return "recolher"
		"guardar", "queimar": return tipo
	return "outros"


func _conferir_linhas(estado: String, expandida: bool, imagem: Image) -> Dictionary:
	var abertas := {}
	for prova: Node in local.provas:
		var grupo := _grupo(str(prova.tipo))
		abertas[grupo] = int(abertas.get(grupo, 0)) + 1
	var fechadas := {}
	for prova: Dictionary in local.fechadas:
		var grupo := _grupo(str(prova.tipo))
		fechadas[grupo] = int(fechadas.get(grupo, 0)) + 1
	var regioes: Array[Rect2] = []
	var resultados := {}
	for grupo: String in GRUPOS:
		if not local.hud._linhas.has(grupo):
			erros.append("%s: falta a linha de %s" % [estado, grupo])
			continue
		var linha: Dictionary = local.hud._linhas[grupo]
		var raiz: Control = linha.raiz
		var restam := int(abertas.get(grupo, 0))
		var feitas := int(fechadas.get(grupo, 0))
		var total := restam + feitas
		if total == 0:
			if raiz.is_visible_in_tree():
				erros.append("%s: grupo fora do contrato visível (%s)" % [estado, grupo])
			continue
		var regiao := raiz.get_global_rect()
		if not raiz.is_visible_in_tree() or not root.get_visible_rect().encloses(regiao):
			erros.append("%s: linha de %s fora do campo visível" % [estado, grupo])
		for anterior in regioes:
			if raiz.get_rect().intersects(anterior):
				erros.append("%s: sobreposição na linha de %s" % [estado, grupo])
		regioes.append(raiz.get_rect())
		var percentual := roundi(100.0 * feitas / total)
		if restam > 0 and feitas > 0:
			percentual = clampi(percentual, 1, 99)
		var rotulo: Label = linha.percentual
		if not rotulo.is_visible_in_tree() or rotulo.text.strip_edges() != "%d%%" % percentual:
			erros.append("%s: %s precisa mostrar %d%%, mostrou %s" % [estado, grupo, percentual, rotulo.text])
		if not is_zero_approx(rotulo.get_global_transform().get_rotation()) or rotulo.get_theme_font_size("font_size") < 17:
			erros.append("%s: percentual de %s precisa ficar alinhado e legível" % [estado, grupo])
		for campo: Node in raiz.get_children():
			if campo is Label and campo != linha.nome and campo != rotulo:
				erros.append("%s: %s tem um rótulo além do nome e do percentual" % [estado, grupo])
		var barra: ColorRect = linha.barra
		var largura := barra.size.x if barra.is_visible_in_tree() else 0.0
		var trilho := barra.get_parent() as Control
		var cheia := trilho.size.x
		if cheia <= 0.0 or absf(largura - cheia * feitas / total) > 1.0:
			erros.append("%s: largura da barra de %s (%s de %s, %d%%)" % [estado, grupo, largura, cheia, percentual])
		var nome := str(root.get_node("Txt").t("hud_cat_" + grupo))
		if not linha.nome.is_visible_in_tree() or str(linha.nome.text) != nome:
			erros.append("%s: nome traduzido ausente em %s" % [estado, grupo])
		for campo: Label in [linha.nome, rotulo]:
			var fonte := campo.get_theme_font("font")
			var largura_texto := fonte.get_string_size(campo.text, HORIZONTAL_ALIGNMENT_LEFT, -1, campo.get_theme_font_size("font_size")).x
			if largura_texto > campo.size.x:
				erros.append("%s: texto excede a caixa em %s (%s)" % [estado, grupo, campo.text])
			for letra in campo.text:
				if not fonte.has_char(letra.unicode_at(0)):
					erros.append("%s: a fonte não contém %s" % [estado, letra])
		var tinta := _tinta_no_quadrinho(raiz, imagem)
		if (tinta > 0) != (restam == 0):
			erros.append("%s: marca de conferência divergente para %s (%d pixels de tinta)" % [estado, grupo, tinta])
		resultados[grupo] = {"abertas": restam, "fechadas": feitas, "percentual": percentual,
			"largura": largura, "largura_cheia": cheia, "nome": linha.nome.text, "expandida": expandida,
			"pixels_conferencia": tinta}
	return resultados


func _tinta_no_quadrinho(linha: Control, imagem: Image) -> int:
	if imagem == null:
		return 0
	var escala := Vector2(imagem.get_size()) / root.get_visible_rect().size
	var origem := linha.get_global_transform_with_canvas()
	var canto := Vector2i((origem * Vector2(0, 3) * escala).floor())
	var fim := Vector2i((origem * Vector2(9, 12) * escala).ceil())
	var pixels := 0
	for y in range(canto.y, fim.y):
		for x in range(canto.x, fim.x):
			var cor := imagem.get_pixel(x, y)
			if cor.r > 0.36 and cor.r > 2.1 * cor.g and cor.r > 1.65 * cor.b:
				pixels += 1
	return pixels


func _finalizar() -> void:
	var arquivo := FileAccess.open(pasta.path_join(idioma + "-resultado.json"), FileAccess.WRITE)
	if arquivo != null:
		arquivo.store_string(JSON.stringify({"idioma": idioma, "etapas": etapas, "erros": erros}, "\t") + "\n")
	else:
		erros.append("Falha ao gravar o resultado.")
	for erro: String in erros:
		push_error(erro)
	quit(0 if erros.is_empty() else 1)
