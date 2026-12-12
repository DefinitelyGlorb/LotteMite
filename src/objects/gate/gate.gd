extends CSGCombiner3D

@onready var slots = find_children("Slot*", "CSGSphere3D")
@onready var interact_action = ProjectSettings.get_setting("input/interact")["events"][0]
@onready var interact_key = OS.get_keycode_string(interact_action.physical_keycode)	

var prompt = Label.new()

signal opened

func _ready() -> void:
	prompt.text = "Press " + interact_key + " to interact"
	prompt.name = "SlotPrompt"
	prompt.set_anchors_preset(Control.PRESET_CENTER)
	
func interact() -> void:
	var slots_filled = true
	for slot in slots:
		var trigger = slot.get_child(0)
		if trigger.has_overlapping_bodies():
			slot.get_child(-1).visible = true
			remove_child(prompt)
			trigger.get_overlapping_bodies()[0].use_orb()
		if slot.get_child(-1).visible == false:
			slots_filled = false
	if slots_filled:
		%Door.operation = OPERATION_SUBTRACTION
		opened.emit()

func _on_slot_trigger_body_entered(body: Node3D) -> void:
	if body.is_class("CharacterBody3D") and body.orbs > 0:
		add_child(prompt)

func _on_slot_trigger_body_exited(body: Node3D) -> void:
	if prompt.is_inside_tree() and body.is_class("CharacterBody3D"):
		remove_child(prompt)
