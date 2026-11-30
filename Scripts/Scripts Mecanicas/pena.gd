extends Area2D

func _ready() -> void:
	# Se já pegou a pena antes (ex: morreu e a fase recarregou), ela não reaparece
	if Global.pulo_duplo_liberado and Global.dash_liberado:
		queue_free()
		return

	body_entered.connect(_ao_entrar_corpo)

	# Flutuadinha só pra dar vida (opcional, pode apagar esse bloco)
	var tween = create_tween().set_loops()
	tween.tween_property($Sprite2D, "position:y", -4.0, 0.8).as_relative().set_trans(Tween.TRANS_SINE)
	tween.tween_property($Sprite2D, "position:y", 4.0, 0.8).as_relative().set_trans(Tween.TRANS_SINE)

func _ao_entrar_corpo(corpo: Node2D) -> void:
	if not corpo.has_method("atualizar_modo_sonho"):
		return  # não é o player

	Global.pulo_duplo_liberado = true
	Global.dash_liberado = true

	if corpo.has_method("exibir_aviso_obstrucao"):
		corpo.exibir_aviso_obstrucao("Pena coletada: pulo duplo e dash liberados!")

	queue_free()
