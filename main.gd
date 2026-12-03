extends Node3D

@onready var player := $Player
@onready var network := $NetworkManager

func _ready() -> void:
    player.add_to_group("players")
    _build_test_arena()
    _build_hud()

func _build_test_arena() -> void:
    # Cubos decorativos económicos para probar escala y colisiones.
    for i in range(8):
        var block := StaticBody3D.new()
        var mesh := MeshInstance3D.new()
        var shape := CollisionShape3D.new()
        var box := BoxMesh.new()
        box.size = Vector3(2, 2, 2)
        mesh.mesh = box
        mesh.position.y = 1
        var collision := BoxShape3D.new()
        collision.size = Vector3(2, 2, 2)
        shape.shape = collision
        shape.position.y = 1
        block.add_child(mesh)
        block.add_child(shape)
        block.position = Vector3(cos(i * TAU / 8.0) * 9.0, 0, sin(i * TAU / 8.0) * 9.0)
        add_child(block)

func _build_hud() -> void:
    var hud: Control = $CanvasLayer/HUD
    var title := Label.new()
    title.text = "SESTIAL - ABISMO INFINITO | PROTOTIPO"
    title.position = Vector2(12, 8)
    hud.add_child(title)

    var host_button := Button.new()
    host_button.text = "Crear partida"
    host_button.position = Vector2(12, 38)
    host_button.size = Vector2(130, 42)
    host_button.pressed.connect(func(): network.host_game())
    hud.add_child(host_button)

    var address := LineEdit.new()
    address.placeholder_text = "IP del anfitrión"
    address.position = Vector2(150, 38)
    address.size = Vector2(150, 42)
    address.text = "192.168.1.1"
    hud.add_child(address)

    var join_button := Button.new()
    join_button.text = "Unirse"
    join_button.position = Vector2(308, 38)
    join_button.size = Vector2(100, 42)
    join_button.pressed.connect(func(): network.join_game(address.text))
    hud.add_child(join_button)

    var help := Label.new()
    help.text = "WASD / flechas: mover | Espacio: saltar | Clic derecho + arrastrar: cámara | Espacio de ataque: botón aún por añadir"
    help.position = Vector2(12, 88)
    help.add_theme_font_size_override("font_size", 12)
    hud.add_child(help)
