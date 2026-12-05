extends Node3D

@onready var pause_menu = preload("res://src/menus/pause_menu/pause_menu.tscn")
@onready var music = preload("res://assets/music/Stage.mp3")
@onready var music_player = AudioStreamPlayer.new()

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_PAUSABLE
	
	music.loop = true
	music_player.stream = music
	music_player.autoplay = true
	music_player.bus = AudioServer.get_bus_name(1)
	add_child(music_player)
	
func _process(_delta: float) -> void:
	if not get_tree().paused:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		var new_pause = pause_menu.instantiate()
		get_node("../../Menus").add_child(new_pause)
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		get_tree().paused = true
		
		
