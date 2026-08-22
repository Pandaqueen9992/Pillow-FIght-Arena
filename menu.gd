extends Control

var in_menu = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#process_mode = Node.PROCESS_MODE_DISABLED
	visible = true
	print("Showing menu...")
	top_level = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_play_btn_pressed():
	$"../End".restart()
	print("Playing...")
	process_mode = Node.PROCESS_MODE_ALWAYS
	in_menu = false
	visible = false
	top_level = false
