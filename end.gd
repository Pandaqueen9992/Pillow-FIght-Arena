extends Node

@onready var time = $"../Time"
@onready var mood_meter = $"../MoodMeter"
@onready var player = $"../../Player"
@onready var pillow = $"../../Pillow"

func show_game_over() -> void:
	$GameOver.visible = true
	$YouWon.visible = false

func show_you_won() -> void:
	$GameOver.visible = false
	$YouWon.visible = true
	
func restart():
	process_mode = Node.PROCESS_MODE_ALWAYS
	$GameOver.visible = false
	$YouWon.visible = false
	mood_meter.value = 100
	player.position = Vector2(167.0, 197.0)
	pillow.is_pillow_following = false
	pillow.position = Vector2(241, 221)
	pillow.rotation = 0
	time.survival_time = 0
	player.cash = 0

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		restart()
	if mood_meter.value <= 0:
		$"../../YouDiedSFX".play()
		show_game_over()
	elif time.minutes >= 1:
		$"../../YouWonSFX".play()
		show_you_won()
	else:
		$GameOver.visible = false
		$YouWon.visible = false
