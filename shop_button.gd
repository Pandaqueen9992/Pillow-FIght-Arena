extends Button

var shop_open = false
var times_pressed = 0

func _ready() -> void:
	shop_open = false

func _process(_delta: float) -> void:
	if times_pressed >= 2:
		shop_open = false
		times_pressed = 0

func _on_pressed() -> void:
	$"../../InteractSFX".play()
	if times_pressed <= 0:
		$"../../ShopSFX".play()
	shop_open = true
	times_pressed += 1
	print("pressed", times_pressed)
