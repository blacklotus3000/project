extends Node

var current_level = 1
var top = false
var bottom = false
var playing_vic = false
var Entered = false
var Rev1 = false
var Rev2 = false
var Level3_top = true
var deaths = 0
var timer: Timer

func _ready() -> void:
	timer = Timer.new()
	timer.one_shot = true
	timer.wait_time = 1.0
	timer.timeout.connect(_on_timer_timeout)
	add_child(timer)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_focus_next"):
		Level3_top = !Level3_top
	if event.is_action_pressed("restart") and current_level <= 3:
		change_lvl("res://scenes/top_level_" + str(current_level)+ ".tscn", "res://scenes/bottom_level_" + str(current_level)+ ".tscn")

func _on_timer_timeout() -> void:
	if current_level < 3:
		change_lvl("res://scenes/top_level_" + str(current_level + 1)+ ".tscn", "res://scenes/bottom_level_" + str(current_level+1)+ ".tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/credits.tscn")
	current_level += 1
	top = false
	bottom = false
	await get_tree().create_timer(0.2).timeout
	playing_vic = false

func change_lvl(top_path: String, bottom_path: String) -> void:
	top = false
	bottom = false
	Rev1 = false
	Rev2 = false
	Entered = false
	Level3_top = true
	var top_scene : PackedScene = load(top_path)
	var bottom_scene : PackedScene = load(bottom_path)
	var worlds = [get_node("/root/VBoxContainer/SubViewportContainer/SubViewport/WorldTop"), get_node("/root/VBoxContainer/SubViewportContainer2/SubViewport/WorldBottom")]
	var scenes = [top_scene,bottom_scene]
	get_tree().set_group("Player1", "velocity", Vector2.ZERO)
	get_tree().set_group("Player2", "velocity", Vector2.ZERO)
	for i in worlds.size():
		var player_groups = ["Player1", "Player2"]
		var player = get_tree().get_first_node_in_group(player_groups[i])
		var collision = player.get_node("CollisionShape2D")
		collision.disabled = true
		var old_level = worlds[i].get_child(0)
		worlds[i].remove_child(old_level)
		old_level.queue_free()
		var newlevel = scenes[i].instantiate()
		get_tree().get_first_node_in_group(player_groups[i]).global_position = newlevel.position + newlevel.get_node("Spawn").position
		worlds[i].add_child(newlevel)
		worlds[i].move_child(newlevel, 0)
	
	await get_tree().create_timer(0.05).timeout
	var players = [get_node("/root/VBoxContainer/SubViewportContainer/SubViewport/WorldTop/Player1"), get_node("/root/VBoxContainer/SubViewportContainer2/SubViewport/WorldBottom/Player2")]
	for i in players.size():
		players[i].get_node("CollisionShape2D").disabled = false
	
	
