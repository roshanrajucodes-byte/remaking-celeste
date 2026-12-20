extends CharacterBody2D

const SPEED = 500.0
const JUMP_VELOCITY = -400.0
const SPEED_MULTIPLYER = 7.5
const MAX_SPEED = 1000.0
const DASH_SPEED = 700.0

const WALL_SLIDE_SPEED = 100.0
const WALL_GRAVITY_MULTIPLIER = 0.3
const WALL_JUMP_VELOCITY = -600.0
const WALL_JUMP_PUSH = 700.0

var dashcount = 2
var is_dashing = false

@onready var sprite = $AnimatedSprite2D


func _physics_process(delta: float) -> void:

	if is_on_floor() or is_on_wall():
		dashcount = 2

	if not is_on_floor():
		if is_on_wall() and velocity.y > 0:
			velocity += get_gravity() * WALL_GRAVITY_MULTIPLIER * delta
			velocity.y = min(velocity.y, WALL_SLIDE_SPEED)
		else:
			velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_up"):
		if is_on_wall() and not is_on_floor():
			velocity.y = WALL_JUMP_VELOCITY
			velocity.x = get_wall_normal().x * WALL_JUMP_PUSH
		elif is_on_floor():
			velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")

	if Input.is_action_just_pressed("dash") and dashcount > 0:
		dash()

	if not is_dashing:
		if direction != 0:
			if abs(velocity.x) < MAX_SPEED:
				velocity.x += direction * SPEED_MULTIPLYER
				velocity.x = clamp(velocity.x, -MAX_SPEED, MAX_SPEED)
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED * delta)

	move_and_slide()

	update_animation()


func dash():
	var dash_direction = Vector2(
		Input.get_axis("ui_left", "ui_right"),
		Input.get_axis("ui_up", "ui_down")
	)

	if dash_direction == Vector2.ZERO:
		dash_direction = Vector2.RIGHT

	dash_direction = dash_direction.normalized()

	velocity = dash_direction * DASH_SPEED
	dashcount -= 1

	is_dashing = true
	sprite.play("dash")

	await get_tree().create_timer(0.2).timeout
	is_dashing = false


func update_animation():

	if is_dashing:
		return

	if is_on_wall() and not is_on_floor():
		sprite.play("wall")

	elif abs(velocity.x) > 10:
		sprite.play("walking")

	else:
		sprite.play("default")

	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0
