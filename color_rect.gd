extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_tween().tween_property(self,"modulate:a",0.0,0.3)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
