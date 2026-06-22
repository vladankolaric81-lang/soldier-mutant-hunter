extends Node

# Game state management
var current_level = 1
var player_gold = 0
var player_fragments = 0

# Unlocked content
var unlocked_soldiers = ["soldier_basic"]
var unlocked_weapons = ["weapon_rifle"]

# Current game session
var current_soldier = "soldier_basic"
var current_weapon = "weapon_rifle"

# Level state
var level_time_remaining = 480  # 8 minutes in seconds
var level_active = false
var bosses_defeated = 0

# Singleton
static var instance = null

func _ready():
	if instance == null:
		instance = self
		add_to_group("persist")
	else:
		queue_free()

func _process(delta):
	if level_active and level_time_remaining > 0:
		level_time_remaining -= delta

func add_gold(amount: int):
	player_gold += amount
	print("Gold added: %d (Total: %d)" % [amount, player_gold])

func add_fragments(amount: int):
	player_fragments += amount
	print("Fragments added: %d (Total: %d)" % [amount, player_fragments])

func unlock_soldier(soldier_id: String):
	if soldier_id not in unlocked_soldiers:
		unlocked_soldiers.append(soldier_id)
		print("Unlocked soldier: %s" % soldier_id)

func unlock_weapon(weapon_id: String):
	if weapon_id not in unlocked_weapons:
		unlocked_weapons.append(weapon_id)
		print("Unlocked weapon: %s" % weapon_id)

func select_soldier(soldier_id: String):
	if soldier_id in unlocked_soldiers:
		current_soldier = soldier_id
		print("Selected soldier: %s" % soldier_id)

func select_weapon(weapon_id: String):
	if weapon_id in unlocked_weapons:
		current_weapon = weapon_id
		print("Selected weapon: %s" % weapon_id)

func start_level(level_num: int):
	current_level = level_num
	level_time_remaining = 480
	bosses_defeated = 0
	level_active = true
	print("Level %d started" % level_num)

func end_level():
	level_active = false
	print("Level %d ended" % current_level)

func can_afford_soldier(cost_gold: int, cost_fragments: int) -> bool:
	return player_gold >= cost_gold and player_fragments >= cost_fragments

func purchase_soldier(soldier_id: String, cost_gold: int, cost_fragments: int) -> bool:
	if can_afford_soldier(cost_gold, cost_fragments):
		player_gold -= cost_gold
		player_fragments -= cost_fragments
		unlock_soldier(soldier_id)
		return true
	return false

func purchase_weapon(weapon_id: String, cost_gold: int, cost_fragments: int) -> bool:
	if can_afford_soldier(cost_gold, cost_fragments):
		player_gold -= cost_gold
		player_fragments -= cost_fragments
		unlock_weapon(weapon_id)
		return true
	return false