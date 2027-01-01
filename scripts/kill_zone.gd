extends Area2D

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var timer: Timer = $Timer
var colshape:CollisionShape2D = null


func _on_body_entered(body: Node2D) -> void:
	if (body.is_in_group("Player1") or body.is_in_group("Player2")) and timer.is_stopped():
		audio_stream_player.play()
		colshape = body.get_node("CollisionShape2D")
		colshape.set_deferred("disabled", true)
		Engine.time_scale = 0.5
		timer.start()
	
	
	
	
func _on_timer_timeout() -> void:
	GameManager.deaths += 1
	Engine.time_scale = 1
	GameManager.top = false
	GameManager.bottom = false
	GameManager.change_lvl.call_deferred("res://scenes/top_level_" + str(GameManager.current_level)+ ".tscn", "res://scenes/bottom_level_" + str(GameManager.current_level)+ ".tscn")
	colshape.set_deferred("disabled", false)
