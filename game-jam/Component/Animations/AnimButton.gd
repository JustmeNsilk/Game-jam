extends Node

@onready var _anime_sprite = $AnimatedSprite2D


func _on_button_button_down() -> void:
	_anime_sprite.play("Press")


func _on_button_button_up() -> void:
	_anime_sprite.play("Release")
	if (self.name == "ButtonL2" or self.name == "ButtonR1"):
		print("TRANSITION!")
