extends Control

@onready var settings = preload("res://src/menus/settings_menu/settings_menu.tscn")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		queue_free()
		accept_event()
		get_tree().paused = false

func _on_settings_button_pressed() -> void:
	var new_settings = settings.instantiate()
	add_child(new_settings)

func _on_exit_level_button_pressed() -> void:
	pass # Replace with function body.
	
func _on_main_menu_button_pressed() -> void:
	queue_free()
	get_node("../../Levels").get_child(0).queue_free()
	get_tree().paused = false
	get_node("/root/Game").load_main_menu()
	
func _on_quit_button_pressed() -> void:
	get_tree().quit()
