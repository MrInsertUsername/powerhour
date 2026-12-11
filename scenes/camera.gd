extends Camera2D

var max_offset := Vector2(10, 180)

func _process(delta: float) -> void:
	if !Global.jumpscare:
		var mousepos = get_local_mouse_position() / 5
		offset.x = clampf(mousepos.x, -max_offset.x, max_offset.x)
		offset.y = sin(Time.get_ticks_msec() * 0.001) * 1
	else:
		offset.x = 0
		offset.y = 0
