extends CharacterBody3D

@export var max_health: float = 60.0
@export var move_speed: float = 1.8
var health: float

func _ready() -> void:
    health = max_health

func take_damage(amount: float) -> void:
    health -= amount
    if health <= 0.0:
        queue_free()

func _physics_process(delta: float) -> void:
    var players := get_tree().get_nodes_in_group("players")
    if players.is_empty():
        return
    var target: Node3D = players[0]
    var direction := target.global_position - global_position
    direction.y = 0
    if direction.length() > 1.4:
        direction = direction.normalized()
        velocity.x = direction.x * move_speed
        velocity.z = direction.z * move_speed
        move_and_slide()
