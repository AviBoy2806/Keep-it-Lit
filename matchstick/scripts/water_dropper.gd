extends StaticBody2D

@export var rate = 1.0
@export var offset = 60.0
@export var start_offset = 0.0
@onready var audio = $AudioStreamPlayer2D
var tim : Timer
var drop_scene = preload("res://scenes/water_drop.tscn")
var sounds = [preload("res://assets/drops/1.ogg"), preload("res://assets/drops/2.ogg"), preload("res://assets/drops/3.ogg"), preload("res://assets/drops/4.ogg")]
var drop

func _ready() -> void:
	tim = Timer.new()
	tim.wait_time = rate
	tim.one_shot = false
	tim.timeout.connect(_timeout)
	add_child(tim)
	if start_offset > 0.0:
		await get_tree().create_timer(start_offset).timeout
	tim.start()

func _timeout():
	drop = drop_scene.instantiate()
	drop.global_position = global_position
	drop.global_position.y += offset
	drop.free.connect(del)
	get_tree().current_scene.add_child(drop)


func del():
	audio.stream = sounds[randi_range(0,3)]
	audio.pitch_scale = randf_range(0.5,1.5)
	audio.volume_db = randf_range(-10.0,10.0)
	audio.play()
	print("DROP")
