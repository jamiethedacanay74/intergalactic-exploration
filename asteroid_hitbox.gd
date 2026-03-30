extends Area2D
@onready var player: Player = $"../../player"








func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		player.health = 0
		print("skill issue lolol oh and btw your hp is:", player.health)
