extends Node2D

@onready var pipe = 

func _on_killer_body_entered(body: Node2D) -> void:
	print(body)
	if body is Player: print("WOWOWOWOWO") ; return
	body.queue_free()
