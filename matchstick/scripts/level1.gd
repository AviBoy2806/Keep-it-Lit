extends Level

@onready var labels : Array[Label] = [$"Labels/1", $"Labels/2", $"Labels/3"]
var phase = 1

func _ready() -> void:
	super()
	#labels.hide()
	for label : Label in labels:
		label.label_settings.font_color.a = 0

func _process(delta: float) -> void:
	if phase == 1 and labels[0].label_settings.font_color.a < 90.0:
		labels[0].label_settings.font_color.a = lerpf(labels[0].label_settings.font_color.a, 100.0, 0.01*delta)
	elif phase == 2:
		if labels[0].label_settings.font_color.a >= 0.0:
			labels[0].label_settings.font_color.a = lerpf(labels[0].label_settings.font_color.a, 0.0, 5.0*delta)
			labels[0].get_child(0).self_modulate.a = labels[0].label_settings.font_color.a 
		if labels[1].label_settings.font_color.a < 90.0:
			labels[1].label_settings.font_color.a = lerpf(labels[1].label_settings.font_color.a, 100.0, 0.01*delta)
		if labels[2].label_settings.font_color.a < 90.0:
			labels[2].label_settings.font_color.a = lerpf(labels[2].label_settings.font_color.a, 100.0, 0.01*delta)


func _on_match_detector_area_entered(area: Area2D) -> void:
	if area.is_in_group("hold"):
		phase = 2
		print("JSOIDFDJOFJOIS")
