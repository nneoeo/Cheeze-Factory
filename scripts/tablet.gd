extends Sprite2D

@onready var events: Node2D = %Events
@onready var button: Button = %Button
@onready var notification_sprite: Sprite2D = %Notification
@onready var event_app_notif: Label = %EventAppNotif
@onready var timer_toggle: Button = %TimerToggle
@onready var main = get_parent()

var move_tablet = false
var event_spawned = false
var event_stage = 0

const EVENT_1 = preload("uid://bynqa7dtpiyu7")
const EVENT_2 = preload("uid://br83oblpdgbsg")
const EVENT_3 = preload("uid://ck5jxohmtkmol")
const EVENT_4 = preload("uid://4o14j0h47abs")
const EVENT_5 = preload("uid://c4i4p50yq20uq")
const EVENT_6 = preload("uid://dh5ce4vtblygo")
const EVENT_7 = preload("uid://dnpq07emk8d5k")
const EVENT_8 = preload("uid://cfyfkooh1xs7s")
const EVENT_9 = preload("uid://b3rcbhxdewqo4")
const EVENT_10 = preload("uid://b6gt15kaln3m6")
const EVENT_11 = preload("uid://b05ipgyjg0xkf")
const EVENT_12 = preload("uid://sful6jd2mgfd")

const BLUE_EVENT = preload("uid://b8hvrovd5vug5")
const GREEN_EVENT = preload("uid://cgatwm2sm1tds")
const RED_EVENT = preload("uid://blpcgdchd7spq")

var events_1: Array[PackedScene] = [BLUE_EVENT, GREEN_EVENT, RED_EVENT]


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Open Tablet"):
		move_tablet = !move_tablet
	
	if move_tablet == true:
		global_position = lerp(position, Vector2(global_position.x, 135), 1.0 - exp(-4.0 * delta))
	if move_tablet == false:
		global_position = lerp(position, Vector2(global_position.x, 500), 1.0 - exp(-6.0 * delta))
	
	
	if event_stage < 1 and main.displayed_cheese >= 10:
		event_stage = 1
		event_spawned = true
		spawn_event(2)
		trigger_notification()
	if event_stage < 2 and main.displayed_cheese >= 100:
		event_stage = 2
		event_spawned = true
		spawn_event(3)
		trigger_notification()
	if event_stage < 3 and main.displayed_cheese >= 1000:
		event_stage = 3
		event_spawned = true
		spawn_event(4)
		trigger_notification()
	if event_stage < 4 and main.displayed_cheese >= 10000:
		event_stage = 4
		event_spawned = true
		spawn_event(5)
		trigger_notification()
	if event_stage < 5 and main.displayed_cheese >= 100000:
		event_stage = 5
		event_spawned = true
		spawn_event(6)
		trigger_notification()
	if event_stage < 6 and main.displayed_cheese >= 1000000:
		event_stage = 6
		event_spawned = true
		spawn_event(7)
		trigger_notification()
	if event_stage < 7 and main.displayed_cheese >= 10000000:
		event_stage = 7
		event_spawned = true
		spawn_event(8)
		trigger_notification()
	if event_stage < 8 and main.displayed_cheese >= 100000000:
		event_stage = 8
		event_spawned = true
		spawn_event(9)
		trigger_notification()
	if event_stage < 9 and main.displayed_cheese >= 1000000000:
		event_stage = 9
		event_spawned = true
		spawn_event(10)
		trigger_notification()
	if event_stage < 10 and main.displayed_cheese >= 10000000000:
		event_stage = 10
		event_spawned = true
		spawn_event(11)
		trigger_notification()
	if event_stage < 11 and main.displayed_cheese >= 100000000000:
		event_stage = 11
		event_spawned = true
		spawn_event(12)
		trigger_notification()
	if event_stage < 12 and main.displayed_cheese >= 1000000000000:
		event_stage = 12
		event_spawned = true
		spawn_event(13)
		trigger_notification()


func _on_event_app_pressed() -> void:
	button.hide()
	timer_toggle.hide()
	events.show()
	
	notification_sprite.hide()
	event_app_notif.hide()


func _on_cheese_app_pressed() -> void:
	button.show()
	timer_toggle.show()
	events.hide()


func trigger_notification():
	notification_sprite.show()
	event_app_notif.show()


func spawn_event(level: int):
	if level == 1:
		for child in events.get_children():
			child.queue_free()
		
		var random_event_1 = events_1.pick_random()
	
		var instantiated_event_1 = random_event_1.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 2:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_1.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 3:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_2.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 4:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_3.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 5:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_4.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 6:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_5.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 7:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_6.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 8:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_7.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 9:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_8.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 10:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_9.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 11:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_10.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 12:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_11.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
	
	if level == 13:
		for child in events.get_children():
			child.queue_free()
		
		var instantiated_event_1 = EVENT_12.instantiate()
		events.add_child(instantiated_event_1)
		instantiated_event_1.global_position = self.global_position
