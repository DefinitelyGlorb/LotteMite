extends "res://src/levels/level.gd"

@onready var level_01 = preload("res://src/levels/level_01/level_01.tscn")

func _ready() -> void:
	music = preload("res://assets/music/Stage.mp3")
	%Gate.opened.connect(_on_gate_opened)
	
func _on_gate_opened() -> void:
	var new_clear = level_clear_menu.instantiate()
	if get_tree().root.find_child("Menus", true, false) != null:
		get_node("../../Menus").add_child(new_clear)
		new_clear.load_level(level_01)
