extends Area2D

var speed = 1.0
func _ready() -> void:
	global_position.y += randf_range(0, 527.0)
	global_position.x = 1152.0

func _physics_process(delta: float) -> void:
	if is_inside_tree(): global_position.x -= 500 * delta * speed
