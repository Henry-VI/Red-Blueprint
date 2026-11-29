extends Node2D

@export var item_name := "Bread"

# basic plan:
# [~] single province implementation
#   [~] hover over a province to see stats
#     [x] hover over pop up
#     [x] show statistics
#       [x] item output (0)
#       [x] item input  (1)
#       [x] item cost   (2)
#       [x] item value  (3)
#       [x] population  (4) (NOT SHOWN ON HOVER)
#       [x] producers   (5) (NOT SHOWN ON HOVER)
#		[x] buyers      (6) (NOT SHOWN ON HOVER)
#   [~] click on province to manage
#   [ ] colour gradient based on QOL
# [ ] upgrade tree
# [ ] news events/catastrophies
var isHovering: bool = false

@export var provinceStats: Dictionary = {
	"bc": [
		0.0, # item output (kU/w)
		0.0, # item input  (kU/w)
		0.0, # item cost   ($/u)
		0.0, # item value  ($/u) -> maximum someone will spend on it
		0.0, # population  (millions)
		0.0, # producers   (people/100,000)
		0.0, # buyers      (%population)
		0.0, # item need   (kU/w)
	]
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if isHovering:
		$hoverInfo.show()
		$hoverInfo.position = get_local_mouse_position()
		$hoverInfo/Label.text = """
{4} output: {0}k/week
{4} input:  {1}k/week
{4} cost:  ${2}
{4} value: ${3}""".format([provinceStats["bc"][0], provinceStats["bc"][1], provinceStats["bc"][2], provinceStats["bc"][3], item_name])
		Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
		$Bc.show()
	elif $hoverInfo.visible == true:
		$hoverInfo.hide()
		$Bc.hide()
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)


func _on_british_columbia_mouse_entered() -> void:
	isHovering = true


func _on_british_columbia_mouse_exited() -> void:
	isHovering = false

func _input(event: InputEvent) -> void:
	if isHovering:
		if event.is_action_pressed("click"):
			Global.stats = provinceStats["bc"]
			get_tree().change_scene_to_file("res://info.tscn")
