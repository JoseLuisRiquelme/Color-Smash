extends Node2D

@export var spawn_interval: float = 1.0
@export var block_scene: PackedScene
@export var spawn_positions: Array[Vector2] = [
	Vector2(100, -50),
	Vector2(200, -50),
	Vector2(300, -50),
	Vector2(400, -50)]
@export var colors: Array[String] = ["red", "blue", "green", "yellow"]

signal block_spawned(block: Node2D)

var _time_passed: float = 0.0
var _spawning: bool = false  # Control de si el spawner está activo

func _process(delta: float) -> void:
	if not _spawning:
		return

	_time_passed += delta
	if _time_passed >= spawn_interval:
		_time_passed = 0.0
		spawn_block()

func spawn_block() -> void:
	if block_scene == null or spawn_positions.is_empty():
		return
	var block = block_scene.instantiate()
	var spawn_pos = spawn_positions[randi() % spawn_positions.size()]
	var block_color = colors[randi() % colors.size()]
	
	block.position = spawn_pos
	block.color_type = block_color
	
	 # Rotación aleatoria en múltiplos de 30° antihorario
	var random_rotation_step = randi() % 3  # 0, 1, 2 o 3
	block.rotation_degrees = random_rotation_step * -30

	# Cambiar la textura/color real según el tipo
	var sprite = block.get_node("Sprite")
	if sprite:
		match block_color:
			"red": sprite.modulate = Color(1, 0, 0)
			"blue": sprite.modulate = Color(0, 0, 1)
			"green": sprite.modulate = Color(0, 1, 0)
			"yellow": sprite.modulate = Color(1, 1, 0)

	block.connect("block_clicked", Callable(get_parent(), "_on_block_clicked"))
	add_child(block)
	emit_signal("block_spawned", block)

# --- NUEVAS FUNCIONES ---
func start_spawning() -> void:
	_spawning = true
	_time_passed = 0.0

func stop_spawning() -> void:
	_spawning = false
