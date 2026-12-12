extends "res://src/levels/level.gd"

func _ready() -> void:
	music = preload("res://assets/music/Stage2.mp3")

func _on_gate_2_opened() -> void:
	var new_clear = final_level_clear_menu.instantiate()
	if get_tree().root.find_child("Menus", true, false) != null:
		get_node("../../Menus").add_child(new_clear)
