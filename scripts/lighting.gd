extends DirectionalLight2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !Global.timeup:
		energy = 0.7
	else:
		energy = 0.9
