extends CharacterBody2D
class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _ready() -> void:
	while true:
		await get_tree().create_timer(1.0).timeout
		$Sprite2D.frame = 1 if $Sprite2D.frame == 0 else 0

func _physics_process(delta: float) -> void:
	velocity = velocity + get_gravity() * delta if global_position.y < 648.0 else Vector2(velocity.x, 0.0)
	if Input.is_action_just_pressed("ui_accept") and global_position.y > 10.0: velocity.y = JUMP_VELOCITY
	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * SPEED if direction else move_toward(velocity.x, 0, SPEED)

	move_and_slide()
