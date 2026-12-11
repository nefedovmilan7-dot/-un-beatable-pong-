extends Node2D

func _ready() -> void:

func _process(_delta: float) -> void:
	position.y = get_global_mouse_position().y
