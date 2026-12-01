extends Button

@onready var hover_sfx = preload("res://assets/sfx/ButtonHover.wav")
@onready var press_sfx = preload("res://assets/sfx/ButtonPress.wav")
@onready var sfx_player = AudioStreamPlayer.new()
@onready var sfx_played = false

func _ready() -> void:
	sfx_player.bus = AudioServer.get_bus_name(2)
	sfx_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(sfx_player)

func _process(_delta: float) -> void:
	if is_hovered() and not sfx_played:
		sfx_player.stream = hover_sfx
		sfx_player.stream
		sfx_player.play()
		sfx_played = true
	if not is_hovered():
		sfx_played = false
		
func _pressed() -> void:
	sfx_player.stream = press_sfx
	sfx_player.play()
	
