extends Node2D


var ext_sound = preload("res://assets/fire-extinguishing-212651(1).ogg")
var obj : PhysicsPointQueryParameters2D
var phys : PhysicsDirectSpaceState2D
var bodies : Array[Dictionary] = []
var following = false

func _ready() -> void:
	obj = PhysicsPointQueryParameters2D.new()
	obj.position = Vector2.ZERO
	obj.collide_with_areas = true
	obj.collide_with_bodies = true

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("lmb"):
		obj.position = get_global_mouse_position()
		phys =  get_world_2d().direct_space_state
		bodies = phys.intersect_point(obj)
		for bod in bodies:
			if bod["collider"].is_in_group("hold"):
				print(bod["collider"])
				following = true
			elif bod["collider"].is_in_group("box"):
				bod["collider"].spawn_match()
	if Input.is_action_just_released("lmb"):
		following = false
