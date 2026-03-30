extends Area2D
@onready var player: Player = $"../../player"




func _on_body_entered(body) -> void:
	if body is Player:
		player.health -= 9999
		print("skill issue lolol oh and btw your hp is:", player.health)
