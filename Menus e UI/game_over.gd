extends CanvasLayer

# Altere este caminho no Inspetor para a sua cena de Menu Principal
@export_file("*.tscn") var cena_menu_inicial: String = "res://menu.tscn"

func _ready() -> void:
	# Permite que o Game Over continue processando durante a pausa.
	process_mode = Node.PROCESS_MODE_ALWAYS
	add_to_group("game_over")
	hide()

func game_over() -> void:
	show()
	get_tree().paused = true

func _on_reiniciar_pressed() -> void:
	# A variável Global.fase_atual não é alterada aqui.
	# Assim, reload_current_scene() recarrega a fase em que o jogador morreu.
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_sair_pressed() -> void:
	get_tree().paused = false
	if cena_menu_inicial != "" and ResourceLoader.exists(cena_menu_inicial):
		get_tree().change_scene_to_file(cena_menu_inicial)
	else:
		push_error("Caminho do Menu Inicial inválido. Configure no Inspetor do GameOver!")
