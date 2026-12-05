extends Node

@onready var main_menu = preload("res://src/menus/main_menu/main_menu.tscn")

func _ready() -> void:
	load_main_menu()
	
func _process(_delta: float) -> void:
	AudioServer.set_bus_volume_db(0, PlayerSettings.get_setting(&'master_volume'))
	AudioServer.set_bus_volume_db(1, PlayerSettings.get_setting(&'music_volume'))
	AudioServer.set_bus_volume_db(2, PlayerSettings.get_setting(&'sfx_volume'))
	
func load_main_menu() -> void:
	var new_main_menu = main_menu.instantiate()
	%Menus.add_child(new_main_menu)
	
