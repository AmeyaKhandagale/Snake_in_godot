extends Area2D

var snake_tile_scene = preload("res://scenes/snake_tile.tscn")
var snake_tile
var cell_size = 40
var grid_pos : Vector2
var direction : Vector2
var frame = 7

func set_pos(x, y) :
	grid_pos = Vector2(x, y)
	position = grid_pos * cell_size

func _ready() -> void:
	direction = Vector2(-1, 0)
	grid_pos = position / cell_size

func _process(_delta: float) -> void:
	position = grid_pos * cell_size
	$Sprite2D.frame = frame
	if grid_pos.x < 0 or grid_pos.x > 15 or grid_pos.y < 0 or grid_pos.y > 19 :
		get_tree().change_scene_to_file("res://scenes/title.tscn")
