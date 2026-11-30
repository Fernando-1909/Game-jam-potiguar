extends Node2D

@onready var objetos_realidade: Node2D = get_node_or_null("ObjetosRealidade")
@onready var objetos_sonho: Node2D = get_node_or_null("ObjetosSonho")
@onready var ambiente: CanvasModulate = get_node_or_null("Ambiente")

var esta_sonhando: bool = false
var pode_alternar: bool = true

@export var tempo_espera_alternancia: float = 0.3

const COR_REALIDADE = Color(0.501, 0.501, 0.501, 1.0)
const COR_SONHO = Color(0.898, 0.306, 0.98, 1.0)

func _ready() -> void:
	Global.fase_atual = 2
	add_to_group("fase_atual")
	aplicar_estado(false)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Sair"):
		Global.pulo_duplo_liberado = false
		Global.dash_liberado = false
		get_tree().change_scene_to_file("res://Menus e UI/menu_principal.tscn")

func alternar_estado() -> void:
	if not pode_alternar:
		return

	var jogador = get_node_or_null("Player")

	if jogador and jogador.has_method("esta_obstruido_na_camada"):
		var mascara_destino = 4 if not esta_sonhando else 2

		if jogador.esta_obstruido_na_camada(mascara_destino):
			if jogador.has_method("exibir_aviso_obstrucao"):
				jogador.exibir_aviso_obstrucao("Caminho bloqueado na outra dimensão!")
			return

	esta_sonhando = !esta_sonhando
	pode_alternar = false
	aplicar_estado(true)

	await get_tree().create_timer(tempo_espera_alternancia).timeout
	pode_alternar = true

func aplicar_estado(animado: bool = true) -> void:
	if is_instance_valid(objetos_realidade):
		objetos_realidade.visible = !esta_sonhando
	if is_instance_valid(objetos_sonho):
		objetos_sonho.visible = esta_sonhando

	var jogador = get_node_or_null("Player")
	if jogador and jogador.has_method("atualizar_modo_sonho"):
		jogador.atualizar_modo_sonho(esta_sonhando)

	if not is_instance_valid(ambiente):
		return

	var cor_alvo = COR_SONHO if esta_sonhando else COR_REALIDADE

	if animado:
		var tween = create_tween()
		tween.tween_property(ambiente, "color", cor_alvo, 0.3)
	else:
		ambiente.color = cor_alvo
