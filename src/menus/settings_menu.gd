extends Control

func _ready() -> void:
	%MasterVolumeSlider.value = PlayerSettings.get_setting(&'master_volume')
	%MusicVolumeSlider.value = PlayerSettings.get_setting(&'music_volume')
	%SFXVolumeSlider.value = PlayerSettings.get_setting(&'sfx_volume')
	%LookSensitivitySlider.value = PlayerSettings.get_setting(&'look_sensitivity')
		
func _on_back_button_pressed() -> void:
	await %BackButton.sfx_player.finished
	queue_free()
	if get_parent().process_mode == 1:
		get_tree().paused = false

func _on_master_volume_slider_value_changed(value: float) -> void:
	PlayerSettings.update_setting(&'master_volume', value)
	if %MasterVolumeSlider.value == -6.0:
		AudioServer.set_bus_mute(0, 1)
	else:
		AudioServer.set_bus_mute(0, 0)
		
func _on_music_volume_slider_value_changed(value: float) -> void:
	PlayerSettings.update_setting(&'music_volume', value)
	if %MusicVolumeSlider.value == -6.0:
		AudioServer.set_bus_mute(1, 1)
	else:
		AudioServer.set_bus_mute(1, 0)

func _on_sfx_volume_slider_value_changed(value: float) -> void:
	PlayerSettings.update_setting(&'sfx_volume', value)
	if %SFXVolumeSlider.value == -6.0:
		AudioServer.set_bus_mute(2, 1)
	else:
		AudioServer.set_bus_mute(2, 0)

func _on_look_sensitivity_slider_value_changed(value: float) -> void:
	PlayerSettings.update_setting(&'look_sensitivity', value)
