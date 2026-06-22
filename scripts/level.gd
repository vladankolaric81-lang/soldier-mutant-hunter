extends Node2D

var player: CharacterBody2D
var wave_manager: Node
var hud: CanvasLayer
var level_started = false

func _ready():
	player = $Player
	wave_manager = $WaveManager
	hud = $HUD
	
	# Initialize wave manager
	wave_manager.set_player(player)
	
	# Start level
	GameManager.instance.start_level(1)
	level_started = true

func _process(delta):
	if level_started:
		update_hud()
		check_level_end()

func update_hud():
	var gm = GameManager.instance
	var player_health = player.health if player else 0
	var max_health = player.max_health if player else 100
	var time_remaining = int(gm.level_time_remaining)
	var minutes = time_remaining / 60
	var seconds = time_remaining % 60
	
	$HUD/VBoxContainer/TopBar/HealthLabel.text = "Health: %d/%d" % [player_health, max_health]
	$HUD/VBoxContainer/TopBar/GoldLabel.text = "Gold: %d" % gm.player_gold
	$HUD/VBoxContainer/TopBar/FragmentsLabel.text = "Fragments: %d" % gm.player_fragments
	$HUD/VBoxContainer/TopBar/TimerLabel.text = "%d:%02d" % [minutes, seconds]

func check_level_end():
	var gm = GameManager.instance
	
	if gm.level_time_remaining <= 0:
		gm.end_level()
		show_game_over(true)
	elif player and player.health <= 0:
		gm.end_level()
		show_game_over(false)

func show_game_over(won: bool):
	var gm = GameManager.instance
	var panel = $HUD/GameOverPanel
	var title_text = "LEVEL COMPLETE!" if won else "GAME OVER!"
	
	panel/VBoxContainer/GameOverLabel.text = title_text
	panel/VBoxContainer/StatsLabel.text = "Gold Earned: %d\nFragments: %d" % [gm.player_gold, gm.player_fragments]
	panel/VBoxContainer/MenuButton.pressed.connect(_on_menu_pressed)
	panel.visible = true

func _on_menu_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")