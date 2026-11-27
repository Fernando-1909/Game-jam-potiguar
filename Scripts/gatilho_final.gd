extends Area2D

@export_file("*.tscn") var cena_final: String = "res://Cenas do jogo/final_cutscene.tscn"
const CENA_FASE_2: String = "res://Cenas do jogo/fase2.tscn"

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.name != "Player" and not body.is_in_group("player"):
		return

	# O gatilho que encerra a fase 1 agora leva o jogador à fase 2.
	if Global.fase_atual == 1:
		Global.fase_atual = 2
		get_tree().change_scene_to_file(CENA_FASE_2)
		return

	# Ao concluir a fase 2, segue para a cutscene de encerramento já existente.
	if Global.fase_atual == 2:
		CutsceneTexto.modo_introducao = false
		get_tree().change_scene_to_file(cena_final)
