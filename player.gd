extends CharacterBody2D

@export var normal_speed := 150.0
@export var dash_speed := 350.0
@export var dash_duration := 1.0
@export var health := 100
@export var cash := 0
@export var acceleration := 800.0

var speed := normal_speed
var total := 0.0
var is_dashing := false
var game_enabled := true
var lvl = 0

func _physics_process(delta: float) -> void:
	var mood_meter = $"../MainGUI/MoodMeter"
	var shop_btn = $"../MainGUI/ShopButton"
	var cash_txt = $"../MainGUI/Cash"
	var party_pooper = get_node_or_null("../PartyPooper")
	var gamer = get_node_or_null("../Gamer")


	if gamer == null and party_pooper == null:
		pass

	elif gamer == null:
		if party_pooper.health == 0:
			pass
	elif party_pooper == null:
		if gamer.health == 0:
			pass
	else:
		pass

	# Display cash.
	cash_txt.text = '$' + str(cash)

	# Check if the player should be active.
	game_enabled = not mood_meter.player_is_dead and not shop_btn.shop_open

	# Stop the player if the game is disabled.
	if not game_enabled:
		velocity = Vector2.ZERO
		is_dashing = false
		total = 0.0
		speed = normal_speed
		return

	var direction := Input.get_vector(
		"walk_left",
		"walk_right",
		"walk_up",
		"walk_down"
	)

	# Start dashing.
	if Input.is_action_just_pressed("dash") and not is_dashing:
		is_dashing = true
		total = 0.0
		speed = dash_speed
		$"../DashSFX".play()

	# Count dash time.
	if is_dashing:
		total += delta

		if total >= dash_duration:
			is_dashing = false
			total = 0.0
			speed = normal_speed
			print("Dash ended.")

	# Stop dash when button is released.
	if Input.is_action_just_released("dash"):
		is_dashing = false
		total = 0.0
		speed = normal_speed

	# Smooth movement.
	var target_velocity := direction * speed
	velocity = velocity.move_toward(
		target_velocity,
		acceleration * delta
	)

	move_and_slide()
