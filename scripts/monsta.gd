extends Node2D

var coinflip: int
var hardmode: bool = false

func _ready() -> void:
	Global.monster = 0
	Global.rage = 0

func _on_timer_timeout() -> void:
	if !Global.flashing and !Global.timeup:
		coinflip = randi_range(0, 100)
		if coinflip >= 40 - Global.rage - (Global.power / 5):
			Global.monster += 1
			stepaudio()
			if coinflip >= 100 - Global.rage - (Global.power/5):
				if Global.monster <= 4:
					Global.monster += 1
		print(coinflip)
		print(Global.monster)
	
func _process(delta: float) -> void:
	if Global.monster > 5:
		Global.emit_signal("jumpscaree")
		
	if Global.timeup:
		Global.monster = 0
		
func stepaudio():
	if !$"../Steps".playing:
		$"../Steps".playing = true
		
