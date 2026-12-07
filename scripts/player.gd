extends CharacterBody3D


const speed = 5.0
const jump = 4.5
@onready var animator = $personRiggedAnims/AnimationPlayer

var lookdir: Vector2
var looksens = 25
var height = 0.6

func _ready() -> void:
	global.notifier = $ui/notifications
	
	global.updatePlayerSavedPosition(self.position)
	
	self.scale = Vector3(height,height,height)
	animator.play("idle")
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	if global.items["headphones"]:
		global.settings["music"] = true
	else:
		global.settings["music"] = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if velocity == Vector3.ZERO and animator.current_animation != "idle":
		animator.play("idle")
	var pain = global.evaluatePain()
	if pain <= 3:
		$Camera3D/animationPlayer.play("lowPain")
	elif pain <= 6:
		$Camera3D/animationPlayer.play("medPain")
	else:
		$Camera3D/animationPlayer.play("highPain")
	
	move_and_slide()
			

func _input(event: InputEvent) -> void:
	if not $ui/settings.visible:
		global.updatePlayerSavedPosition(self.position)
		var pain = global.evaluatePain()
		if pain <= 3:
			$Camera3D/animationPlayer.play("lowPain")
		elif pain <= 6:
			$Camera3D/animationPlayer.play("medPain")
		else:
			$Camera3D/animationPlayer.play("highPain")
		if event.as_text() in ["W","A","S","D"]:
			var input_dir := Input.get_vector("d", "a", "s", "w")
			if not $sound/walk.playing:
				$sound/walk.play()
			var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
			if direction:
				velocity.x = -direction.x * speed
				velocity.z = -direction.z * speed
			else:
				velocity.x = move_toward(velocity.x, 0, speed)
				velocity.z = move_toward(velocity.z, 0, speed)
			if animator.current_animation != "walkAction":
				animator.play("walkAction")
			if $Camera3D/animationPlayer.current_animation != "headBob":
				$Camera3D/animationPlayer.play("headBob")
			$Camera3D.rotate_z(randf_range(-0.001*global.evaluatePain(),0.001*global.evaluatePain()))
				
			global.updatePlayerSavedPosition(self.position)
			
		if event.is_action("leanLeft"):
			$Camera3D.rotate_z(-0.01)
		if event.is_action("leanRight"):
			$Camera3D.rotate_z(0.01)
			
		if event.is_action_pressed("interact"):
			if global.items["glasses"]:
				$Camera3D.attributes.dof_blur_far_distance = 999.0
			else:
				$Camera3D.attributes.dof_blur_far_distance = 3.0
			
			if global.items["headphones"]:
				global.settings["music"] = true
			else:
				global.settings["music"] = false
		
		#if event.is_action("ui_accept") and is_on_floor():
		#	velocity.y = sqrt(4 * jump)
		
		# https://github.com/rbarongr/GostotFirstPersonController/blob/main/Player/player.gd
		if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			lookdir = event.relative * 0.001
			rotation.y -= lookdir.x * looksens
			self.rotation.x = clamp(self.rotation.x - lookdir.y * looksens, -1, 1)
		
	if event.is_action_pressed("ui_cancel"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			$ui/settings.visible = true
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			$ui/settings.visible = false


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_volume_slider_value_changed(value: float) -> void:
	global.settings["volume"] = value
	if value == -24:
		global.settings["volume"] = -80
