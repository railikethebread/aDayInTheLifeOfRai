extends AudioStreamPlayer

func _process(_delta: float) -> void:
	self.volume_db = global.settings["volume"]
