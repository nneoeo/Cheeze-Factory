extends Area2D

signal cheese_deleted


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	cheese_deleted.emit()
