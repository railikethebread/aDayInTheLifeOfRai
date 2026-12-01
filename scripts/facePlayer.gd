extends Sprite3D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	look_at(global.getPlayerSavedPosition())
