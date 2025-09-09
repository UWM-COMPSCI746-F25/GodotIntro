extends RigidBody3D


@export var movement_velocity: float = 3.0
@export var rotation_velocity: float = 90

func _process(delta):
	if Input.is_action_pressed("Forward"):
		global_position += get_global_transform().basis.z * movement_velocity * delta
	elif Input.is_action_pressed("Left"):
		global_rotation_degrees.y += rotation_velocity * delta
	elif Input.is_action_pressed("Backward"):
		global_position -= get_global_transform().basis.z * movement_velocity * delta
	elif Input.is_action_pressed("Right"):
		global_rotation_degrees.y -= rotation_velocity * delta
		
	
	if Input.is_action_just_pressed("Jump"):
		apply_central_force(Vector3(0.0, 1.0, 0.0) * 200.0)

	
