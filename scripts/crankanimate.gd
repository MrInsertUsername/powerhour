extends AnimatedSprite2D

func _process(delta: float) -> void:
	var angle: float = wrapf(get_parent().rotation_degrees, 0, 360)
	var step: int = roundi(angle / 30) % 12
	frame = step
