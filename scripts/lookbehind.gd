extends Area2D

func _on_mouse_entered() -> void:
	if !Global.jumpscare:
		Global.emit_signal("fade")
