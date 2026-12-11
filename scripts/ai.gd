extends Node2D

@export var ball: Node2D


func _process(_delta: float) -> void:
	if ball == null:
		ball = get_tree().get_first_node_in_group("ball") as Node2D
	if ball != null:
		global_position.y = ball.global_position.y
