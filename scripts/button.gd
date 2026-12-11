extends Button

@export var scene: String

func _on_pressed() -> void:
	print("aaa")
	get_tree().change_scene_to_file(scene)
