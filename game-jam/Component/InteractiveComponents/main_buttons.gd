extends Node2D


@onready var _main_buttons = $MainButtons
@onready var _west_buttons = $WestButtons
@onready var _east_buttons = $EastButtons
@onready var _anim_rotation_main = $"../RotationAim"

var main_active: bool = true
var west_active: bool = false
var east_active: bool = false


func _ready() -> void:
	_anim_rotation_main.hide()
	_hide_buttons()


func _process(_delta: float) -> void:
	pass

func _hide_buttons() -> void:
	if (!main_active):
		_main_buttons.hide()
	if (!west_active):
		_west_buttons.hide()
	if (!east_active):
		_east_buttons.hide()


func _show_buttons() -> void:
	if (main_active):
		_main_buttons.show()
	if (west_active):
		_west_buttons.show()
	if (east_active):
		_east_buttons.show()


func _on_main_buttons_switch_buttons(main: bool, west: bool, east: bool) -> void:
	main_active = main
	west_active = west
	east_active = east
	_hide_buttons()
	await get_tree().create_timer(0.5).timeout
	_show_buttons()
