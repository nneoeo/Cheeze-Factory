extends Area2D

var has_box = false
var has_tape = false

@onready var package: Sprite2D = %Package
@onready var tape: Sprite2D = %Tape


func _on_area_entered(area: Area2D) -> void:
	if area.name == "Box":
		package.show()
		has_box = true
	
	if area.name == "TapeDispenser" and has_box == true:
		tape.show()
		has_tape = true


func _process(_delta: float) -> void:
	if has_box and has_tape == true:
		global_position = lerp(position, Vector2(global_position.x, 500), 0.02)

func reset():
	global_position = lerp(position, Vector2(240, 185), 0.05)
	
	package.hide()
	tape.hide()
	has_box = false
	has_tape = false
