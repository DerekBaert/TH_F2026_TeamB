extends CharacterBody2D

@export var speed = 400
@export var acceleration = 50
@export var jump_speed = -1000
@export var gravity = 2000
@onready var animations: AnimatedSprite2D = $AnimatedSprite2D

enum State{IDLE_RIGHT, WALK_RIGHT, WALK_LEFT, JUMP_RIGHT, DOWN_RIGHT}
var current_state: State = State.IDLE_RIGHT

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
			current_state = State.JUMP_RIGHT
			
		if Input.is_action_just_pressed("ui_accept") and not is_on_floor() and air_jumps != 0:
			velocity.y = jump_speed
			current_state = State.JUMP_RIGHT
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
		State.IDLE_RIGHT when velocity.x > 0:
			current_state = State.WALK_RIGHT
		State.IDLE_RIGHT when velocity.x < 0:
			current_state = State.WALK_LEFT
		
		State.WALK_RIGHT when velocity.x == 0:
			current_state = State.IDLE_RIGHT
		State.WALK_LEFT when velocity.x == 0:
			current_state = State.IDLE_RIGHT ##change this when idle to the left comes out
 		
		State.JUMP_RIGHT when velocity.y > 0:
			current_state = State.DOWN_RIGHT
		#State.JUMP when velocity.x < 0: ENABLE WHEN LEFT JUMP COMES OUT
			#current_state = State.JUMP_LEFT
		
		State.DOWN_RIGHT when is_on_floor():
			if velocity.x == 0:
				current_state = State.IDLE_RIGHT
			else:
				current_state = State.WALK_RIGHT 
		State.DOWN_RIGHT when is_on_floor():
			if velocity.x == 0:
				current_state = State.IDLE_RIGHT
	

func update_animation() -> void:
	#if velocity.x != 0:
	#	animations.scale.x = sign(velocity.x)
	
	match current_state:
		State.IDLE_RIGHT: animations.play("idle right")
		State.WALK_RIGHT: animations.play("walk right")
		State.WALK_LEFT: animations.play("walk left")
		State.JUMP_RIGHT: animations.play("jump right")
		State.DOWN_RIGHT: animations.play ("down right")
