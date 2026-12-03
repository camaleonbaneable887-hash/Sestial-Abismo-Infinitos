extends Node

signal connection_status(message: String)

const PORT := 2456
const MAX_CLIENTS := 3
var peer: ENetMultiplayerPeer

func host_game() -> Error:
    peer = ENetMultiplayerPeer.new()
    var result := peer.create_server(PORT, MAX_CLIENTS)
    if result != OK:
        connection_status.emit("No se pudo crear la partida: %s" % error_string(result))
        return result
    multiplayer.multiplayer_peer = peer
    connection_status.emit("Partida creada. Puerto %d" % PORT)
    return OK

func join_game(address: String) -> Error:
    peer = ENetMultiplayerPeer.new()
    var result := peer.create_client(address.strip_edges(), PORT)
    if result != OK:
        connection_status.emit("No se pudo conectar: %s" % error_string(result))
        return result
    multiplayer.multiplayer_peer = peer
    connection_status.emit("Conectando a %s..." % address)
    return OK

func leave_game() -> void:
    multiplayer.multiplayer_peer = OfflineMultiplayerPeer.new()
    peer = null
    connection_status.emit("Desconectado")
