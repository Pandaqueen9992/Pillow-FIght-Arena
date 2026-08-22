extends Button

var times_pressed = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Credits.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_pressed() -> void:
	$"../../InteractSFX".play()
	times_pressed += 1
	$Credits.visible = true
	if times_pressed >= 2:
		$Credits.visible = false
		times_pressed = 0
