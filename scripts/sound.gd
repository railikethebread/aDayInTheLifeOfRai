extends Node3D

func _process(_delta: float) -> void:
	$walk.volume_db = global.settings["volume"]
	$tinnitus.volume_db = global.evaluatePain() * 2
		
	if not global.settings["music"]:
		if not $tinnitus.playing:
			$tinnitus.play()
	else:
		$tinnitus.stop()
