extends Node2D


var speed = 0.0001
var started: bool = false


func _ready() -> void:
	scale = Vector2(0.15, 0.15)
	position = Vector2(6, 23)
	visible = false
	$Timer.wait_time = randi_range(15, 45)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.timeup:
		if !started:
			started = true
			$Timer.start()
			$music.play()
		visible = true
		$AnimatedSprite2D.play()
		scale += Vector2(speed * (delta + 1), speed * (delta +1))
		position.y += (speed / 2) * (delta + 1)

func _on_timer_timeout() -> void:
	$AnimatedSprite2D.visible = false
	$music.stop()
	$Timer2.start()

func _on_timer_2_timeout() -> void:
	Global.emit_signal("jumpscaree")
