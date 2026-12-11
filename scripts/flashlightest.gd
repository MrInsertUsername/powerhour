extends Sprite2D

var flashing: bool = false

func _ready():
	modulate = Color.TRANSPARENT
	clip_children = CanvasItem.CLIP_CHILDREN_ONLY

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("space") and !Global.flashing and Global.power >= 5 and !Global.timeup:
		Global.power -= 5
		Global.flashing = true
		var mousepos = get_local_mouse_position() 
		offset.x = mousepos.x
		offset.y = mousepos.y
		modulate = Color.WHITE
		var fade: Tween = create_tween()
		fade.tween_property(self, "modulate", Color.TRANSPARENT, 3)
		
	if modulate == Color.TRANSPARENT:
		Global.flashing = false
		
	if Global.timeup:
		clip_children = CanvasItem.CLIP_CHILDREN_DISABLED
		modulate = Color.WHITE
