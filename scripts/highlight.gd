
extends OmniLight3D

@export var text:String
@export var item:String

func _ready() -> void:
	global.notifier.visible = false
	$label3d.text = text
	
	if global.items[str(item)]:
		self.light_color = "77be6b"
	else:
		self.light_color = "ff4eff"


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("player"):
		$label3d.visible = true


func _on_area_3d_area_exited(area: Area3D) -> void:
	if area.is_in_group("player"):
		$label3d.visible = false
		
func _input(event: InputEvent) -> void:
	if item != null and $label3d.visible:
		if event.is_action_pressed("interact"):
			if not global.items[str(item)]:
				global.items[item] = true
				self.light_color = "77be6b"
				$on.play()
			else:
				global.items[str(item)] = false
				self.light_color = "ff4eff"	
				$off.play()
				
			global.notifier.visible = true
			global.notifier.text = item + ": " + str(global.items[str(item)])
			global.notifier.get_child(0).play("notify")
