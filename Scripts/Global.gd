extends Node

# Mantém a fase atual durante as trocas de cena e reinicializações.
var fase_atual: int = 1

func tem_pulo_duplo() -> bool:
	return fase_atual == 2

func tem_dash() -> bool:
	return fase_atual == 2
