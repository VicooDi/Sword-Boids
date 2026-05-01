extends Node3D

var sword_model

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sword_model
	temp_scene = preload("res://sword.tscn").instantiate()
	temp_scene.position += Vector3(randf_range(-10.0, 10.0), randf_range(-10.0, 10.0), randf_range(-10.0, 10.0))
	self.add_child(temp_scene)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
