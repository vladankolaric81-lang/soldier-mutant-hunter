extends CharacterBody2D

# Movement
var speed = 200
var acceleration = 500

# Combat
var health = 100
var max_health = 100
var current_weapon = "rifle"
var damage = 10
var fire_rate = 0.3
var time_since_last_shot = 0

# Animation
@onready var sprite = $AnimatedSprite2D

# Input
var input_direction = Vector2.ZERO

func _ready():
	# Load soldier stats from game manager
	load_soldier_stats()
	health = max_health

func _physics_process(delta):
	handle_input()
	handle_movement(delta)
	handle_combat(delta)
	move_and_slide()

func handle_input():
	input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down").normalized()
	
	# Shoot when mouse is clicked or screen is touched
	if Input.is_action_just_pressed("ui_accept"):
		shoot()

func handle_movement(delta):
	if input_direction != Vector2.ZERO:
		velocity = velocity.lerp(input_direction * speed, acceleration * delta)
		sprite.play("walk")
	else:
		velocity = velocity.lerp(Vector2.ZERO, acceleration * delta)
		sprite.play("idle")
	
	# Flip sprite based on direction
	if input_direction.x < 0:
		sprite.flip_h = true
	elif input_direction.x > 0:
		sprite.flip_h = false

func handle_combat(delta):
	time_since_last_shot += delta
	
	# Auto-aim towards nearest enemy
	aim_at_nearest_enemy()

func shoot():
	if time_since_last_shot >= fire_rate:
		time_since_last_shot = 0
		
		# Create projectile based on weapon
		var projectile = create_projectile()
		if projectile:
			get_parent().add_child(projectile)

func create_projectile() -> Node2D:
	var projectile = Node2D.new()
	projectile.global_position = global_position
	return projectile

func aim_at_nearest_enemy():
	# This will be implemented later when we add enemies
	pass

func take_damage(amount: int):
	health -= amount
	if health <= 0:
		die()

func die():
	print("Player died!")
	get_tree().reload_current_scene()

func load_soldier_stats():
	# Load stats based on selected soldier
	var gm = GameManager.instance
	match gm.current_soldier:
		"soldier_basic":
			speed = 200
			max_health = 100
			damage = 10
		"soldier_heavy":
			speed = 150
			max_health = 150
			damage = 15
		"soldier_scout":
			speed = 250
			max_health = 80
			damage = 12

func get_health_percentage() -> float:
	return float(health) / float(max_health)