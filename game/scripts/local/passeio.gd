class_name Passeio
extends Node
## r34b (D074): modo passeio para o dono navegar pelos cenários e printar, sem relógio nem laudo.
## Só existe com ?passeio=1 na URL do Web (ou --lab-passeio). Teclas: 1–5 trocam de cenário (Forja, Moinho,
## Torre, Porto, Mansão), T alterna P/M/G, M alterna cheia/baixa no Porto, C conserta tudo, H esconde a HUD
## (de novo: esconde também a linha de posição). Caiu do mundo (y < −20): volta ao ponto de partida.

const CENARIOS := ["forja", "moinho", "torre", "porto", "mansao"]
const TECLAS := [KEY_1, KEY_2, KEY_3, KEY_4, KEY_5]

var local: Node = null
var _camada: CanvasLayer
var _linha: Label
var _legenda: Label
var _hud_estado := 0   # 0: tudo; 1: só a linha; 2: nada



static func ativo() -> bool:
	return Jogo.lab.has("passeio")


## O tamanho com que o cenário nasce: G quando existe, senão M (Porto e Mansão), senão P.
static func dia_de(cen: String) -> int:
	for k: int in [2, 1, 0]:
		if Cenario.tem_tamanho(cen, ["P", "M", "G"][k]):
			return k
	return 0


## Prepara o Jogo para abrir o cenário no passeio (chamado no _ready do Jogo e a cada troca).
static func preparar(cen: String, dia: int) -> void:
	Jogo.lab["passeio"] = "true"
	Jogo.lab["sem-save"] = "true"
	Jogo.lab["cenario"] = cen
	Jogo.lab["jump"] = "local"
	Jogo.lab["dia"] = str(dia)
	Jogo.lab["contrato-seed"] = Jogo.lab.get("contrato-seed", "2")
	Jogo.dia = dia


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_camada = CanvasLayer.new()
	_camada.layer = 100
	add_child(_camada)
	_linha = Label.new()
	_linha.add_theme_font_size_override("font_size", 12)
	_linha.add_theme_color_override("font_color", Color(1, 1, 0.85))
	_linha.add_theme_color_override("font_outline_color", Color(0, 0, 0))
	_linha.add_theme_constant_override("outline_size", 4)
	_linha.position = Vector2(8, 4)
	_camada.add_child(_linha)
	_legenda = Label.new()
	_legenda.add_theme_font_size_override("font_size", 10)
	_legenda.add_theme_color_override("font_color", Color(1, 1, 1))
	_legenda.add_theme_color_override("font_outline_color", Color(0, 0, 0))
	_legenda.add_theme_constant_override("outline_size", 5)
	_legenda.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_legenda.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	_legenda.text = "TOUR: 1-5 map (Forge, Mill, Tower, Port, Manor)   T size\nM tide (Port)   C fix all   H hide HUD\n" \
		+ "PASSEIO: 1-5 mapa (Forja, Moinho, Torre, Porto, Mansao)   T tamanho\nM mare (Porto)   C consertar tudo   H esconder HUD"
	_legenda.position = Vector2(-_legenda.get_minimum_size().x * 0.5, 60)
	_camada.add_child(_legenda)
	if local and local.hud and local.hud.relogio:
		local.hud.relogio.text = "TOUR"


var _t0 := Time.get_ticks_msec()


func _process(_delta: float) -> void:
	# relógio de parede: antes do clique de começar o jogo fica parado (escala de tempo 0)
	_linha.position.y = get_viewport().get_visible_rect().size.y - 18
	if _legenda.visible and Time.get_ticks_msec() - _t0 > 3000:
		_legenda.visible = false
	if local == null or not is_instance_valid(local) or local.jog == null:
		return
	var jog: Node3D = local.jog
	if jog.global_position.y < -20.0:
		jog.global_position = local.sala.spawn
		if jog is CharacterBody3D:
			(jog as CharacterBody3D).velocity = Vector3.ZERO
	if local.hud and local.hud.relogio:
		local.hud.relogio.text = "TOUR"
	var cam := get_viewport().get_camera_3d()
	var olha := Vector3.ZERO
	if cam:
		olha = -cam.global_basis.z
	var c: Dictionary = Jogo.contrato
	var p := jog.global_position
	_linha.text = "%s %s  %s  pos (%.2f, %.2f, %.2f)  olha (%.2f, %.2f, %.2f)%s" % [
		str(Jogo.lab.get("cenario", "")), str(c.get("tamanho", "")), Jogo.BUILD, p.x, p.y, p.z, olha.x, olha.y, olha.z,
		("  mare " + ("cheia" if local.mare.cheia() else "baixa")) if local.mare != null and local.mare.has_method("cheia") else ""]


func _unhandled_input(ev: InputEvent) -> void:
	if not (ev is InputEventKey) or not ev.pressed or ev.echo:
		return
	var k: int = (ev as InputEventKey).keycode
	var i := TECLAS.find(k)
	if i >= 0:
		var cen: String = CENARIOS[i]
		_trocar(cen, dia_de(cen))
		return
	match k:
		KEY_T:
			var cen2 := str(Jogo.lab.get("cenario", "forja"))
			var d := Jogo.dia
			for n in 3:
				d = (d + 1) % 3
				if Cenario.tem_tamanho(cen2, ["P", "M", "G"][d]):
					break
			_trocar(cen2, d)
		KEY_M:
			if local and local.mare != null:
				var t0 := float(Jogo.lab.get("mare-t0", "0")) + Feel.f("mare_ciclo") * 0.5
				Jogo.lab["mare-t0"] = str(t0)
		KEY_C:
			if local:
				for pv: Node in local.provas.duplicate():
					if pv is Dano and (pv as Dano).tipo == "dano" and not (pv as Dano).fechada:
						local.fechar(pv, "primo")
		KEY_H:
			_hud_estado = (_hud_estado + 1) % 3
			if local and local.hud:
				local.hud.visible = _hud_estado == 0
			_linha.visible = _hud_estado < 2


func _trocar(cen: String, dia: int) -> void:
	preparar(cen, dia)
	Jogo.novo_contrato()
	Jogo.ir("local")
