extends Node2D

@onready var pipe = preload("res://Things/pipe.tscn")
@export var frequency_graph: Curve
@export var speed_graph: Curve

func _on_killer_body_entered(body: Node2D) -> void:
	if body is Player: get_tree().paused = true ; return
	body.queue_free()

func _on_killer_area_entered(area: Area2D) -> void:
	if area.name == "Pipe": area.queue_free()

func _new_pipe(speed: float = 1.0):
	var inst = pipe.instantiate()
	inst.speed = speed + randf_range(-0.1, 0.1)
	add_child(inst)

func _ready() -> void:
	while true:
		await get_tree().create_timer((2.0 + randf_range(-1.0, 3.0)) * 1.0 - frequency_graph.sample(time)).timeout
		print(frequency_graph.sample(time))
		_new_pipe(speed_graph.sample(time))

var time = 0.0
func _physics_process(delta: float) -> void:
	$BG.texture.noise.offset.x += 1
	time += delta
