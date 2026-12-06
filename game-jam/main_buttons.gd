extends Node2D

signal flip_table_main
signal switch_buttons

@onready var _main_buttons =  $"."
@onready var _west_buttons = $"../WestButtons"
@onready var _east_buttons = $"../EastButtons"
@onready var _anim_rotation_main = $"../../RotationAim"

var main_active: bool = true
var west_active: bool = false
var east_active: bool = false


func _on_west_button_pressed() -> void:
	switch_buttons.emit(false, true, false)
	_anim_rotation_main.show()
	flip_table_main.emit()



func _on_east_button_pressed() -> void:
	switch_buttons.emit(false, false, true)
	_anim_rotation_main.show()
	flip_table_main.emit()
