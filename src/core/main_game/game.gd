extends Node

@onready var main_menu = preload("res://src/menus/main_menu.tscn")

func _ready() -> void:
	load_main_menu()
	
func load_main_menu() -> void:
	var new_main_menu = main_menu.instantiate()
	%Menus.add_child(new_main_menu)
	
