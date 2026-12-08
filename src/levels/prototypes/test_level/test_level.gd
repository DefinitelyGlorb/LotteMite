extends "res://src/levels/level.gd"


func _ready() -> void:
	music = preload("res://assets/music/Stage2.mp3")
	music_player.stream = music
	play()
