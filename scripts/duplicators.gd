extends Node2D


@onready var duplicator_1: Sprite2D = %Duplicator1
@onready var duplicator_2: Sprite2D = %Duplicator2
@onready var duplicator_3: Sprite2D = %Duplicator3
@onready var duplicator_4: Sprite2D = %Duplicator4
@onready var duplicator_5: Sprite2D = %Duplicator5
@onready var duplicator_6: Sprite2D = %Duplicator6
@onready var duplicator_7: Sprite2D = %Duplicator7

@onready var main = get_parent()
@onready var button: Button = %Button

var duplicators_shown = 0


func _on_button_pressed() -> void:
	if main.cheese >= 10 and duplicator_1.visible == false:
		duplicator_1.show()
		main.cheese_multiplier *= 4
		main.cheese -= 10
		button.text = "Buy Multiplier: 100 Cheezes"
	
	if main.cheese >= 100 and duplicator_2.visible == false:
		duplicator_2.show()
		main.cheese_multiplier *= 8
		main.cheese -= 100
		button.text = "Buy Multiplier: 1000 Cheezes"
	
	if  main.cheese >= 1000 and duplicator_3.visible == false:
		duplicator_3.show()
		main.cheese_multiplier *= 16
		main.cheese -= 1000
		button.text = "Buy Multiplier: 10000 Cheezes"
	
	if  main.cheese >= 10000 and duplicator_4.visible == false:
		duplicator_4.show()
		main.cheese_multiplier *= 32
		main.cheese -= 10000
		button.text = "Buy Multiplier: 100000 Cheezes"
	
	if  main.cheese >= 100000 and duplicator_5.visible == false:
		duplicator_5.show()
		main.cheese_multiplier *= 64
		main.cheese -= 100000
		button.text = "Buy Multiplier: 1000000 Cheezes"
	
	if  main.cheese >= 1000000 and duplicator_6.visible == false:
		duplicator_6.show()
		main.cheese_multiplier *= 128
		main.cheese -= 1000000
		button.text = "Buy Multiplier: 10000000 Cheezes"
	
	if  main.cheese >= 10000000 and duplicator_7.visible == false:
		duplicator_7.show()
		main.cheese -= 10000000
		button.text = "Buy Multiplier: MAX REACHED"
		main.cheese_multiplier *= 1024
