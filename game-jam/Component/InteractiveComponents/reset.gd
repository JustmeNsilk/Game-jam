extends Node

@onready var _anime_sprite = $AnimatedSprite2D
signal button_pressed


func _on_button_pressed() -> void:
	_anime_sprite.play("default")
