extends Control

@onready var game_over = $"../End/GameOver"
@onready var you_won = $"../End/YouWon"
@onready var end_screen = $"../End"
var player_is_dead = false

func _ready() -> void:
	
	$".".value = 100
	var tween: Tween = create_tween()
	tween.tween_property(
		self,
		"value",
		100,
		0.3
	)
	tween.play()

func change_mood_color(color: Color) -> void:
	#add_theme_color_override("font_color", color)
	
	var fill = get_theme_stylebox("fill")

	if fill is StyleBoxFlat:
		fill.bg_color = color

func _process(_delta: float) -> void:
	var player = $"../../Player"
	var party_pooper = get_node_or_null("../PartyPooper")
	var gamer = get_node_or_null("../Gamer")

	# CHANGE COLOR BY MOOD
	if $".".value <= 20:
		change_mood_color(Color.RED)
		add_theme_color_override("font_color", Color.RED)
	else:
		change_mood_color(Color.GREEN)
		add_theme_color_override("font_color", Color.WEB_PURPLE)

	# PARTY POOPER ATTACKED
	if party_pooper != null and party_pooper.attacked:
		player.cash += 5
		$".".value += 5
		party_pooper.attacked = false

	# GAMER ATTACKED
	if gamer != null and gamer.attacked:
		player.cash += 5
		$".".value += 5
		gamer.attacked = false
