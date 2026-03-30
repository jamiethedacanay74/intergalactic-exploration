extends Node2D
const bullet = preload("res://bullet.tscn")
var max_ammo = 12
var ammo = max_ammo
@onready var alien: Enemy = $"../../alien"
@onready var animated_sprite_2d: AnimatedSprite2D = $"../AnimatedSprite2D"


func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("fire") and ammo >= 1:
		var bullet_instantiate = bullet.instantiate()
		get_tree().root.add_child(bullet_instantiate)
		bullet_instantiate.position = self.global_position
		bullet_instantiate.rotation = rotation
		ammo -= 1
		if animated_sprite_2d.flip_h == true:
			print("abcd")
			self.rotation_degrees = 180
		elif animated_sprite_2d.flip_h == false:
			print("lmnop")
			self.rotation_degrees = 0
		print(ammo)
	if Input.is_action_just_pressed("reload") and ammo <= 0:
		ammo = max_ammo
