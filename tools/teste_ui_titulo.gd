extends SceneTree
## Testa o caminho do teclado com autoloads e componentes reais da engine.
## Godot --headless --path game --script ../tools/teste_ui_titulo.gd -- --lab-sem-save
func _initialize() -> void:
	simular.call_deferred()

func tecla(k: Key) -> void:
	for down in [true,false]:
		var e := InputEventKey.new()
		e.keycode = k
		e.physical_keycode = k
		e.pressed = down
		root.push_input(e,true)
		await process_frame

func simular() -> void:
	root.add_child(load("res://cenas/main.tscn").instantiate())
	for i in 6:
		await process_frame
	var jogo: Node = root.get_node("Jogo")
	var t: Control = jogo.tela
	assert(root.gui_get_focus_owner().name == "m_jogar")
	await tecla(KEY_DOWN)
	assert(root.gui_get_focus_owner() == t.configs)
	await tecla(KEY_ENTER)
	assert(not t.pagina.visible)
	var idioma: int = root.get_node("Txt").lang
	await tecla(KEY_ENTER)
	assert(root.get_node("Txt").lang != idioma and root.gui_get_focus_owner() is Button)
	await tecla(KEY_TAB)
	assert(root.gui_get_focus_owner() is HSlider)
	var vol: float = jogo.volume
	await tecla(KEY_LEFT)
	assert(jogo.volume < vol)
	await tecla(KEY_ESCAPE)
	assert(t.pagina.visible and root.gui_get_focus_owner()==t.configs)
	await tecla(KEY_DOWN)
	await tecla(KEY_ENTER)
	assert(t.has_node("Creditos"))
	await tecla(KEY_ESCAPE)
	assert(root.gui_get_focus_owner()==t.creditos)
	await tecla(KEY_UP)
	await tecla(KEY_UP)
	await tecla(KEY_ENTER)
	for i in 3:
		await process_frame
	assert(jogo.tela.name=="Abertura")
	print("OK teclado: setas, Enter, Tab, Escape, volume, idioma, creditos e entrada")
	quit()
