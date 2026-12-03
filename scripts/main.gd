
extends Node3D

@export var world_name: String = "Abismo Infinito"

func _ready() -> void:
    print("Bienvenido a ", world_name)
    print("Mundo 3D iniciado")

    if multiplayer.is_server():
        print("Jugador anfitrión iniciado")
    else:
        print("Modo cliente iniciado")
