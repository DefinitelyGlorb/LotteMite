extends Control

@onready var settings = preload("res://src/menus/settings_menu.tscn")
@onready var level = preload("res://src/levels/prototypes/test_level/test_level.tscn")

func _on_start_button_pressed() -> void:
	if %AudioStreamPlayer.playing:
		%AudioStreamPlayer.stop()
		
	var new_level = level.instantiate()
	get_node("../../Levels").add_child(new_level)
	queue_free()

func _on_settings_button_pressed() -> void:
	var new_settings = settings.instantiate()
	add_child(new_settings)
	get_tree().paused = true
	
func _on_quit_button_pressed() -> void:
	get_tree().quit()
