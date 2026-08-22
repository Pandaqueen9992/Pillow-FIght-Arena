extends Area2D

var is_inside = false
var is_pillow_following = false
var is_attacking = false

@export var default_offset := Vector2(20, 0)
@export var follow_speed := 10.0


# Signals when CharacterBody2D enters
func _on_body_entered(_body: Node2D) -> void:
	$"../InteractionTxt".visible = true
	is_inside = true


# Signals when CharacterBody2D exits
func _on_body_exited(_body: Node2D) -> void:
	$"../InteractionTxt".visible = false
	is_inside = false


func _ready() -> void:
	$"../InteractionTxt".visible = false


func _process(delta: float) -> void:

	# Pick up pillow
	if is_inside and Input.is_action_just_pressed("interact") and not is_pillow_following:
		$"../InteractSFX".play()
		print("Body entered and key 'E' pressed.")
		is_pillow_following = true

	# Attack
	if Input.is_action_just_pressed("attack") and is_pillow_following:
		$"../AttackSFX".play()
		$"../AttackSFX".pitch_scale = randf_range(0.5, 1.5)

		print("Attacking.")

		var mouse_position = get_global_mouse_position()
		var direction = mouse_position - global_position
		rotation = direction.angle()

	# Smoothly follow player
	if is_pillow_following:
		$"../InteractionTxt".visible = false

		var player_position = $"../Player".global_position + default_offset

		global_position = global_position.lerp(
			player_position,
			follow_speed * delta
		)

	# Point light follows mouse
	$PointLight2D.global_position = get_global_mouse_position()
