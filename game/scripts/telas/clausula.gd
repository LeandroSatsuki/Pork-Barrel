extends Control
## Tela 5 — Cláusula: escolher 1 de 3 cartas sorteadas de 6 (GDD §6). Vale até o fim da semana.

const Mesa := preload("res://scripts/telas/mesa_ui.gd")
var opcoes: Array = []
var escolhida := false


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	UI.tela_base(self, UI.cor("fundo"))
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([Jogo.run_seed, Jogo.semana, Jogo.dia, "clausula"])
	var livres: Array = Jogo.CLAUSULAS.filter(func(x: String) -> bool: return not Jogo.clausulas.has(x))
	var n_cartas := Feel.i("lareira_clausulas") if Jogo.tem("lareira") else 3   # r12: Escritório com Lareira
	if livres.size() < n_cartas:
		livres = Jogo.CLAUSULAS.duplicate()
	while opcoes.size() < n_cartas:
		var k: String = livres[rng.randi_range(0, livres.size() - 1)]
		if not opcoes.has(k):
			opcoes.append(k)
	var palco := UI.palco(self)
	Mesa.cabecalho(palco, Txt.t("escolha_clausula"), Txt.t("semana", Jogo.semana))
	var largura := int((612 - (opcoes.size()-1)*8)/float(opcoes.size()))
	for k in opcoes.size():
		var id: String = opcoes[k]
		var papel := Mesa.folha(palco, Rect2(14 + k * (largura + 8), 63, largura, 234))
		Mesa.texto(papel, "%02d" % (k + 1), Rect2(10, 7, largura - 20, 21), 8, UI.cor("tinta_fraca"))
		Mesa.texto(papel, Txt.t("c_"+id), Rect2(10, 34, largura - 20, 54), 16, UI.cor("tinta"), true)
		Mesa.bloco(papel, Rect2(10, 96, largura - 20, 1), UI.cor("tinta"))
		Mesa.texto(papel, Txt.t("c_"+id+"_d"), Rect2(10, 102, largura - 20, 78), 8, UI.cor("tinta"), true)
		var b := Mesa.botao(papel, Txt.t("nav_aplicar"), Rect2(8, 193, largura - 16, 31), _escolher.bind(k))
		if k == 0:
			b.grab_focus()
	if not Jogo.resultado.is_empty():
		Mesa.texto(palco, Txt.t("comissao", [Jogo.comissao_pct()]) + "   +"+str(Jogo.resultado.get("comissao", 0)), Rect2(16, 311, 610, 30), 8, UI.cor("papel"))


func _escolher(k: int) -> void:
	if escolhida:
		return
	escolhida = true
	Som.tocar("selo")
	Jogo.escolher_clausula(opcoes[k])


func _unhandled_input(event: InputEvent) -> void:
	for k in mini(opcoes.size(), 3):
		if event.is_action_pressed("card_%d" % (k + 1)):
			_escolher(k)
