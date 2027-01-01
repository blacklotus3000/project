extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		var col = child.get_node("KillZone/CollisionShape2D")
		col.set_deferred("disabled",true)
		var spr = child.get_node("Sprite2D")
		spr.modulate.a = 0.2


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
