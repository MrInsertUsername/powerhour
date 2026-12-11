extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.connect("switch", Callable(self, "_switch")) 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _switch():
	if visible:
		visible = false
	else:
		visible = true
