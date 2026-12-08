extends Node2D

var radio: float = 80
var dialogo

func _ready() -> void:
	# cuadro de diálogo (por código)
	dialogo = preload("res://scripts/dialogo.gd").new()
	add_child(dialogo)

	# DIÁLOGO 1: al empezar el juego (solo la primera vez)
	if not Global.dialogo_inicio_visto:
		Global.dialogo_inicio_visto = true
		dialogo.mostrar([
			{"quien": "Yo", "texto": "¡Quiero recolectar berenjenas!"},
		])


func _process(delta: float) -> void:
	# mientras hay un diálogo, no se hace nada más
	if Global.dialogo_activo:
		return

	# DIÁLOGO 2: al llegar a 10 berenjenas (solo una vez)
	if Global.monedas >= 10 and not Global.dialogo_10_visto:
		Global.dialogo_10_visto = true
		dialogo.mostrar([
			{"quien": "Cavernícola", "texto": "¡Vaya, qué bien huelen esas berenjenas!"},
			{"quien": "Yo", "texto": "¿Tú crees? Llevo ya 10 recogidas."},
			{"quien": "Cavernícola", "texto": "Hay un dragón al que le encantan las berenjenas. Si se las llevas, puede darte recompensas a cambio."},
			{"quien": "Yo", "texto": "¿Un dragón? ¡Eso suena genial!"},
			{"quien": "Tienda", "texto": "¡Aquí se puede mejorar eso!!"},
		])
		return
	
	


func _on_cueva_1_body_entered(body: Node2D) -> void:
	if Global.cueva1:
		get_tree().change_scene_to_file("res://scenes/levels/Ruleta.tscn")


func _on_cueva_2_body_entered(body: Node2D) -> void:
	pass
	#if Global.cueva2:
		#get_tree().change_scene_to_file("res://scenes/levels/Mina.tscn")


func _on_cueva_3_body_entered(body: Node2D) -> void:
	pass
	#if Global.cueva3:
		#get_tree().change_scene_to_file("res://scenes/levels/Mina.tscn")


func _on_tienda_body_entered(body: Node2D) -> void:
	if Global.cueva1:
		get_tree().change_scene_to_file("res://scenes/levels/Tienda.tscn")
