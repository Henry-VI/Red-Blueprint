extends ColorRect

@export var material_required    : int        = 20
@export var material_consumption : int        = 20
@export var material_factories   : Dictionary = {"bread":2}

var is_hovered : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color = Color(randf(), randf(), randf(), 1)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click") && is_hovered:
		print("click!")
		Global.material_provided = material_consumption
		Global.material_required = material_required


func _on_mouse_entered() -> void:
	is_hovered = true


func _on_mouse_exited() -> void:
	is_hovered = false
