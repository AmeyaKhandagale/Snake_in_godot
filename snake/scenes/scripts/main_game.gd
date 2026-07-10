extends Node2D

var snake_tile_scene = preload("res://scenes/snake_tile.tscn")
var apple_scene = preload("res://scenes/apple.tscn")
var snake_tile
var apple
var snake
var tail
var dir_x
var dir_y
var dir_1
var dir_2
var apple_x
var apple_y
var game_end = false
var grow_snake = false
var is_valid_pos

func generate_apple() :
	snake = $Snake.get_children()
	apple = apple_scene.instantiate() as Node2D
	apple_x = randi_range(0, 15)
	apple_y = randi_range(0, 19)
	is_valid_pos = true
	for tile in snake :
		if tile.grid_pos == Vector2(apple_x, apple_y) :
			is_valid_pos = false
			break
	while not is_valid_pos :
		is_valid_pos = true
		apple_x = randi_range(0, 15)
		apple_y = randi_range(0, 19)
		for tile in snake :
			if tile.grid_pos == Vector2(apple_x, apple_y) :
				is_valid_pos = false
				break
	apple.set_pos(apple_x, apple_y)
	$Apples.add_child(apple)

func update_snake_pos() :
	snake = $Snake.get_children()
	for i in range(len(snake)) :
		if i == 0 :
			dir_x = Input.get_axis("snake_left", "snake_right")
			dir_y = Input.get_axis("snake_up", "snake_down")
			if (dir_x == 0 and dir_y != 0) or (dir_x != 0 and dir_y == 0) :
				if abs(snake[i].direction.x - dir_x) != 2 :
					snake[i].direction.x = dir_x
				if abs(snake[i].direction.y - dir_y) != 2 :
					snake[i].direction.y = dir_y
		elif i == len(snake) - 1 and grow_snake :
			snake_tile = snake_tile_scene.instantiate() as Area2D
			snake_tile.set_pos(snake[i].grid_pos.x - snake[i].direction.x, snake[i].grid_pos.y - snake[i].direction.y)
			$Snake.add_child(snake_tile)
			generate_apple()
			snake[i].direction = snake[i - 1].grid_pos - snake[i].grid_pos
			grow_snake = false
		else :
			snake[i].direction = snake[i - 1].grid_pos - snake[i].grid_pos

func update_snake_length() :
	if global.is_apple_eaten :
		grow_snake = true
		$AudioStreamPlayer.play()
		global.is_apple_eaten = false

func update_snake_graphics() :
	snake = $Snake.get_children()
	for i in range(len(snake)) :
		if i == 0 :
			dir_2 = snake[i].grid_pos - snake[i + 1].grid_pos
			if dir_2 == Vector2(1, 0) :
				snake[i].frame = 2
			elif dir_2 == Vector2(-1, 0) :
				snake[i].frame = 11
			elif dir_2 == Vector2(0, 1) :
				snake[i].frame = 3
			elif dir_2 == Vector2(0, -1) :
				snake[i].frame = 10
		elif i == len(snake) - 1 :
			dir_1 = snake[i - 1].grid_pos - snake[i].grid_pos
			if dir_1 == Vector2(1, 0) :
				snake[i].frame = 0
			elif dir_1 == Vector2(-1, 0) :
				snake[i].frame = 1
			elif dir_1 == Vector2(0, 1) :
				snake[i].frame = 8
			elif dir_1 == Vector2(0, -1) :
				snake[i].frame = 9
		else :
			dir_1 = snake[i - 1].grid_pos - snake[i].grid_pos
			dir_2 = snake[i].grid_pos - snake[i + 1].grid_pos
			if dir_1.x == dir_2.x and dir_1.x != 0 :
				snake[i].frame = 4
			elif dir_1.y == dir_2.y and dir_1.y != 0 :
				snake[i].frame = 12
			elif dir_1 == Vector2(-1, 0) :
				if dir_2 == Vector2(0, 1) :
					snake[i].frame = 14
				elif dir_2 == Vector2(0, -1) :
					snake[i].frame = 6
			elif dir_1 == Vector2(1, 0) :
				if dir_2 == Vector2(0, 1) :
					snake[i].frame = 13
				elif dir_2 == Vector2(0, -1) :
					snake[i].frame = 5
			elif dir_1 == Vector2(0, -1) :
				if dir_2 == Vector2(1, 0) :
					snake[i].frame = 14
				elif dir_2 == Vector2(-1, 0) :
					snake[i].frame = 13
			elif dir_1 == Vector2(0, 1) :
				if dir_2 == Vector2(1, 0) :
					snake[i].frame = 6
				elif dir_2 == Vector2(-1, 0) :
					snake[i].frame = 5

func update_snake() :
	update_snake_pos()
	update_snake_length()
	update_snake_graphics()

func check_snake_overlap() :
	snake = $Snake.get_children()
	for i in range(len(snake)) :
		for j in range(len(snake)) :
			if i != j :
				if snake[i].grid_pos == snake[j].grid_pos :
					game_end = true

func _ready() -> void:
	generate_apple()

func _process(_delta: float) -> void:
	update_snake()
	check_snake_overlap()
	$CanvasLayer/Label.text = "Score : " + str(global.score)
	if game_end :
		get_tree().change_scene_to_file("res://scenes/title.tscn")


func _on_snake_pos_update_timer_timeout() -> void:
	snake = $Snake.get_children()
	for i in range(len(snake)) :
		snake[i].grid_pos += snake[i].direction
