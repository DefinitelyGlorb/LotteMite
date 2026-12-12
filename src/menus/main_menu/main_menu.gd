extends Control

@onready var settings = preload("res://src/menus/settings_menu/settings_menu.tscn")
@onready var tutorial_level = preload("res://src/levels/tutorial_level/tutorial_level.tscn")
@onready var new_level

func _ready() -> void:
	new_level = tutorial_level.instantiate()
	
func _on_start_button_pressed() -> void:
	if %AudioStreamPlayer.playing:
		%AudioStreamPlayer.stop()
		
	get_node("../../Levels").add_child(new_level)
	queue_free()

func _on_settings_button_pressed() -> void:
	var new_settings = settings.instantiate()
	add_child(new_settings)
	get_tree().paused = true
	
func _on_quit_button_pressed() -> void:
	get_tree().quit()
