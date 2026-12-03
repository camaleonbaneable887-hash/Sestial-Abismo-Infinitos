
extends Node

const PORT := 7777
const MAX_CLIENTS := 3

func create_host() -> void:
    var peer := ENetMultiplayerPeer.new()
    var error := peer.create_server(PORT, MAX_CLIENTS)

    if error != OK:
        print("Error al crear la partida: ", error)
        return

    multiplayer.multiplayer_peer = peer
    print("Partida creada. Esperando jugadores...")

func join_game(ip: String) -> void:
    var peer := ENetMultiplayerPeer.new()
    var error := peer.create_client(ip, PORT)

    if error != OK:
        print("Error al conectar: ", error)
        return

    multiplayer.multiplayer_peer = peer
    print("Conectando al anfitrión: ", ip)

func disconnect_game() -> void:
    multiplayer.multiplayer_peer = null
    print("Desconectado")
