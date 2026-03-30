extends Area2D
class_name Bullet
const speed = 200

func _process(delta: float) -> void:
	position += transform.x * speed * delta
