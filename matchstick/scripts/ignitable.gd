extends Area2D
class_name Ignitable

@export var fire : AnimatedSprite2D
@onready var audio = $AudioStreamPlayer2D
var light_diya = preload("res://assets/diya_light.ogg")

signal next

func _ready() -> void:
	fire.hide()
	area_entered.connect(_on_body_entered)

func _on_body_entered(body : Node2D):
	if body.is_in_group("fire"):
		if !body.get_parent().exting:
			ignite()

func ignite():
	audio.stream = light_diya
	audio.play()
	fire.show()
	fire.play()
	print("WOOOOOO")
	next.emit()
