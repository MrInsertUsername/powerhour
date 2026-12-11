extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Breathing.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"..".visible and !Global.timeup:
		$Breathing.volume_db = -30 + (Global.monster * 10)
	else:
		$Breathing.volume_db = -800
