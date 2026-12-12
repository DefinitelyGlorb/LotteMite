extends Node3D

@onready var pause_menu = preload("res://src/menus/pause_menu/pause_menu.tscn")
@onready var level_clear_menu = preload("res://src/menus/level_clear_menu/level_clear_menu.tscn")
@onready var final_level_clear_menu = preload("res://src/menus/level_clear_menu/final_level_clear_menu.tscn")
@onready var music_player = AudioStreamPlayer.new()
@onready var music

func _enter_tree() -> void:
	process_mode = Node.PROCESS_MODE_PAUSABLE
	
func _process(_delta: float) -> void:
	if not get_tree().paused:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		if not music_player.playing and music != null:
			play_music()
	if get_tree().root.find_child("Menus", true, false) != null:
		if get_node("../../Menus").get_child_count() > 0:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			get_tree().paused = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		var new_pause = pause_menu.instantiate()
		if get_tree().root.find_child("Menus", true, false) != null:
			get_node("../../Menus").add_child(new_pause)
		
func play_music() -> void:
	music_player.stream = music
	music.loop = true
	music_player.autoplay = true
	music_player.bus = AudioServer.get_bus_name(1)
	add_child(music_player)	
