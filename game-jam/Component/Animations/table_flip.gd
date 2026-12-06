extends Node2D

@onready var _anim_sequence = $"TableFlip(Batiment)"
@onready var _anim_sequence_reverse = $"TableFlip(Batiment)Reverse"

func _ready() -> void:
	_anim_sequence.hide()
	_anim_sequence_reverse.hide()

func _on_main_buttons_flip_table_main() -> void:
	_anim_sequence.show()
	_anim_sequence.play("default")
	await get_tree().create_timer(0.5).timeout
	_anim_sequence.hide()
