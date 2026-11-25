extends Control
## Abertura (r5, narrativa-r1 §3.1): o Barão Torresmo aos gritos com o Bartolomeu Pança, em visual novel.
## Toca no 1º "Jogar" da run; o botão "Pular" encerra. Falas em res://dados/narrativa.json ("abertura").


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var f := TextureRect.new()
	f.texture = UI.spr("mesa")
	f.stretch_mode = TextureRect.STRETCH_TILE
	f.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	f.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(f)
	var falas: Array = Narrativa.para_dialogo(Narrativa.episodio("abertura", Narrativa.abertura()), Jogo.pistas.size())
	var dl := Dialogo.cena(falas)
	add_child(dl)
	dl.terminou.connect(func() -> void:
		Jogo.abertura_vista = true
		Jogo.log_lab("LAB abertura fim")
		Jogo.ir("escritorio"))
