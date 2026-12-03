extends CharacterBody3D

@export var move_speed: float = 4.2
@export var acceleration: float = 16.0
@export var attack_range: float = 2.2

var health: float = 100.0
var joystick_vector: Vector2 = Vector2.ZERO
var attack_cooldown := 0.0

@onready var camera_rig: Node3D = $CameraRig

func _physics_process(delta: float) -> void:
    attack_cooldown = maxf(0.0, attack_cooldown - delta)
    var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    if joystick_vector.length() > 0.12:
        input_vector = joystick_vector
    var forward := -camera_rig.global_basis.z
    var right := camera_rig.global_basis.x
    forward.y = 0
    right.y = 0
    forward = forward.normalized()
    right = right.normalized()
    var direction := (right * input_vector.x - forward * input_vector.y).normalized()
    var target_velocity := direction * move_speed
    velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)
    if not is_on_floor():
        velocity.y -= 18.0 * delta
    elif Input.is_action_just_pressed("ui_accept"):
        velocity.y = 6.0
    if direction.length() > 0.1:
        var target_angle := atan2(direction.x, direction.z)
        rotation.y = lerp_angle(rotation.y, target_angle, 10.0 * delta)
    move_and_slide()
    if Input.is_action_just_pressed("attack"):
        attack()

func attack() -> void:
    if attack_cooldown > 0.0:
        return
    attack_cooldown = 0.65
    var space := get_world_3d().direct_space_state
    var from := global_position + Vector3.UP * 1.0
    var to := from + (-global_basis.z) * attack_range
    var query := PhysicsRayQueryParameters3D.create(from, to)
    query.exclude = [get_rid()]
    var hit := space.intersect_ray(query)
    if hit and hit.collider.has_method("take_damage"):
        hit.collider.take_damage(25.0)
