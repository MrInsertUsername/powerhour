extends Label

func _ready():
	visible = true
	$Timer.wait_time = 300
	$Timer.start()

func _process(delta: float) -> void:
	text = str(int($Timer.time_left))
	
	if $Timer.time_left <= 60:
		add_theme_color_override("font_color", Color.RED)
	else:
		add_theme_color_override("font_color", Color.WHITE)

func _on_timer_timeout() -> void:
	visible = false
	Global.timeup = true
