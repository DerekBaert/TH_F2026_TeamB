extends CharacterBody2D

@export var speed = 400
@export var acceleration = 50
@export var jump_speed = -1000
@export var gravity = 2000
@onready var animations: AnimatedSprite2D = $AnimatedSprite2D

enum State{IDLE, WALK_RIGHT, WALK_LEFT, JUMP, DOWN}
var current_state: State = State.IDLE

var air_jumps = 1

func _physics_process(delta: float) -> void:
	handle_input()
	update_movement(delta)
	update_states()
	update_animation()
	move_and_slide()

func handle_input() -> void:
	if Global.canPlay:
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = jump_speed
			current_state = State.JUMP
			
		if Input.is_action_just_pressed("ui_accept") and not is_on_floor() and air_jumps != 0:
			velocity.y = jump_speed
			current_state = State.JUMP
			air_jumps = air_jumps - 1
			
		var direction = Input.get_axis("ui_left", "ui_right")
			
		if direction == 0:
			velocity.x = move_toward(velocity.x, 0, acceleration)
		else:
			velocity.x = move_toward(velocity.x, speed * direction, acceleration)

func _process(_delta: float) -> void:
	if is_on_floor():
		air_jumps = 1

func update_movement(delta: float) -> void:
	velocity.y += gravity * delta

func update_states() -> void:
	match current_state:
		State.IDLE when velocity.x > 0:
			current_state = State.WALK_RIGHT
		State.IDLE when velocity.x < 0:
			current_state = State.WALK_LEFT
		
		State.WALK_RIGHT when velocity.x == 0:
			current_state = State.IDLE
		State.WALK_LEFT when velocity.x == 0:
			current_state = State.IDLE ##change this when idle to the left comes out
 		
		State.JUMP when velocity.y > 0:
			current_state = State.DOWN
		#State.JUMP when velocity.x < 0: ENABLE WHEN LEFT JUMP COMES OUT
			#current_state = State.JUMP_LEFT
		
		State.DOWN when is_on_floor():
			if velocity.x == 0:
				current_state = State.IDLE
			#else:
				#current_state = State.WALK_RIGHT 
		State.DOWN when is_on_floor():
			if velocity.x == 0:
				current_state = State.IDLE
	

func update_animation() -> void:
	#if velocity.x != 0:
	#	animations.scale.x = sign(velocity.x)
	
	match current_state:
		State.IDLE: animations.play("idle")
		State.WALK_RIGHT: animations.play("walk right")
		State.WALK_LEFT: animations.play("walk left")
		State.JUMP: animations.play("jump")
		State.DOWN: animations.play ("down")
