extends Node3D
# Seperation | Alignment | Cohesion
@export_flags_3d_physics var collision_mask
@export var trajectory = Vector3.ZERO
var seperation = Vector3.ZERO
var cohesion = Vector3.ZERO
var alignment = Vector3.ZERO

@onready var space_state = get_world_3d().direct_space_state
@onready var query := PhysicsShapeQueryParameters3D.new()

@onready var seperation_multiplier = get_parent().seperation_multiplier
@onready var cohesion_multiplier = get_parent().cohesion_multiplier
@onready var alignment_multiplier = get_parent().alignment_multiplier

@onready var speed = get_parent().speed

func _ready() -> void:
	speed = speed/2 + speed*randf()
	
	query.collide_with_areas = true
	query.collide_with_bodies = false
	
	
var last_pos = global_position
var dir = Vector3.ZERO
func _physics_process(delta: float) -> void:
	
	alignment = Vector3.ZERO
	seperation = Vector3.ZERO
	cohesion = Vector3.ZERO
	
	#set mask and position
	query.collision_mask = collision_mask
	query.transform = global_transform
	
	# set the query to detect close boids
	query.shape = get_parent().shape_close
	var result = space_state.intersect_shape(query)
	
	var sum = Vector3.ZERO
	for i in result.size():
		sum += result[i].collider.global_position - global_position;
	#calculate seperation based on closer boids
	sum += global_position
	seperation = -(sum / (result.size()+1))
	
	# set the query to detect farther boids
	query.shape = get_parent().shape_far
	result = space_state.intersect_shape(query)
	
	sum = Vector3.ZERO
	for i in result.size():
		sum += result[i].collider.global_position - global_position;
		alignment += result[i].collider.get_parent().trajectory
	
	alignment = (alignment / result.size())
	
	cohesion = (sum / (result.size()+1))
	
	dir =  (seperation.normalized()*seperation_multiplier)+(cohesion.normalized()*cohesion_multiplier)+(alignment.normalized() * alignment_multiplier) + (get_parent().wind_dir * get_parent().wind_force * randf())
	
	position += dir * speed * delta
	
	trajectory = lerp(trajectory, (global_position - last_pos).normalized(), .5)
	
	check_pos()
	look_at(global_position - trajectory)
	last_pos = global_position
	
func check_pos():
	var pos = global_position
	if(abs(pos.x) >= 50.0):
		global_position = Vector3(clamp(-pos.x, -45.0, 45.0), pos.y, pos.z)
		#trajectory = global_position + Vector3.FORWARD * speed
	if(abs(pos.y) >= 50.0):
		global_position = Vector3(pos.x, clamp(-pos.y, -45.0, 45.0), pos.z)
		#trajectory = global_position + Vector3.FORWARD * speed
	if(abs(pos.z) >= 50.0):
		global_position = Vector3(pos.x, pos.y, clamp(-pos.z, -45.0, 45.0))
		#trajectory = global_position + Vector3.FORWARD * speed
