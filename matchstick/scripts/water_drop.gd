extends RigidBody2D

@export var drop : water
signal free

func _ready() -> void:
	drop.free.connect(del)

func del() -> void:
	free.emit()
	queue_free()
