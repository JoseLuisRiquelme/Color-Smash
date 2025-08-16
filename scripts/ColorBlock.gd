extends Area2D

# Variables exportadas para configurar en el editor
@export var speed: float = 200.0
@export var color_type: String

signal block_clicked(block_color: String, block_node: Node)

func _process(delta: float) -> void:
	# Movimiento hacia abajo
	position.y += speed * delta
	
	# Si el bloque sale de la pantalla, se elimina
	if position.y > get_viewport_rect().size.y + 50:
		queue_free()

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		emit_signal("block_clicked", color_type,self)
	
