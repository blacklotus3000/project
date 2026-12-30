extends Node2D

@onready var crystal: AnimatedSprite2D = $Crystal
@onready var spikes_layer: Node2D = $SpikesLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManager.Entered == true:
		GameManager.Entered = false
		if is_instance_valid(crystal):
			crystal.queue_free()
		var top_level_3_spike: Node2D = get_node_or_null("/root/VBoxContainer/SubViewportContainer/SubViewport/WorldTop/Top_Level3/Spike10")
		if is_instance_valid(top_level_3_spike):
			top_level_3_spike.queue_free()
	if GameManager.Level3_top == false:
		spikes_layer.visible = true
		for spike in spikes_layer.get_children():
			spike.get_node("KillZone/CollisionShape2D").set_deferred("disabled", false)

	else:
		spikes_layer.visible = false
		for spike in spikes_layer.get_children():
			spike.get_node("KillZone/CollisionShape2D").set_deferred("disabled", true)
