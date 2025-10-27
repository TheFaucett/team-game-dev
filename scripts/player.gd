extends CharacterBody2D

@export var speed := 120.0
@onready var anim := $AnimatedSprite2D

func _physics_process(delta):
	var input_dir = Vector2.ZERO

	# Get input from arrow keys or WASD
	input_dir.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_dir.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")

	# Normalize diagonal speed
	if input_dir.length() > 0:
		input_dir = input_dir.normalized()
		velocity = input_dir * speed

		# Play running animation
		anim.play("run")
	else:
		velocity = Vector2.ZERO

		# Play idle animation
		anim.play("idle")

	move_and_slide()
