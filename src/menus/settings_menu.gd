extends Control

func _on_back_button_pressed() -> void:
	queue_free()
	if get_parent().process_mode == 1:
		get_tree().paused = false
