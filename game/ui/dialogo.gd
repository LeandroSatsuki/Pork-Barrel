class_name Dialogo
extends Control
## Cena de diálogo estilo visual novel (r5, reutilizável): retrato à esquerda ou à direita, balão de papel,
## texto aparecendo rápido (o clique completa e depois avança), troca de expressão por fala e tremidinha
## no retrato quando a expressão é "grita" ou "furioso". Retratos em res://ui/retratos/<quem>_<expr>.png.
## Modos: "cena" (tela escurecida, retrato 2x, botão Pular), "balao" (pequeno, posicionado por quem chama;
## passivo: não pega clique e fica na tela).

signal terminou

const DIREITA := ["hogsworth", "rosana", "gato"]     # quem fala do lado direito
const TREME := ["grita", "furioso"]

var falas: Array = []          # [{quem, expr, texto (já no idioma, com {kw})}]
var modo := "cena"
var area := Rect2(0, 0, 640, 360)   # no modo balão: retângulo do balão (o retrato fica em cima, à esquerda)
var _i := -1
var _palco: Control
var _ret: TextureRect
var _ret_base := Vector2.ZERO
var _nome: Label
var _rt: RichTextLabel
var _balao: Control
var _treme := 0.0
var _ratio := 0.0
var _espera := 0.0   # efeito pausa_ms: o texto só começa depois


static func cena(lista: Array) -> Dialogo:
	var dl := Dialogo.new()
	dl.falas = lista
	return dl


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	if modo == "cena":
		var esc := ColorRect.new()
		esc.color = UI.cor("contorno") * Color(1, 1, 1, 0.55)
		esc.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		esc.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(esc)
		mouse_filter = Control.MOUSE_FILTER_STOP
	else:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
	_palco = UI.palco(self)
	_ret = TextureRect.new()
	_ret.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_ret.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ret.stretch_mode = TextureRect.STRETCH_SCALE
	_palco.add_child(_ret)
	var b := Rect2(24, 262, 592, 86) if modo == "cena" else area
	_balao = UI.papel9(b, "papel9", _palco)
	_nome = UI.txt("", "Display20" if modo == "cena" else "Display16", Vector2(10, -2), _balao)
	_rt = RichTextLabel.new()
	_rt.bbcode_enabled = true
	_rt.scroll_active = false
	_rt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_rt.position = Vector2(10, 20 if modo == "cena" else 15)
	_rt.size = b.size - Vector2(20, 24 if modo == "cena" else 17)
	if modo != "cena":
		_rt.add_theme_font_size_override("normal_font_size", 12)   # r13: Pixelify nítida em 12
	_balao.add_child(_rt)
	if modo == "cena":
		var pular := UI.papel9(Rect2(560, 8, 72, 20), "papel9", _palco)
		var lp := UI.txt(Txt.t("pular"), "Display16", Vector2(0, -2), pular)
		lp.size = Vector2(72, 20)
		lp.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		pular.mouse_filter = Control.MOUSE_FILTER_STOP
		pular.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		pular.gui_input.connect(func(ev: InputEvent) -> void:
			if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed:
				accept_event()
				_fim())
	_proxima()


func _proxima() -> void:
	_i += 1
	if _i >= falas.size():
		_fim()
		return
	var f: Dictionary = falas[_i]
	var quem := str(f.get("quem", ""))
	var expr := str(f.get("expr", ""))
	var tex: Texture2D = load("res://ui/retratos/%s_%s.png" % [quem, expr]) if ResourceLoader.exists("res://ui/retratos/%s_%s.png" % [quem, expr]) else null
	_ret.texture = tex
	var ef: Dictionary = f.get("efeito", {})
	var esc := 2 if modo == "cena" else 1
	if ef.has("zoom"):
		esc = maxi(1, int(round(esc * float(ef["zoom"]))))   # zoom em escala inteira (pixel)
	_ret.size = Vector2(64, 64) * esc
	if modo == "cena":
		_ret_base = Vector2(616 - 64 * esc if quem in DIREITA else 24, 262 - 64 * esc + 4)
	else:
		_ret_base = area.position + Vector2(0, -64 + 3)
	_ret.position = _ret_base
	_nome.text = str(f.get("nome", ""))
	_rt.text = Narrativa.bbcode(str(f.get("texto", "")))
	_ratio = 0.0
	_rt.visible_ratio = 0.0
	_treme = 0.35 if (expr in TREME or bool(ef.get("tremor", false))) else 0.0
	_espera = float(ef.get("pausa_ms", 0)) / 1000.0
	if not ef.is_empty() or _i == 0:
		Jogo.log_lab("LAB dialogo fala=%d quem=%s expr=%s efeito=%s retrato=%s esc=%d" % [_i, quem, expr, JSON.stringify(ef), tex != null, esc])
	if ef.has("som"):
		Som.tocar(str(ef["som"]))
	elif expr in TREME:
		Som.tocar("carimbo", 1.4, -10.0)


func _process(delta: float) -> void:
	if _i < 0 or _i >= falas.size():
		return
	var n := maxi(_rt.get_total_character_count(), 1)
	if _espera > 0.0:
		_espera -= delta
	elif _ratio < 1.0:
		_ratio = minf(1.0, _ratio + delta * Feel.f("dialogo_cps") / n)
		_rt.visible_ratio = _ratio
	if _treme > 0.0:
		_treme -= delta
		var o := Vector2(1 if int(_treme * 40.0) % 2 == 0 else -1, 0)
		_ret.position = _ret_base + (o if _treme > 0.0 else Vector2.ZERO)


func avancar() -> void:
	if _ratio < 1.0:
		_ratio = 1.0
		_rt.visible_ratio = 1.0
	else:
		_proxima()


func _gui_input(event: InputEvent) -> void:
	if modo == "cena" and event is InputEventMouseButton and (event as InputEventMouseButton).pressed:
		accept_event()
		avancar()


func _unhandled_input(event: InputEvent) -> void:
	if modo == "cena" and event.is_action_pressed("confirmar"):
		get_viewport().set_input_as_handled()
		avancar()


func _fim() -> void:
	if modo == "cena":
		terminou.emit()
		queue_free()
	else:
		_ratio = 1.0
		_rt.visible_ratio = 1.0
		terminou.emit()


## Converte uma fala da narrativa.json para o formato do diálogo (nome do falante incluído).
static func fala(quem: String, expr: String, par: Variant, efeito: Variant = {}) -> Dictionary:
	var nome := ""
	match quem:
		"hogsworth": nome = Txt.t("n_hogsworth")
		"bart": nome = Txt.t("n_bart")
		"rosana", "juninho", "gato": nome = Txt.t("n_" + quem)
		_:
			nome = Narrativa.t(Narrativa.segurado(quem).get("nome", quem))
	return {"quem": quem, "expr": expr, "nome": nome, "texto": Narrativa.t(par), "efeito": efeito if efeito is Dictionary else {}}
