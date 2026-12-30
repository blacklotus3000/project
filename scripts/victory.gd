extends AnimatedSprite2D

@onready var area_2d: Area2D = $Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if GameManager.playing_vic==false and GameManager.top==true and GameManager.bottom==true:
		play("pressed")
		area_2d.monitoring = false
		GameManager.playing_vic = true
		GameManager.timer.start()



func _on_area_2d_body_entered(body: Node2D) -> void:
	if GameManager.playing_vic==true:
		return
	if body.is_in_group("Player1"):
		GameManager.top = true
	if body.is_in_group("Player2"):
		GameManager.bottom = true



func _on_area_2d_body_exited(body: Node2D) -> void:
	if GameManager.playing_vic==true:
		return
	if body.is_in_group("Player1"):
		GameManager.top = false
	if body.is_in_group("Player2"):
		GameManager.bottom = false
