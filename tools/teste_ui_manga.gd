extends SceneTree
## Executar com --script ../tools/teste_ui_manga.gd -- --lab-sem-save --lab-jump=abertura --lab-lang=pt

func _initialize() -> void:
	_testar.call_deferred()

func _apertar(tecla: Key) -> void:
	for baixo in [true,false]:
		var ev := InputEventKey.new()
		ev.keycode = tecla
		ev.physical_keycode = tecla
		ev.pressed = baixo
		root.push_input(ev,true)
		await process_frame

func _testar() -> void:
	root.add_child(load("res://cenas/main.tscn").instantiate())
	for i in 6:
		await process_frame
	var jogo: Node = root.get_node("Jogo")
	var abertura: Control = jogo.tela
	assert(abertura.name == "Abertura")
	for i in 3:
		await _apertar(KEY_ENTER)
		assert(abertura._quadro == i+1)
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		var lang := "pt" if root.get_node("Txt").lang == 1 else "en"
		var arq := ProjectSettings.globalize_path("res://../evidencias/ui-agencia/abertura-%s.png" % lang)
		assert(root.get_texture().get_image().save_png(arq) == OK)
	await _apertar(KEY_ENTER)
	for i in 5:
		await process_frame
	assert(jogo.tela.name == "Escritorio" and jogo.abertura_vista)
	print("OK manga: quatro quadros, teclado e entrada no escritorio.")
	quit()
