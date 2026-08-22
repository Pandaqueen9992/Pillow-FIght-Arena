extends CharacterBody2D

var hits_taken := 0
@export var health := 100

var pillow_entered := false
var attacked := false

@export var move_speed := 80.0

# OLD: Attack distance system
# @export var attack_distance := 0.1

@export var attack_damage := 5.0
@export var attack_cooldown := 1.0
var attack_timer := 0.0

# NEW: Checks if Player is touching the Gamer
var player_touching := false

@onready var mood_meter = $"../MainGUI/MoodMeter"

func _ready() -> void:
	print("GAMER SCRIPT")

func _physics_process(delta: float) -> void:
	var player = $"../Player"

	# Follow player
	var direction = global_position.direction_to(player.global_position)

	velocity = velocity.move_toward(
		direction * move_speed,
		300.0 * delta
	)

	move_and_slide()

	# OLD: Attack distance system
	# var distance_to_player = global_position.distance_to(player.global_position)

	# if distance_to_player > attack_distance:
	# 	var direction = global_position.direction_to(player.global_position)

	# 	velocity = velocity.move_toward(
	# 		direction * move_speed,
	# 		300.0 * delta
	# 	)

	# 	move_and_slide()

	# else:
	# 	velocity = Vector2.ZERO

	# 	attack_timer -= delta

	# 	if attack_timer <= 0:
	# 		attack_player()
	# 		attack_timer = attack_cooldown


	# NEW: Attack only when Player is touching
	if player_touching:
		attack_timer -= delta

		if attack_timer <= 0:
			attack_player()
			attack_timer = attack_cooldown


	# Check if Gamer died
	if hits_taken >= 3:
		die()
		return


	# Pillow attack
	if pillow_entered:
		var pillow = $"../Pillow"

		if Input.is_action_just_pressed("attack") and pillow.is_pillow_following:
			hits_taken += 1
			attacked = true

			player.cash += 10

			print("Gamer hit! +$10")
			print("Player cash: ", player.cash)


func die() -> void:
	print("GAMER: DIED")

	queue_free()


func attack_player() -> void:
	mood_meter.value -= attack_damage

	$"../OofSFX".play()

	print("Gamer attacked! Mood: ", mood_meter.value)


# Pillow enters Gamer's Area2D
func _on_party_pooper_area_entered(_area: Area2D) -> void:
	pillow_entered = true


# Pillow leaves Gamer's Area2D
func _on_party_pooper_area_exited(_area: Area2D) -> void:
	pillow_entered = false


# Player touches Gamer
func _on_gamer_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_touching = true


# Player stops touching Gamer
func _on_gamer_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_touching = false
