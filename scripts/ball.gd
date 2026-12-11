extends Node2D

var direction := Vector2.ZERO
var speed := 300.0
var max_speed := 5000.0
var ball_size := 32.0
var control_size := Vector2(32.0, 128.0)
var game_over := false
var bounces := 0
@export var counter_label: Label

func _ready() -> void:
	position = get_viewport_rect().size / 2.0
	var angle := deg_to_rad(randf_range(-45.0, 45.0))
	direction = Vector2.from_angle(angle)
	direction.x *= [-1.0, 1.0].pick_random()

func _process(delta: float) -> void:
	if game_over:
		return

	position += direction * speed * delta

	_bounce_off(get_tree().get_first_node_in_group("control") as Node2D, control_size)
	_bounce_off(get_tree().get_first_node_in_group("ai") as Node2D, control_size)

	var rect := get_viewport_rect()
	var min_x := rect.position.x + ball_size
	var max_x := rect.end.x - ball_size
	var min_y := rect.position.y + ball_size
	var max_y := rect.end.y - ball_size

	if position.x > max_x and direction.x > 0.0:
		position.x = max_x
		_end_game()
		return
	elif position.x < min_x and direction.x < 0.0:
		position.x = min_x
		_end_game()
		return

	if position.y > max_y and direction.y > 0.0:
		position.y = max_y
		direction.y = -direction.y
		count_bounce()
	elif position.y < min_y and direction.y < 0.0:
		position.y = min_y
		direction.y = -direction.y
		count_bounce()

func _bounce_off(target: Node2D, size: Vector2) -> void:
	if target == null:
		return

	var half_w := size.x * 0.5 + ball_size
	var half_h := size.y * 0.5 + ball_size
	var dx := global_position.x - target.global_position.x
	var dy := global_position.y - target.global_position.y
	if absf(dx) <= half_w and absf(dy) <= half_h:
		if absf(dx) / half_w > absf(dy) / half_h:
			if signf(dx) != signf(direction.x):
				global_position.x = target.global_position.x + signf(dx) * half_w
				direction.x = -direction.x
				count_bounce()
		else:
			if signf(dy) != signf(direction.y):
				global_position.y = target.global_position.y + signf(dy) * half_h
				direction.y = -direction.y
				count_bounce()

func count_bounce() -> void:
	bounces += 1
	speed = minf(speed * 1.05, max_speed)
	if counter_label != null:
		counter_label.text = str(bounces)

func _end_game() -> void:
	game_over = true
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
