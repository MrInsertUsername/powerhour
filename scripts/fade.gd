extends ColorRect

var fadespeed = 0.25

func _ready() -> void:
	modulate = Color(0, 0, 0 ,0)
	Global.connect("fade", Callable(self, "_fade")) 
	
	
func _fade():
	var fade: Tween = create_tween()
	fade.tween_property(self, "modulate", Color.BLACK, fadespeed)
	
func _process(delta: float) -> void:
	if modulate == Color(0, 0, 0, 1):
		Global.emit_signal("switch")
		var fade: Tween = create_tween()
		fade.tween_property(self, "modulate", Color.TRANSPARENT, fadespeed)
