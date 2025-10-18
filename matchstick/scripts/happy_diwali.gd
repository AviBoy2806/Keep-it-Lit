extends Node2D

@onready var vid = $VideoStreamPlayer
var vid1 = preload("res://assets/outro.ogv")
var vid2 = preload("res://assets/play-again.ogv")

func _ready() -> void:
	$restart.hide()
	$Label.hide()


func _on_video_stream_player_finished() -> void:
	if vid.stream == vid1:
		vid.stream = vid2
		vid.play()
	else:
		vid.paused = true
		$restart.show()
		#$Label.show()


func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level.tscn")
