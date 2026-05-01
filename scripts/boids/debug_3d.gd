extends Control

@onready var feet = get_node_or_null("../../CharacterBody3D/feet").get_children()
@onready var camera = get_viewport().get_camera_3d()

func _physics_process(delta: float) -> void:
	queue_redraw()

var start = Vector3.ZERO
var end = Vector3.ZERO

func _draw() -> void:
	start = camera.unproject_position(feet.position)
	end = camera.unproject_position(feet.position + feet.trajectory * 5)
	#print(child.name + "'s trajectory : " + str(child.trajectory))
	draw_line(start, end, Color.YELLOW, 1.2, true)
	draw_triangle(end, end*1.1, 0.005, Color.YELLOW)
	#draw_line(start, end, Color.YELLOW, 1.2, true)

func draw_triangle(pos, dir, size, color):
	var a = pos + dir * size
	var b = pos + dir.rotated(2*PI/3) * size
	var c = pos + dir.rotated(4*PI/3) * size
	var points = PackedVector2Array([a, b, c])
	draw_polygon(points, PackedColorArray([color]))
