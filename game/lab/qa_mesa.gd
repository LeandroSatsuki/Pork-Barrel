extends Node
## Percorre a agência pela UI real, com dados descartáveis. --lab-sem-save obrigatório.
## --lab-quadros-ui=CAMINHO grava as telas da rodada em uma pasta existente.

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if not Jogo.lab.has("sem-save"):
		push_error("A QA da mesa exige --lab-sem-save.")
		get_tree().quit(1)
		return
	_rodar.call_deferred()


func _esperar(seg := 0.1) -> void:
	await get_tree().create_timer(seg).timeout
	await get_tree().process_frame


func _capturar(nome: String) -> void:
	for no: Node in Jogo.tela.find_children("*", "TextureRect", true, false):
		var imagem := no as TextureRect
		if imagem.is_visible_in_tree() and imagem.texture != null and imagem.texture.resource_path.begins_with("res://assets/identidade/"):
			if imagem.get_parent() is Control and not (imagem.get_parent() as Control).get_global_rect().grow(1).encloses(imagem.get_global_rect()):
				push_error("QA: imagem fora do quadro em %s, %s" % [nome, imagem.get_path()])
				get_tree().quit(1)
				return
	if Jogo.lab.has("quadros-ui"):
		await RenderingServer.frame_post_draw
		var pasta := str(Jogo.lab["quadros-ui"])
		get_viewport().get_texture().get_image().save_png(pasta.path_join(nome + ".png"))


func _pressionar(raiz: Node, texto: String) -> void:
	for no: Node in raiz.find_children("*","Button",true,false):
		var b := no as Button
		if (b.text == texto or str(b.name) == texto) and b.is_visible_in_tree() and not b.disabled:
			b.grab_focus()
			b.pressed.emit()
			await _esperar()
			return
	push_error("QA: botao ausente " + texto + " em " + str(raiz.name))
	get_tree().quit(1)


func _esc() -> void:
	var ev := InputEventKey.new()
	ev.keycode = KEY_ESCAPE
	ev.pressed = true
	Input.parse_input_event(ev)
	await _esperar()
	ev.pressed = false
	Input.parse_input_event(ev)
	await _esperar()


func _rodar() -> void:
	Txt.lang = 1
	Jogo.economias = 1000
	Jogo.horas = 500
	Jogo.abertura_vista = true
	Jogo.ir("escritorio")
	await _esperar()
	await _capturar("escritorio")
	await _pressionar(Jogo.tela,"Armario")
	await _capturar("venda")
	await _pressionar(Jogo.tela,"L_balde")
	await _pressionar(Jogo.tela,"Comprar")
	assert(Jogo.nivel("balde") >= 0)
	await _esc()
	await _pressionar(Jogo.tela,"Coach")
	await _capturar("metas")
	await _pressionar(Jogo.tela,Txt.t("coach_pegar"))
	assert(Jogo.metas_ativas.size() == 1)
	await _esc()
	await _pressionar(Jogo.tela,"Carreira")
	await _capturar("carreira")
	await _pressionar(Jogo.tela,"Comprar")
	assert(Jogo.tem("lupa"))
	await _pressionar(Jogo.tela,Txt.t("nav_anotacoes"))
	await _esc()
	await _esc()
	await _pressionar(Jogo.tela,"Arquivo")
	assert(Jogo.tela.name == "Arquivo")
	await _esc()
	var vistos := Jogo.donos_vistos.duplicate()
	await _pressionar(Jogo.tela,"Contrato2")
	await _capturar("contrato")
	await _esc()
	assert(Jogo.donos_vistos == vistos)
	await _pressionar(Jogo.tela,"Contrato1")
	await _pressionar(Jogo.tela,"Assinar")
	await _esperar(3)
	var local: Node = Jogo.tela
	assert(local.name == "Local")
	if not local.iniciado:
		local.comecar()
	local.hud._inicio.hide()
	local.hud.pausar("QA")
	await _esperar()
	assert(get_tree().paused)
	await _capturar("pausa")
	await _pressionar(local.hud.pausa,Txt.t("nav_ajustes"))
	await _esc()
	assert(get_tree().paused and not is_instance_valid(local.hud._ajustes))
	await _pressionar(local.hud.pausa,Txt.t("continuar"))
	assert(not get_tree().paused)
	local.encerrar("sino")
	await _esperar(6)
	await _capturar("laudo")
	await _pressionar(local,Txt.t("nav_laudo"))
	assert(Jogo.dia == 1)
	await _capturar("clausula")
	await _pressionar(Jogo.tela,Txt.t("nav_aplicar"))
	assert(Jogo.tela.name == "Escritorio" and Jogo.clausulas.size() == 1)
	Jogo.comissoes = [100, 200, 300]
	Jogo.dia = 3
	Jogo.depois_do_laudo()
	await _esperar(0.6)
	await _pressionar(Jogo.tela,Txt.t("pular"))
	await _capturar("semana")
	await _pressionar(Jogo.tela,Txt.t("voltar"))
	assert(Jogo.tela.name == "Escritorio")
	print("QA MESA OK: loja, metas, RH, arquivo, ficha, assinatura, pausa, ajustes, laudo, clausula, fechamento e retorno.")
	get_tree().quit()
