extends CharacterBody2D

# Base enemy class for mutants
var speed = 100
var health = 20
var max_health = 20
var damage = 5
var experience_reward = 10
var gold_reward = 10
var fragment_reward = 0  # 10% chance

var player: Node2D = null

func _ready():
	pass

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
	if randf() < 0.1:  # 10% chance for fragment
		GameManager.instance.add_fragments(1)
	
	queue_free()

func set_player(p: Node2D):
	player = p