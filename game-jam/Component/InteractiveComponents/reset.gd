extends Node

@onready var _anime_sprite = $AnimatedSprite2D
signal button_pressed


func _on_button_button_up() -> void:
	_anime_sprite.play("Release")
	button_pressed.emit()
