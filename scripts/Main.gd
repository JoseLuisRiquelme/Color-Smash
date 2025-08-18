extends Node2D

@onready var hud = $UI            # Nodo CanvasLayer con el HUD
@onready var spawner = $ColorSpawner
@onready var game_timer = $Timer  # Timer real para llevar el tiempo
@onready var timer_label = $UI/HBoxContainer/TimerLabel

var score: int = 0
var target_color: String = ""

var time_left = 30 #segundos iniciales de la cuenta regresiva

func _ready():
	# Mostrar la UI desde el inicio
	hud.show()
	hud.update_score(0)
	hud.update_timer(0)
	hud.update_target("")

	# Conectar senhales
	spawner.block_spawned.connect(_on_block_spawned)
	game_timer.timeout.connect(_on_game_timer_timeout)

	# Iniciar juego con retraso de 3 segundos
	start_game_after_delay(3)

func start_game_after_delay(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
	start_game()

func start_game():
	# Escoger color objetivo inicial
	target_color = spawner.colors[randi() % spawner.colors.size()]
	hud.update_target(target_color)

	 # Iniciar spawner y timer real
	spawner.start_spawning()
	time_left = 30
	hud.update_timer(time_left)
	game_timer.start(1.0) # Timer de 1 segundo, modo repetitivo

func _on_block_spawned(block):
	# Cuando aparece un bloque, escuchar si es clickeado
	block.block_clicked.connect(_on_block_tapped)

func _on_block_tapped(color_name: String,block_node: Node):
	if color_name == target_color:
		score += 1
		hud.update_score(score)
		_show_effect(color_name)
		block_node.queue_free()
	else:
		print("Color incorrecto")

func _show_effect(color_name: String):
	var effect = Label.new()
	effect.text = "+1"
	effect.modulate = Color(color_name)
	effect.position = Vector2(200, 400)
	add_child(effect)

	var tween = create_tween()
	tween.tween_property(effect, "modulate:a", 0.0, 0.5)
	tween.tween_callback(effect.queue_free)

func _on_game_timer_timeout():
	# Aqui actualizamos el tiempo restante en la UI
	time_left -= 1
	hud.update_timer(time_left)
	if time_left <= 0:
		game_timer.stop()
		spawner.stop_spawning()
