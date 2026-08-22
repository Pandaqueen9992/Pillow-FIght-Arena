extends Node2D

@export var max_enemies := 2
@export var respawn_delay := 1.5
@export var enemy_scenes: Array[PackedScene]

var respawn_timer := 0.0
var waiting_for_respawn := false

func _ready() -> void:
	for i in range(max_enemies):
		spawn_enemy()


func _process(delta: float) -> void:
	var enemies = get_tree().get_nodes_in_group("spawned_enemy")
	var enemies_alive = enemies.size()

	# An enemy died/disappeared
	if enemies_alive < max_enemies and not waiting_for_respawn:
		print("SPAWNER: Enemy disappeared!")
		print("SPAWNER: Waiting to respawn...")

		waiting_for_respawn = true
		respawn_timer = respawn_delay

	# Count down respawn timer
	if waiting_for_respawn:
		respawn_timer -= delta

		if respawn_timer <= 0.0:
			print("SPAWNER: RESPAWNING ENEMY!")

			spawn_enemy()

			waiting_for_respawn = false


func spawn_enemy() -> void:
	if enemy_scenes.is_empty():
		print("SPAWNER ERROR: No enemy scenes assigned!")
		return

	var spawn_points: Array[Marker2D] = []

	for child in get_children():
		if child is Marker2D:
			spawn_points.append(child)

	if spawn_points.is_empty():
		print("SPAWNER ERROR: No Marker2D spawn points!")
		return

	var enemy_scene = enemy_scenes.pick_random()
	var enemy = enemy_scene.instantiate()

	var spawn_point = spawn_points.pick_random()

	enemy.add_to_group("spawned_enemy")

	get_parent().call_deferred("add_child", enemy)

	await enemy.tree_entered

	enemy.global_position = spawn_point.global_position

	var random_size := randf_range(0.1, 0.4)
	enemy.scale = Vector2.ONE * random_size

	print("SPAWNER: Enemy spawned!")
