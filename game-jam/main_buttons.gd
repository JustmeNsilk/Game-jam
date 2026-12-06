extends Node2D

@onready var _main_buttons = $MainButtons
@onready var _west_buttons = $WestButtons
@onready var _east_buttons = $EastButtons

var main_active: bool = true
var west_active: bool = false
var east_active: bool = false

func _ready() -> void:
	pass # Replace with function body.

func _hide_buttons() -> void:
	if (!main_active):
		print("hidden main")
		_main_buttons.hide()
	if (!west_active):
		_west_buttons.hide()
	if (!east_active):
		_east_buttons.hide()
