extends Node3D

@export var sensitivity: float = 0.006
@export var min_pitch: float = -0.65
@export var max_pitch: float = 0.35
var dragging := false
var last_touch := Vector2.ZERO

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
        dragging = event.pressed
    elif event is InputEventMouseMotion and dragging:
        rotate_y(-event.relative.x * sensitivity)
        rotation.x = clampf(rotation.x - event.relative.y * sensitivity, min_pitch, max_pitch)
    elif event is InputEventScreenTouch:
        if event.pressed and event.position.x > get_viewport().get_visible_rect().size.x * 0.45:
            dragging = true
            last_touch = event.position
        elif not event.pressed:
            dragging = false
    elif event is InputEventScreenDrag and dragging:
        var delta := event.position - last_touch
        rotate_y(-delta.x * sensitivity)
        rotation.x = clampf(rotation.x - delta.y * sensitivity, min_pitch, max_pitch)
        last_touch = event.position
