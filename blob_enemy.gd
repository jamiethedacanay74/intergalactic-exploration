extends CharacterBody2D
var speed = 50
var gravity = 0
@export var health = 1
var moving_left = true
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: Player = $"../player"


func _physics_process(delta: float) -> void:
	move_char()
	detect_air()
	move_and_slide()
func move_char():	
	velocity.x = -speed if moving_left else speed
	velocity.y = gravity
	
func detect_air():
	if not ray_cast_2d.is_colliding() and is_on_floor():
		moving_left = !moving_left
		scale.x = !scale.x
		
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area is Bullet:
		health -= 1
		if health <= 0:
			queue_free()
