extends StaticBody3D

@onready var collect_sfx = preload("res://assets/sfx/OrbCollect.wav")
@onready var sfx_player = AudioStreamPlayer.new()

func _ready() -> void:
	sfx_player.bus = AudioServer.get_bus_name(2)
	sfx_player.stream = collect_sfx
	add_child(sfx_player)
	
	if get_parent().name != "Gate":
		play_idle_animation()
	
func collect() -> void:
	play_collect_animation()
	sfx_player.play()
	
func play_collect_animation():
	%AnimationPlayer.play("collect")
	
func play_idle_animation():
	%AnimationPlayer.play("idle")
	%AnimationPlayer.seek(randf_range(0, 1.5))

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	queue_free() 
