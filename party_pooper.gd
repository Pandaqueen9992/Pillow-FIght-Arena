extends CharacterBody2D

var hits_taken := 0
@export var health := 100

var pillow_entered := false
var attacked := false

# Movement
@export var move_speed := 10.0

# OLD: distance-based stopping
# @export var stop_distance := 0.1

@onready var gamer = $"../Gamer"
@onready var mood_meter = $"../MainGUI/MoodMeter"
@onready var end = $"../MainGUI/End"

# NEW: attack settings
@export var attack_damage := 10.0
@export var attack_cooldown := 1.0
var attack_timer := 0.0
var player_touching := false


func _ready() -> void:
	print("PARTY POOPER SCRIPT")


func _physics_process(delta: float) -> void:
	var player = $"../Player"
	

	# Follow player
	var direction = global_position.direction_to(player.global_position)

	velocity = direction * move_speed
	move_and_slide()

	# OLD: distance-based movement
	# var distance_to_player = global_position.distance_to(player.global_position)

	# if distance_to_player > stop_distance:
	# 	var direction = global_position.direction_to(player.global_position)
	#
	# 	velocity = direction * move_speed
	# 	move_and_slide()
	# else:
	# 	velocity = Vector2.ZERO


	# NEW: attack while touching Player
	if player_touching:
		attack_timer -= delta

		if attack_timer <= 0:
			attack_player()
			attack_timer = attack_cooldown


	# Check death
	if hits_taken >= 5:
		die()
		return


	# Check pillow attack
	if pillow_entered:
		var pillow = $"../Pillow"

		if Input.is_action_just_pressed("attack") and pillow.is_pillow_following:
			hits_taken += 1
			attacked = true

			player.cash += 10

			print("Party Pooper hit! +$10")
			print("Player cash: ", player.cash)


func die() -> void:
	print("PARTY POOPER: DIED")

	queue_free()


# NEW: Party Pooper's attack
func attack_player() -> void:
	mood_meter.value -= attack_damage

	$"../OofSFX".play()

	print("Party Pooper attacked! Mood: ", mood_meter.value)


func _on_party_pooper_area_entered(_area: Area2D) -> void:
	pillow_entered = true


func _on_party_pooper_area_exited(_area: Area2D) -> void:
	pillow_entered = false


# NEW: Player touches Party Pooper
func _on_party_pooper_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_touching = true


# NEW: Player stops touching Party Pooper
func _on_party_pooper_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_touching = false
