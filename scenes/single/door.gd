extends Node3D

@export var scene:String


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("player"):
		get_tree().change_scene_to_file("res://scenes/" + scene + ".tscn")
