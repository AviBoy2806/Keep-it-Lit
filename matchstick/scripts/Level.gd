extends Node2D
class_name Level

@export var next : String
@export var ignitable : Ignitable
var wait_next = 3.0

func _ready() -> void:
	if ignitable:
		ignitable.next.connect(_on_next)

func _on_next():
	if next:
		await get_tree().create_timer(3.0).timeout
		get_tree().change_scene_to_file(next)
