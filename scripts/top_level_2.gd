extends Node2D

@onready var crystal: AnimatedSprite2D = $Crystal

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManager.Entered == true:
		GameManager.Entered = false
		if is_instance_valid(crystal):
			crystal.queue_free()
		var bottom_level_2_spike = get_node_or_null("/root/VBoxContainer/SubViewportContainer2/SubViewport/WorldBottom/Bottom_Level2/Spike10")
		if is_instance_valid(bottom_level_2_spike):
			bottom_level_2_spike.queue_free()
