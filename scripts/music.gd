extends AudioStreamPlayer

func _process(_delta: float) -> void:
	self.volume_db = global.settings["volume"]
	if global.settings["music"]:
		self.stream_paused = false
	else:
		self.stream_paused = true
