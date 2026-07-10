extends Node2D

var cell_size = 40
var grid_pos : Vector2

func set_pos(x, y) :
	grid_pos = Vector2(x, y)

func _ready() -> void:
	position = grid_pos * cell_size
	
func _process(_delta: float) -> void:
	position = grid_pos * cell_size

func _on_area_entered(_area: Area2D) -> void:
	global.is_apple_eaten = true
	global.score += 1
	queue_free()
