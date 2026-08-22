extends Control

@onready var btn_1_pressed = false
@onready var btn_2_pressed = false
@onready var player = $"../../Player"
@onready var mood_meter = $"../MoodMeter"

func _ready() -> void:
	show_behind_parent = true

func _process(_delta: float) -> void:
	var shop_btn = $"../ShopButton"
	
	if shop_btn.shop_open:
		visible = true
	else:
		visible = false

func _on_item_1btn_pressed() -> void:
	btn_1_pressed = true
	$"../../InteractSFX".play()
	
	# player's cash should -= 5
	if btn_1_pressed:
		if player.cash >= 1:
			player.cash -= 5
			print("Item 1 bought! Cash left: $", player.cash)
			mood_meter.value += 10
			btn_1_pressed = false
		else:
			print("Not enough cash!")
			btn_1_pressed = false

func _on_item_2btn_pressed() -> void:
	btn_2_pressed = true
	$"../../InteractSFX".play()
	
	# player's cash should -= 50
	if btn_2_pressed:
		if player.cash >= 1:
			player.cash -= 50
			print("Item 1 bought! Cash left: $", player.cash)
			mood_meter.value = 100
			btn_2_pressed = false
		else:
			print("Not enough cash!")
			btn_2_pressed = false
