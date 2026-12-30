extends Node2D

@onready var spikes_layer: Node2D = $SpikesLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManager.Level3_top == true:
		spikes_layer.visible = true
		for spike in spikes_layer.get_children():
			spike.get_node("KillZone/CollisionShape2D").set_deferred("disabled", false)
	else:
		spikes_layer.visible = false
		for spike in spikes_layer.get_children():
			spike.get_node("KillZone/CollisionShape2D").set_deferred("disabled", true)
