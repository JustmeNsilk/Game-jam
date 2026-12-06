extends Node2D

signal flip_table_east
signal switch_buttons

func _on_button_l_1_button_pressed() -> void:
	pass # Replace with function body.


func _on_button_l_2_button_pressed() -> void:
	pass # Replace with function body.


func _on_button_r_1_button_pressed() -> void:
	pass # Replace with function body.


func _on_button_r_2_button_pressed() -> void:
	pass # Replace with function body.

func _on_button_pressed() -> void:
	switch_buttons.emit(true, false, false)
	flip_table_east.emit()
