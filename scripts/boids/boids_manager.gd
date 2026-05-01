extends Node3D

@export_category("detection")
@export var shape_close: Shape3D
@export var shape_far: Shape3D

@export_category("multiplyers")
@export_range(0,1) var seperation_multiplier = 1.0
@export_range(0,1) var cohesion_multiplier = 1.0
@export_range(0,1) var alignment_multiplier = 1.0
@export_category("movement")
@export var speed = 1.0
@export_category("Swords")
@export var number = 50

@export var wind_dir = Vector3.DOWN
@export var wind_force = 5.0



func _ready() -> void:
	var temp_scene
	for i in number :
		temp_scene = preload("res://sword.tscn").instantiate()
		temp_scene.position += Vector3(randf_range(-10.0, 10.0), randf_range(-10.0, 10.0), randf_range(-10.0, 10.0))
		self.add_child(temp_scene)
		
