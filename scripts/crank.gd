extends Node2D

var mouse: bool = false

func _ready() -> void:
	$Sprite2D.modulate = Color(0.0, 0.0, 0.0, 0.0)


func _process(delta: float) -> void:
	var angle_diff = get_angle_to(get_global_mouse_position())
	var _angular_speed = 3.25 * angle_diff * (delta + 1)
	$power.global_rotation = 0
	
	if Input.is_action_pressed("leftclick") and mouse and $"..".visible:
		rotation += clamp(delta * _angular_speed, 0, abs(angle_diff)) * sign(angle_diff)
		if !$AudioStreamPlayer.playing:
			$AudioStreamPlayer.play()
		$AudioStreamPlayer.pitch_scale = clamp(_angular_speed / 10, 0.5, 2)
		print($AudioStreamPlayer.pitch_scale)
	else:
		$AudioStreamPlayer.stop()
		
	if Global.power >= 100:
		get_tree().change_scene_to_file("res://scenes/main menu.tscn")

func _on_area_2d_mouse_entered() -> void:
	mouse = true
func _on_cancel_mouse_exited() -> void:
	mouse = false

func _on_power_area_entered(area: Area2D) -> void:
	if area.is_in_group("crank") and !Global.timeup:
		Global.power += 1
		print(Global.power)
