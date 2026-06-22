extends Control

func _ready():
	update_stats()

func _on_start_pressed():
	GameManager.instance.start_level(1)
	get_tree().change_scene_to_file("res://scenes/level.tscn")

func _on_shop_pressed():
	get_tree().change_scene_to_file("res://scenes/shop.tscn")

func update_stats():
	var gm = GameManager.instance
	$VBoxContainer/StatsLabel.text = "Gold: %d | Fragments: %d" % [gm.player_gold, gm.player_fragments]