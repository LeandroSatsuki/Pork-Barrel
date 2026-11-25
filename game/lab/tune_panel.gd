extends CanvasLayer
## Laboratory Game — LabTune: painel de ajuste ao vivo para o dono mexer no feel jogando.
## Ideia do "tweak panel" do Claude Code Game Studios (MIT), adaptada ao Godot.
##
## Instale como autoload "LabTune" (res://lab/tune_panel.gd). Só funciona em build de debug.
## Cada nó ajustável entra no grupo "lab_tunable" e expõe um Dictionary de números:
##   - pela meta "lab_tuning" com o nome da propriedade (ex.: set_meta("lab_tuning", "FEEL")), ou
##   - por uma propriedade chamada "tuning" ou "FEEL" (precisa ser `var`, não `const`).
## Se o nó tiver o método _on_tuning_changed(), ele é chamado a cada mudança (para recalcular derivados).
##
## F1 abre/fecha o painel. "Copiar" põe na área de transferência:
##   Ajustado no painel: <projeto>
##   max_speed 6.5
##   ...
## e o dono cola na conversa; o agente grava no arquivo de tuning (processes/rodada-com-o-dono.md).
## Teste sem janela: -- --lab-tune-test="max_speed=7.5,jump_height=2.4" aplica, imprime o texto e sai.
## Rodar com valores: -- --lab-tune-set="max_speed=7.5" aplica e segue o jogo (para medir com o LabProbe
## os valores que o dono colou antes de gravá-los no arquivo de tuning).

const TOGGLE_KEY := KEY_F1

var _panel: PanelContainer
var _list: VBoxContainer
var _originais: Dictionary = {}   # "nó:chave" -> valor inicial
var _alvos: Array = []            # [{node, prop, key}]


func _ready() -> void:
	layer = 128
	if not OS.is_debug_build():
		queue_free()
		return
	process_mode = Node.PROCESS_MODE_ALWAYS
	_montar_ui()
	_panel.visible = false
	if OS.get_cmdline_user_args().has("--lab-tune-show"):
		await get_tree().process_frame
		_panel.visible = true
		_recarregar()
	var teste: String = _arg("tune-test")
	var aplicar: String = _arg("tune-set")
	if not teste.is_empty() or not aplicar.is_empty():
		await get_tree().process_frame
		await get_tree().process_frame
		if not aplicar.is_empty():
			_aplicar_spec(aplicar)
			print("LabTune: valores aplicados para esta execução -> ", aplicar)
		if not teste.is_empty():
			_rodar_teste(teste)


func _arg(nome: String) -> String:
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--lab-%s=" % nome):
			return a.substr(("--lab-%s=" % nome).length())
	return ""


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and (event as InputEventKey).keycode == TOGGLE_KEY:
		_panel.visible = not _panel.visible
		if _panel.visible:
			_recarregar()
		get_viewport().set_input_as_handled()


func _prop_de(node: Node) -> String:
	if node.has_meta("lab_tuning"):
		return str(node.get_meta("lab_tuning"))
	for p: String in ["tuning", "FEEL"]:
		if typeof(node.get(p)) == TYPE_DICTIONARY:
			return p
	return ""


func _coletar() -> void:
	_alvos.clear()
	for node: Node in get_tree().get_nodes_in_group("lab_tunable"):
		var prop: String = _prop_de(node)
		if prop.is_empty():
			push_warning("LabTune: %s está em lab_tunable mas não expõe um Dictionary (tuning/FEEL/meta lab_tuning)" % node.name)
			continue
		var d: Dictionary = node.get(prop)
		if d.is_read_only():
			push_warning("LabTune: %s.%s é const (somente leitura); troque por var para ajustar" % [node.name, prop])
			continue
		for k: Variant in d.keys():
			if typeof(d[k]) in [TYPE_FLOAT, TYPE_INT]:
				_alvos.append({"node": node, "prop": prop, "key": str(k)})
				var id: String = "%s:%s" % [node.get_path(), k]
				if not _originais.has(id):
					_originais[id] = d[k]


func _montar_ui() -> void:
	_panel = PanelContainer.new()
	_panel.position = Vector2(16, 16)
	_panel.custom_minimum_size = Vector2(420, 0)
	add_child(_panel)
	var raiz := VBoxContainer.new()
	_panel.add_child(raiz)
	var titulo := Label.new()
	titulo.text = "Ajuste ao vivo (F1)"
	raiz.add_child(titulo)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(400, 360)
	raiz.add_child(scroll)
	_list = VBoxContainer.new()
	_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(_list)
	var botoes := HBoxContainer.new()
	raiz.add_child(botoes)
	var copiar := Button.new()
	copiar.text = "Copiar"
	copiar.pressed.connect(func() -> void:
		var t: String = texto_copiado()
		DisplayServer.clipboard_set(t)
		print(t))
	botoes.add_child(copiar)
	var restaurar := Button.new()
	restaurar.text = "Restaurar"
	restaurar.pressed.connect(_restaurar)
	botoes.add_child(restaurar)


func _recarregar() -> void:
	_coletar()
	for c: Node in _list.get_children():
		c.queue_free()
	for a: Dictionary in _alvos:
		var d: Dictionary = a.node.get(a.prop)
		var v: float = float(d[a.key])
		var id: String = "%s:%s" % [a.node.get_path(), a.key]
		var base: float = float(_originais.get(id, v))
		var linha := HBoxContainer.new()
		var nome := Label.new()
		nome.text = a.key
		nome.custom_minimum_size = Vector2(150, 0)
		linha.add_child(nome)
		var s := HSlider.new()
		s.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		s.min_value = 0.0 if base > 0.0 else (base * 2.0 if base < 0.0 else -1.0)
		s.max_value = base * 2.0 if base > 0.0 else (0.0 if base < 0.0 else 1.0)
		s.step = maxf(absf(base) / 100.0, 0.001)
		s.value = v
		linha.add_child(s)
		var val := Label.new()
		val.text = "%.3f" % v
		val.custom_minimum_size = Vector2(70, 0)
		linha.add_child(val)
		s.value_changed.connect(func(nv: float) -> void:
			_aplicar(a, nv)
			val.text = "%.3f" % nv)
		_list.add_child(linha)


func _aplicar(a: Dictionary, valor: float) -> void:
	var d: Dictionary = a.node.get(a.prop)
	d[a.key] = int(round(valor)) if typeof(d[a.key]) == TYPE_INT else valor
	if a.node.has_method("_on_tuning_changed"):
		a.node.call("_on_tuning_changed")


func _restaurar() -> void:
	_coletar()
	for a: Dictionary in _alvos:
		var id: String = "%s:%s" % [a.node.get_path(), a.key]
		if _originais.has(id):
			_aplicar(a, float(_originais[id]))
	_recarregar()


## Só os valores que mudaram desde que o jogo abriu.
func texto_copiado() -> String:
	_coletar()
	var linhas: PackedStringArray = ["Ajustado no painel: %s" % ProjectSettings.get_setting("application/config/name", "jogo")]
	for a: Dictionary in _alvos:
		var d: Dictionary = a.node.get(a.prop)
		var id: String = "%s:%s" % [a.node.get_path(), a.key]
		if _originais.has(id) and not is_equal_approx(float(_originais[id]), float(d[a.key])):
			linhas.append("%s %s" % [a.key, str(snappedf(float(d[a.key]), 0.0001))])
	if linhas.size() == 1:
		linhas.append("(nada mudou)")
	return "\n".join(linhas)


func _aplicar_spec(spec: String) -> void:
	_coletar()
	for par: String in spec.split(","):
		var kv: PackedStringArray = par.split("=")
		if kv.size() != 2:
			continue
		for a: Dictionary in _alvos:
			if a.key == kv[0].strip_edges():
				_aplicar(a, float(kv[1]))


func _rodar_teste(spec: String) -> void:
	_coletar()
	print("LabTune: %d valores ajustáveis" % _alvos.size())
	_aplicar_spec(spec)
	print(texto_copiado())
	get_tree().quit()
