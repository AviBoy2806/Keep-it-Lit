extends CharacterBody2D

var pivot := Vector2.ZERO
var dir := Vector2.ZERO
var real_speed := 0.0
var last_pos : Vector2
var speed := 0.0
var speed_thr = 800.0
var rotate_speed := 0.1
var despawn_time := 1.0
var exting = false
@onready var fire = $fire
@onready var audio = $AudioStreamPlayer2D
var ext = preload("res://assets/match_ext.ogg")
var burn = preload("res://assets/match_burn.ogg")


func _ready() -> void:
	fire.get_node("flame").play()
	audio.stream = burn
	audio.play()
	exting = false
	last_pos = global_position


func _physics_process(delta: float) -> void:
	if MouseOverlap.following:
		speed = (get_global_mouse_position() - global_position).length()/delta
		dir = (get_global_mouse_position() - global_position).normalized()
		velocity = speed * dir
		real_speed = (global_position - last_pos).length()/delta
		last_pos = global_position

	
	else:
		if is_on_floor():
			velocity = Vector2.ZERO
		real_speed = 0.0
		last_pos = global_position
		velocity += get_gravity()
		if rotation_degrees > 0.0:
			if !(rotation_degrees <= 95.0 and rotation_degrees >= 85.0):
				if rotation_degrees < 95.0:
					rotate(0.1)
					fire.rotate(-0.1)
				else:
					rotate(-0.1)
					fire.rotate(0.1)
					
		else:
			if !(rotation_degrees >= -95.0 and rotation_degrees <= -85.0):
				if rotation_degrees > -95.0:
					rotate(-0.1)
					fire.rotate(0.1)
					
				else:
					rotate(0.1)
					fire.rotate(-0.1)
					
			#print(rotation_degrees)
	
	if real_speed > speed_thr and !exting:
		print("EXTINGUISHED")
		exting = true
	move_and_slide()
	if exting and fire.visible:
		extinguish()


func _input(event: InputEvent) -> void:
	if Input.is_action_just_released("lmb") and exting:
		await  get_tree().create_timer(despawn_time, true, false, false).timeout
		queue_free()
	
	if MouseOverlap.following:
		if Input.is_action_just_pressed("rot_up"):
			rotate(-rotate_speed)
			fire.rotate(rotate_speed)
			print(rotation_degrees)
		if Input.is_action_just_pressed("rot_down"):
			rotate(rotate_speed)
			fire.rotate(-rotate_speed)
			print(rotation_degrees)

func extinguish():
	audio.stream = ext
	audio.play()
	fire.hide()
