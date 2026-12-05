extends Node

@onready var _animated_sprite = $AnimatedSpriteButtonL2


func _on_button_button_down() -> void:
	_animated_sprite.play("Press")


func _on_button_button_up() -> void:
	_animated_sprite.play("Release")
