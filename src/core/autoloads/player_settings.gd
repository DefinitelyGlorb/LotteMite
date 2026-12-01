extends Node

var settings = {
	&'master_volume' : 6.0,
	&'music_volume' : 0.0,
	&'sfx_volume': 0.0,
	&'look_sensitivity': 0.8
}

func update_setting(setting: StringName, value) -> void:
	settings[setting] = value
	
func get_setting(setting: StringName) -> float:
	return settings[setting]
