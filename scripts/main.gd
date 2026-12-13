extends Node2D


@onready var cheese_counter: Label = %CheeseCounter
@onready var timer_toggle_button: Button = %TimerToggle

var cheese: int = 1
var cheese_multiplier = 1
var multiplier_cost = 10
var calculated_cheese
var displayed_cheese: float = 1
var timer_toggle = false

const CHEESE = preload("uid://bo0r0donwgobp")


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED


func _on_deletion_area_cheese_deleted() -> void:
	var cheese_instance = CHEESE.instantiate()
	cheese_instance.global_position = Vector2(240, 203)
	add_child(cheese_instance)
	add_cheese()


func add_cheese():
	calculated_cheese = 1 * cheese_multiplier
	update_cheese_counter(calculated_cheese)


func update_cheese_counter(amount):
	cheese = cheese + amount

func _process(delta: float) -> void:
	displayed_cheese = lerp(displayed_cheese, float(cheese), 1.0 - exp(-5 * delta))
	
	var rounded_cheese: int = int(round(displayed_cheese))
	cheese_counter.text = "CHEEZES: " + str(rounded_cheese)
	
	if timer_toggle == true:
		timer_toggle_button.text = "Auto Package: On"
	else:
		timer_toggle_button.text = "Auto Package: Off"
	
	if Input.is_action_just_pressed("Escape"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED

func _on_timer_timeout() -> void:
	if timer_toggle == true:
		add_cheese()


func _on_timer_toggle_pressed() -> void:
	timer_toggle = !timer_toggle
