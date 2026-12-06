extends Node2D

@onready var _label = $GatheredMoney

var gathered_money = 10000


func _process(delta: float) -> void:
	_label.text = str(gathered_money) + "$"
