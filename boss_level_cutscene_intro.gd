extends AnimatedSprite2D
@onready var end_star_4: Area2D = $"../EndStar4"

func _process(delta: float) -> void:
	if self.frame >= 17:
		end_star_4.start_attacking = true
		print(end_star_4.start_attacking)
		self.queue_free()
