extends Node

var multiplayer_peer = ENetMultiplayerPeer.new()

@onready var control: Control = $Control
@export var player_scene: PackedScene
@onready var player_spawner: Node = $PlayerSpawner

func _ready():
	pass

func _on_host_pressed():
	multiplayer_peer.create_server(3002)
	multiplayer.multiplayer_peer = multiplayer_peer
	control.hide()
	if multiplayer.is_server():
		$PlayerSpawner.spawn(multiplayer.get_unique_id())
	

func _on_join_pressed():
	multiplayer_peer.create_client("127.0.0.1", 3002)
	multiplayer.multiplayer_peer = multiplayer_peer
	control.hide()
