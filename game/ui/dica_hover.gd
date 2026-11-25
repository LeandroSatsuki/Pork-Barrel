class_name DicaHover
extends Control
## Descrição só no hover (preferência do dono): papel pequeno que segue o mouse, lendo a meta "dica"
## ([título, texto]) do Control sob o cursor ou de um pai dele. Igual ao .dica do protótipo.

var _p: PanelContainer
var _t: Label
var _d: Label


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	z_index = 50
	_p = PanelContainer.new()
	_p.theme_type_variation = "Dica"
	_p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_p)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 1)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_p.add_child(v)
	_t = UI.txt("", "Display16", Vector2.ZERO, v)
	_d = UI.txt("", "Texto10", Vector2.ZERO, v)
	_d.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_d.custom_minimum_size = Vector2(150, 0)
	_p.visible = false


func _process(_delta: float) -> void:
	var c := get_viewport().gui_get_hovered_control()
	while c != null and not c.has_meta("dica"):
		c = c.get_parent() as Control
	if c == null:
		_p.visible = false
		return
	var m: Array = c.get_meta("dica")
	_t.text = str(m[0])
	_d.text = str(m[1])
	_d.visible = str(m[1]) != ""
	_p.visible = true
	_p.reset_size()
	var mp := get_local_mouse_position() + Vector2(10, 12)
	var tam := size
	if mp.x + _p.size.x > tam.x - 4:
		mp.x -= _p.size.x + 18
	if mp.y + _p.size.y > tam.y - 4:
		mp.y -= _p.size.y + 20
	_p.position = mp.round()
