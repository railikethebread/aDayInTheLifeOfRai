extends Node

signal updateUI(stat,attribute,value)

var stats = {
	"base":1,
	"painLevel":0,
	"lightLevel":0,
	"volumeLevel":0,
	"tilt":0,
	"tiltDir":1,
	"playerPos":null
}

var settings = {
	"volume":0,
	"music":true
}

var items = {
	"glasses":true,
	"headphones":true
}

var notifier:RichTextLabel

func updatePlayerSavedPosition(pos:Vector3):
	stats["playerPos"] = pos
	
func getPlayerSavedPosition():
	return stats["playerPos"]

func update(stat:String,attribute:String,value,modifier:String):
	if stats.has(stat):
		match modifier:
			"add":
				stats[stat] += value
			"subtract":
				stats[stat] -= value
			"set":
				stats[stat] = value
		emit_signal("updateUI",stat,attribute,stats[stat])

func evaluatePain():
	var total:int = 0
	total += stats["base"]
	
	if stats["lightLevel"] >= 8 and stats["lightLevel"] <= 16:
		total += 1
	
	return total
