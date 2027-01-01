extends AudioStreamPlayer

var playaudio = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameManager.Entered == true and playaudio == false:
		playaudio = true
		play()
	elif GameManager.Entered == false:
		playaudio = false
