extends Control

@onready var music_player = AudioStreamPlayer.new()
@onready var music = preload("res://assets/music/StageClear.mp3")
@onready var new_level 

func _ready() -> void:
	music_player.stream = music
	music_player.autoplay = true
	music_player.bus = AudioServer.get_bus_name(1)
	

func _process(_delta: float) -> void:
	if not music_player.is_inside_tree():
		add_child(music_player)		
		music_player.play()
		
func load_level(level) -> void:
	new_level = level.instantiate()

func _on_next_button_pressed() -> void:
	queue_free()
	get_node("../../Levels").get_child(0).queue_free()
	get_node("../../Levels").add_child(new_level)
	get_tree().paused = false
	
func _on_main_menu_button_pressed() -> void:
	queue_free()
	get_node("../../Levels").get_child(0).queue_free()
	get_tree().paused = false
	get_node("/root/Game").load_main_menu()
