extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.jumpscare:
		visible = true
		var fade: Tween = create_tween()
		fade.tween_property(self, "modulate", Color.TRANSPARENT, 2)
	else:
		visible = false
