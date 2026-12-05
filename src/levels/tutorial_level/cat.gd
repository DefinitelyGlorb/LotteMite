extends Label3D

@onready var interact_action = ProjectSettings.get_setting("input/interact")["events"][0]
@onready var interact_key = OS.get_keycode_string(interact_action.physical_keycode)	
@onready var doot = preload("res://assets/sfx/doot.mp3")
@onready var doot_player = AudioStreamPlayer.new()

var prompt = Label.new()
var cat = false
var cat_timer = Timer.new()

func _ready() -> void:
	prompt.text = "Press " + interact_key + " to interact"
	prompt.name = "CatPrompt"
	prompt.set_anchors_preset(Control.PRESET_CENTER)
	
	doot_player.stream = doot
	doot_player.bus = AudioServer.get_bus_name(2)
	add_child(doot_player)

func _process(_delta: float) -> void:
	if cat and %Cat.modulate.a < 1:
		%Cat.modulate.a += 0.005
	if %Cat.modulate.a >= 1 and not cat_timer.is_inside_tree():
		doot_player.play()
		add_child(cat_timer)
		cat_timer.start(3)
		await cat_timer.timeout
		remove_child(cat_timer)
		cat = false
	if not cat and %Cat.modulate.a > 0:
		%Cat.modulate.a -= 0.015

func interact() -> bool:
	cat = true
	remove_child(prompt)
	return cat
	
func _on_cat_trigger_body_entered(body: Node3D) -> void:
	if body.is_class("CharacterBody3D") and not cat:
		add_child(prompt)

func _on_cat_trigger_body_exited(body: Node3D) -> void:
	if prompt.is_inside_tree() and body.is_class("CharacterBody3D"):
		remove_child(prompt)
