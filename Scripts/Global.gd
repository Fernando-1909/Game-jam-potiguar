extends Node

# Mantém a fase atual durante as trocas de cena e reinicializações.
var fase_atual: int = 1

# Habilidades liberadas pela pena da fase 2
var pulo_duplo_liberado: bool = false
var dash_liberado: bool = false

func tem_pulo_duplo() -> bool:
	return fase_atual == 2 and pulo_duplo_liberado

func tem_dash() -> bool:
	return fase_atual == 2 and dash_liberado
