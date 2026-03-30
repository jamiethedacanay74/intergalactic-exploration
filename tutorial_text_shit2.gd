extends Area2D
@onready var tutorial_text_1: Label = $"../tutorial_text1"
@onready var tutorial_text_2: Label = $"../tutorial_text2"
@onready var tutorial_text_3: Label = $"../tutorial_text3"
@onready var tutorial_text_4: Label = $"../tutorial_text4"
@onready var player: Player = $"../player"
var entered = 0

func _on_body_entered(body) -> void:
	if body is Player:
		tutorial_text_3.visible = true
		print("works")
