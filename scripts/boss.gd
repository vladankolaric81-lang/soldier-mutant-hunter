extends CharacterBody2D

# Boss stats
var speed = 80
var health = 100
var max_health = 100
var damage = 15
var gold_reward = 100
var fragment_reward = 5

var is_boss = true
var difficulty = 1  # 1 = easier, 2 = harder

var player: Node2D = null

func _ready():
	if difficulty == 2:
		max_health = 150
		health = 150
		damage = 20
		speed = 100

func _physics_process(delta):
	if player:
		chase_player(delta)
	move_and_slide()

func chase_player(delta):
	var direction = (player.global_position - global_position).normalized()
	velocity = direction * speed

func take_damage(amount: int):
	health -= amount
	if health <= 0:
		die()

func die():
	# Reward player
	GameManager.instance.add_gold(gold_reward)
	GameManager.instance.add_fragments(fragment_reward)
	print("Boss defeated! Gold: %d, Fragments: %d" % [gold_reward, fragment_reward])
	
	queue_free()

func set_player(p: Node2D):
	player = p