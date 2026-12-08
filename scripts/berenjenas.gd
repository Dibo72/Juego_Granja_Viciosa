extends Area2D

const TIEMPO_RECOLECCION: float = 2.0

@export var offset_barra: Vector2 = Vector2(-35, -35)

var progreso: float = 0.0
var barra: ProgressBar
var dentro: bool = false
var jugador: CharacterBody2D
var sprite_jugador: Node2D

func _ready() -> void:
	barra = ProgressBar.new()
	barra.min_value = 0
	barra.max_value = 100
	barra.show_percentage = false
	barra.custom_minimum_size = Vector2(70, 10)
	barra.size = Vector2(70, 10)
	barra.z_index = 10
	barra.visible = false
	add_child(barra)

	jugador = get_parent().get_node_or_null("Jugador")
	if jugador != null:
		sprite_jugador = jugador.get_node_or_null("Jugador")

func _posicionar_barra() -> void:
	if sprite_jugador != null:
		barra.global_position = sprite_jugador.global_position + offset_barra
	elif jugador != null:
		barra.global_position = jugador.global_position + offset_barra

func _process(delta: float) -> void:
	if dentro and not Global.recolectando and Input.is_action_just_pressed("Interactuar"):
		Global.recolectando = true
		progreso = 0.0
		barra.value = 0
		_posicionar_barra()
		barra.visible = true

	if Global.recolectando and dentro:
		progreso += delta
		barra.value = (progreso / TIEMPO_RECOLECCION) * 100.0
		_posicionar_barra()

		if progreso >= TIEMPO_RECOLECCION:
			Global.monedas += Global.berenjenaMonedas
			Global.recolectando = false
			progreso = 0.0
			barra.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body == jugador or body.name == "Jugador":
		dentro = true

func _on_body_exited(body: Node2D) -> void:
	if body == jugador or body.name == "Jugador":
		dentro = false
		if Global.recolectando:
			Global.recolectando = false
			progreso = 0.0
			barra.visible = false
