extends Area2D

var flashed: bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.flashing and !flashed and !Global.timeup:
		for i in get_overlapping_areas():
			if i.is_in_group("light"):
				flashed = true
				$Timer.start()
				$"../monsta/Timer".start()
	match Global.monster - 1:
		-1:
			position = Vector2(1000, 1000)
		0:
			position = Vector2(39, -2)
		1:
			position = Vector2(0, 12)
		2:
			position = Vector2(32, 36)
		3:
			position = Vector2(-22, -5)
		4:
			position = Vector2(0, 0)
			
	
	if flashed:
		if !Global.flashing:
			flashed = false
	


func _on_timer_timeout() -> void:
	$AudioStreamPlayer.play()
	Global.monster = 0
	Global.rage += 5
	
