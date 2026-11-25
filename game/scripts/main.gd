extends Node
## Ponto de entrada: entrega o controle ao gerenciador de telas (Jogo).

func _ready() -> void:
	Jogo.tela = self
	Jogo.iniciar()
