extends RichTextLabel

var survival_time := 0.0
var running := true

var minutes := 0
var seconds := 0

func _process(delta: float) -> void:
	if not running:
		return

	survival_time += delta

	minutes = int(survival_time) / 60
	seconds = int(survival_time) % 60

	text = "SURVIVED: %02d:%02d" % [minutes, seconds]
