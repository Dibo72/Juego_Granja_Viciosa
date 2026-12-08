extends CharacterBody2D
class_name jugador

@export var speed: float = 320.0
@export var fondo: Sprite2D

func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	if Global.dialogo_activo or Global.recolectando:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	var direccion := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direccion * speed
	move_and_slide()
