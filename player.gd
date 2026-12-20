extends CharacterBody2D

const SPEED = 500.0
const JUMP_VELOCITY = -400.0
const SPEED_MULTIPLYER = 7.5
const MAX_SPEED = 1000.0
const DASH_SPEED = 600.0
const WALL_SLIDE_SPEED = 100.0
const WALL_GRAVITY_MULTIPLIER = 0.3
const WALL_JUMP_VELOCITY = -600.0
const WALL_JUMP_PUSH = 500.0
var dashcount = 2 

var can_dash = true

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_up") and is_on_wall() and not is_on_floor():
		velocity.y = WALL_JUMP_VELOCITY
		velocity.x = get_wall_normal().x * WALL_JUMP_PUSH
	if is_on_floor() or is_on_wall():
		dashcount = 2
	if not is_on_floor():
		if is_on_wall() and velocity.y > 0:
			velocity += get_gravity() * WALL_GRAVITY_MULTIPLIER * delta
			velocity.y = min(velocity.y, WALL_SLIDE_SPEED)
		else:
			velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")

	if Input.is_action_just_pressed("dash") and can_dash:
		dash()

	if direction != 0:
		if abs(velocity.x) < MAX_SPEED:
			velocity.x += direction * SPEED_MULTIPLYER
			velocity.x = clamp(velocity.x, -MAX_SPEED, MAX_SPEED)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * delta)

	move_and_slide()


func dash():
	var dash_direction = Vector2(
		Input.get_axis("ui_left", "ui_right"),
		Input.get_axis("ui_up", "ui_down")
	)

	if dash_direction == Vector2.ZERO:
		dash_direction = Vector2.RIGHT

	dash_direction = dash_direction.normalized()
	if dashcount >0:
		velocity = dash_direction * DASH_SPEED
		dashcount-=1
	
