extends Control


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/bedroom.tscn")


func _on_settings_button_pressed() -> void:
	$credits.visible = false
	$settings.visible = true
	$main.visible = false


func _on_credits_button_pressed() -> void:
	$credits.visible = true
	$settings.visible = false
	$main.visible = false


func _on_back_button_pressed() -> void:
	$credits.visible = false
	$settings.visible = false
	$main.visible = true


func _on_volume_slider_value_changed(value: float) -> void:
	global.settings["volume"] = value
	if value == -24:
		global.settings["volume"] = -80
