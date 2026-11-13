extends Control

func _ready() -> void:
	%MasterVolumeSlider.value = PlayerSettings.settings[&'master_volume']
	%MusicVolumeSlider.value = PlayerSettings.settings[&'music_volume']
	%SFXVolumeSlider.value = PlayerSettings.settings[&'sfx_volume']
	%LookSensitivitySlider.value = PlayerSettings.settings[&'look_sensitivity']
	
func _on_back_button_pressed() -> void:
	queue_free()
	if get_parent().process_mode == 1:
		get_tree().paused = false

func _on_master_volume_slider_value_changed(value: float) -> void:
	PlayerSettings.settings[&'master_volume'] = value

func _on_music_volume_slider_value_changed(value: float) -> void:
	PlayerSettings.settings[&'music_volume'] = value

func _on_sfx_volume_slider_value_changed(value: float) -> void:
	PlayerSettings.settings[&'sfx_volume'] = value

func _on_look_sensitivity_slider_value_changed(value: float) -> void:
	PlayerSettings.settings[&'look_sensitivity'] = value
