extends Node

# Wave system for spawning enemies
var current_wave = 0
var enemies_in_wave = 5
var wave_timer = 0
var wave_duration = 30  # Seconds between waves

var boss_spawn_interval = 120  # Every 2 minutes
var time_in_level = 0
var bosses_spawned = 0

var enemy_scene = preload("res://scenes/enemy.tscn")
var boss_scene = preload("res://scenes/boss.tscn")

var player: Node2D = null

func _ready():
	pass

func _process(delta):
	if GameManager.instance.level_active:
		time_in_level += delta
		wave_timer += delta
		
		# Spawn boss every 2 minutes
		if int(time_in_level) % 120 == 0 and bosses_spawned < 4:
			spawn_boss()
		
		# Spawn regular waves
		if wave_timer >= wave_duration:
			spawn_wave()
			wave_timer = 0

func spawn_wave():
	current_wave += 1
	var enemies_to_spawn = enemies_in_wave + (current_wave * 2)  # Increases with waves
	
	for i in range(enemies_to_spawn):
		spawn_enemy()

func spawn_enemy():
	if enemy_scene:
		var enemy = enemy_scene.instantiate()
		enemy.global_position = get_random_spawn_position()
		if player:
			enemy.set_player(player)
		add_child(enemy)

func spawn_boss():
	bosses_spawned += 1
	if boss_scene:
		var boss = boss_scene.instantiate()
		boss.global_position = Vector2(640, 360)
		boss.is_boss = true
		boss.difficulty = 1 if bosses_spawned <= 2 else 2  # First 2 easier, last 2 harder
		if player:
			boss.set_player(player)
		add_child(boss)

func get_random_spawn_position() -> Vector2:
	# Spawn at edges of screen
	var screen_size = get_viewport_rect().size
	var side = randi() % 4
	var pos = Vector2.ZERO
	
	match side:
		0:  # Top
			pos = Vector2(randf_range(0, screen_size.x), -50)
		1:  # Bottom
			pos = Vector2(randf_range(0, screen_size.x), screen_size.y + 50)
		2:  # Left
			pos = Vector2(-50, randf_range(0, screen_size.y))
		3:  # Right
			pos = Vector2(screen_size.x + 50, randf_range(0, screen_size.y))
	
	return pos

func set_player(p: Node2D):
	player = p