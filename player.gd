extends RigidBody3D

@export var Thrust : float = 1000
@export var TorqueThrust : float = 100

var is_dying : bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("Boost"):
		apply_central_force(basis.y * delta * Thrust)
		
	if Input.is_action_pressed("Turn_Left"):
		apply_torque(Vector3(0,0,TorqueThrust) * delta)
		
	if Input.is_action_pressed("Turn_Right"):
		apply_torque(Vector3(0,0,-TorqueThrust) * delta)
		
		
		


func _on_body_entered(body: Node) -> void:
	if is_dying == false:
		if body.is_in_group("Goal"):
			Sequence_complete(body.file_path)
		
		if body.is_in_group("Hazard"):
			Hazard_Sequence()


func Sequence_complete(next_scene_file: String) -> void:
	get_tree().change_scene_to_file(next_scene_file)
	
func Hazard_Sequence() -> void:
	
	print("Boom")
	set_process(false)
	is_dying = true
	var tween = create_tween()
	tween.tween_interval(1.0)
	tween.tween_callback(get_tree().reload_current_scene)
	
