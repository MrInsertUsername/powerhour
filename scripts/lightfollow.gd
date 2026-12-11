extends Node2D

func _process(delta: float) -> void:
	position = $"../Sprite2D".offset
	
	if !Global.flashing:
		visible = false
	else:
		visible = true
