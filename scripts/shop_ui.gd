extends Control

func _ready():
	update_shop()

func update_shop():
	var shop_mgr = ShopManager.new()
	
	# Display soldiers
	for soldier in shop_mgr.get_all_soldiers():
		var button = Button.new()
		var id = soldier["id"]
		var data = soldier["data"]
		var unlocked = id in GameManager.instance.unlocked_soldiers
		
		var text = "%s\nGold: %d | Fragments: %d" % [data["name"], data["gold_cost"], data["fragment_cost"]]
		if unlocked:
			text += " [UNLOCKED]"
		
		button.text = text
		button.custom_minimum_size = Vector2(700, 60)
		button.pressed.connect(func(): _on_soldier_pressed(id, data))
		$ScrollContainer/VBoxContainer/SoldiersList.add_child(button)
	
	# Display weapons
	for weapon in shop_mgr.get_all_weapons():
		var button = Button.new()
		var id = weapon["id"]
		var data = weapon["data"]
		var unlocked = id in GameManager.instance.unlocked_weapons
		
		var text = "%s (Dmg: %d)\nGold: %d | Fragments: %d" % [data["name"], data["damage"], data["gold_cost"], data["fragment_cost"]]
		if unlocked:
			text += " [UNLOCKED]"
		
		button.text = text
		button.custom_minimum_size = Vector2(700, 60)
		button.pressed.connect(func(): _on_weapon_pressed(id, data))
		$ScrollContainer/VBoxContainer/WeaponsList.add_child(button)

func _on_soldier_pressed(id: String, data: Dictionary):
	var gm = GameManager.instance
	if gm.purchase_soldier(id, data["gold_cost"], data["fragment_cost"]):
		print("Purchased: " + data["name"])
		get_tree().reload_current_scene()

func _on_weapon_pressed(id: String, data: Dictionary):
	var gm = GameManager.instance
	if gm.purchase_weapon(id, data["gold_cost"], data["fragment_cost"]):
		print("Purchased: " + data["name"])
		get_tree().reload_current_scene()

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")