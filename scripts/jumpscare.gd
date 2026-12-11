extends AnimatedSprite2D

func _ready() -> void:
	Global.jumpscare = false
	frame = 0
	modulate = Color.TRANSPARENT
	Global.connect("jumpscaree", Callable(self, "_jumpscare")) 
	visible = false

	
func _jumpscare():
	visible = true
	Jumpscaresound.play()
	Global.jumpscare = true
	if is_playing():
		return
	modulate = Color.WHITE
	play("default")

func _on_animation_finished() -> void:
	get_tree().change_scene_to_file("res://scenes/main menu.tscn")
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("debug"):
		_jumpscare()
