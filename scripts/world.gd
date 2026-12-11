extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.power = 0
	Global.timeup = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.monster == 5:
		if !$Breathing.playing:
			$Breathing.playing = true
	else:
		$Breathing.playing = false
