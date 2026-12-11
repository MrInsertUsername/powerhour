extends AnimatedSprite2D

func _process(delta: float) -> void:
	frame = Global.monster - 1
	match frame:
		0:
			offset = Vector2(100, -30)
			scale = Vector2(0.25, 0.25)
		1:
			offset = Vector2(84, 135)
			scale = Vector2(0.25, 0.25)
		2:
			offset = Vector2(108, 136)
			scale = Vector2(0.2, 0.2)
		3:
			offset = Vector2(-147, 101)
			scale = Vector2(0.2, 0.2)
		4:
			offset = Vector2(-17, 70)
			scale = Vector2(0.4, 0.4)
			
	
	if Global.monster - 1 < 0:
		visible = false
	else:
		visible = true
		
