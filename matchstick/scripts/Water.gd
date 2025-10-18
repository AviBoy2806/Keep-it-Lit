extends Area2D

class_name water
signal free

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)

func _on_area_entered(body : Node2D):
	if body.is_in_group("fire"):
		if !body.get_parent().exting:
			body.get_parent().exting = true
			free.emit()

func _on_body_entered(body : Node2D):
	if !body.is_in_group("waterproof"):
		free.emit()
