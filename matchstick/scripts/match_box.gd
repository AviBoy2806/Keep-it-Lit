extends Area2D

var current_match : CharacterBody2D
var current_match_scene : PackedScene = preload("res://scenes/match.tscn")
var light_match = preload("res://assets/match_light.ogg")
@onready var audio = $AudioStreamPlayer2D

func spawn_match():
	audio.stream = light_match
	audio.play()
	if current_match:
		current_match.queue_free()
		current_match = null
	current_match = current_match_scene.instantiate()
	current_match.global_position = get_global_mouse_position()
	current_match.exting = false
	MouseOverlap.following = true
	get_tree().current_scene.add_child(current_match)

	print("SPAWNED")
