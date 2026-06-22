extends Node

# Shop data - soldiers and weapons with unlock costs
var soldiers_data = {
	"soldier_basic": {
		"name": "Basic Soldier",
		"gold_cost": 0,
		"fragment_cost": 0,
		"unlocked": true,
		"description": "Standard soldier. Good all-around stats."
	},
	"soldier_heavy": {
		"name": "Heavy Soldier",
		"gold_cost": 500,
		"fragment_cost": 10,
		"unlocked": false,
		"description": "Slow but powerful. More health."
	},
	"soldier_scout": {
		"name": "Scout Soldier",
		"gold_cost": 400,
		"fragment_cost": 8,
		"unlocked": false,
		"description": "Fast and nimble. Less health."
	},
	"soldier_sniper": {
		"name": "Sniper Soldier",
		"gold_cost": 600,
		"fragment_cost": 15,
		"unlocked": false,
		"description": "Long range, high damage."
	}
}

var weapons_data = {
	"weapon_rifle": {
		"name": "Rifle",
		"gold_cost": 0,
		"fragment_cost": 0,
		"unlocked": true,
		"damage": 10,
		"fire_rate": 0.3,
		"description": "Standard rifle. Fast and reliable."
	},
	"weapon_shotgun": {
		"name": "Shotgun",
		"gold_cost": 300,
		"fragment_cost": 5,
		"unlocked": false,
		"damage": 25,
		"fire_rate": 0.8,
		"description": "High damage but slow fire rate."
	},
	"weapon_laser": {
		"name": "Laser Gun",
		"gold_cost": 800,
		"fragment_cost": 20,
		"unlocked": false,
		"damage": 15,
		"fire_rate": 0.2,
		"description": "Very fast fire rate, medium damage."
	},
	"weapon_rocket": {
		"name": "Rocket Launcher",
		"gold_cost": 1000,
		"fragment_cost": 25,
		"unlocked": false,
		"damage": 50,
		"fire_rate": 2.0,
		"description": "Massive damage, slow reload."
	}
}

func get_soldier(id: String) -> Dictionary:
	return soldiers_data.get(id, {})

func get_weapon(id: String) -> Dictionary:
	return weapons_data.get(id, {})

func is_soldier_unlocked(id: String) -> bool:
	var gm = GameManager.instance
	return id in gm.unlocked_soldiers

func is_weapon_unlocked(id: String) -> bool:
	var gm = GameManager.instance
	return id in gm.unlocked_weapons

func get_all_soldiers() -> Array:
	var result = []
	for id in soldiers_data.keys():
		result.append({"id": id, "data": soldiers_data[id]})
	return result

func get_all_weapons() -> Array:
	var result = []
	for id in weapons_data.keys():
		result.append({"id": id, "data": weapons_data[id]})
	return result