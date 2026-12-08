extends CharacterBody2D

@export var speed = 400
@export var acceleration = 50
@export var jump_speed = -1000
@export var gravity = 2000
@onready var animations: AnimatedSprite2D = $AnimatedSprite2D

enum State{IDLE_RIGHT, IDLE_LEFT, WALK_RIGHT, WALK_LEFT, JUMP_RIGHT, JUMP_LEFT, DOWN_RIGHT, DOWN_LEFT}
var current_state: State = State.IDLE_RIGHT

var air_jumps = 1

func _physics_process(delta: float) -> void:
	handle_input()
	update_movement(delta)
	update_states()
	update_animation()
	move_and_slide()

func handle_input() -> void: ##Jumping and air jumping code
	if Global.canPlay:
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = jump_speed
			if current_state == State.IDLE_RIGHT or current_state == State.WALK_RIGHT:
				current_state = State.JUMP_RIGHT
			if current_state == State.IDLE_LEFT or current_state == State.WALK_LEFT:
				current_state = State.JUMP_LEFT
		
		if Input.is_action_just_pressed("ui_accept") and not is_on_floor() and air_jumps != 0:
			velocity.y = jump_speed
			air_jumps = air_jumps - 1
			if current_state == State.JUMP_RIGHT or current_state == State.DOWN_RIGHT:
				current_state = State.JUMP_RIGHT
			
			if current_state == State.JUMP_LEFT or current_state == State.DOWN_LEFT:
				current_state = State.JUMP_LEFT
		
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
		##Idle right to walk
		State.IDLE_RIGHT when velocity.x > 0:
			current_state = State.WALK_RIGHT
		State.IDLE_RIGHT when velocity.x < 0:
			current_state = State.WALK_LEFT
		
		##Idle left to walk
		State.IDLE_LEFT when velocity.x > 0:
			current_state = State.WALK_RIGHT
		State.IDLE_LEFT when velocity.x < 0:
			current_state = State.WALK_LEFT
		
		##walk to idle
		State.WALK_RIGHT when velocity.x == 0:
			current_state = State.IDLE_RIGHT
		State.WALK_LEFT when velocity.x == 0:
			current_state = State.IDLE_LEFT
 		
		##Jump right to fall
		State.JUMP_RIGHT when velocity.y > 0 and velocity.x > 0:
			current_state = State.DOWN_RIGHT
		State.JUMP_RIGHT when velocity.y > 0 and velocity.x < 0:
			current_state = State.DOWN_LEFT
		
		##jump left to fall
		State.JUMP_LEFT when velocity.y > 0 and velocity.x > 0:
			current_state = State.DOWN_RIGHT
		State.JUMP_LEFT when velocity.y > 0 and velocity.x < 0:
			current_state = State.DOWN_LEFT
		
		##Fall right to idle and walk
		State.DOWN_RIGHT when is_on_floor():
			if velocity.x == 0:
				current_state = State.IDLE_RIGHT
			if velocity.x > 0:
				current_state = State.WALK_RIGHT
			if velocity.x < 0:
				current_state = State.WALK_LEFT
		
		##Fall left to idle and walk
		State.DOWN_LEFT when is_on_floor():
			if velocity.x == 0:
				current_state = State.IDLE_LEFT
			if velocity.x > 0:
				current_state = State.WALK_RIGHT
			if velocity.x < 0:
				current_state = State.WALK_LEFT
		
		##Jump to walk
		#State.JUMP_RIGHT when is_on_floor():
		#	if velocity.x == 0:
		#		current_state = State.IDLE_RIGHT
		#	else:
		#		current_state = State.WALK_RIGHT 
		#State.JUMP_LEFT when is_on_floor():
		#	if velocity.x == 0:
		#		current_state = State.IDLE_LEFT
		#	else:
		#		current_state = State.WALK_LEFT

func update_animation() -> void:
	#if velocity.x != 0:
	#	animations.scale.x = sign(velocity.x)
	
	match current_state:
		State.IDLE_RIGHT: animations.play("idle right")
		State.IDLE_LEFT: animations.play("idle left")
		State.WALK_LEFT: animations.play("walk left")
		State.WALK_RIGHT: animations.play("walk right")
		State.JUMP_RIGHT: animations.play("jump right")
		State.JUMP_LEFT: animations.play("jump left")
		State.DOWN_RIGHT: animations.play ("down right")
		State.DOWN_LEFT: animations.play("down left")
		
