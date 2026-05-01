extends CanvasLayer

@onready var draw = get_node_or_null("Debug3D")

func _ready() -> void:
	for n in get_children():
		n.visible = false

func _input(event):
	if event.is_action_pressed("toggle_debug"):
		print("Debug Gizmos Toggled.")
		for n in get_children():
			n.visible = not n.visible
