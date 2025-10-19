class_name PlayerSpawner extends MultiplayerSpawner

@export var player_scene: PackedScene

@export_category("Configurations")
@export var spawn_points: Array[Node3D]

@export var spawn_in_empty: bool

var players = {}

func _ready():
	spawn_function = spawn_player

	if multiplayer.is_server():
		multiplayer.peer_connected.connect(spawn)
		multiplayer.peer_disconnected.connect(remove_player)

func spawn_player(data):
	var player = player_scene.instantiate()
	player.set_multiplayer_authority(data)
	players[data] = player

	var spawn_position: Vector3 = Vector3.ZERO

	if spawn_points.size() > 0:
		if spawn_in_empty:
			for spawn_point: Node3D in spawn_points:
				if spawn_point.get_child_count() == 0:
					spawn_position = spawn_point.global_position
					spawn_point.add_child(Node3D.new())
					break
		else:
			var index := absi(int(data)) % spawn_points.size()
			spawn_position = spawn_points[index].global_position

	player.global_position = spawn_position
	player.name = str(data)
	return player

func remove_player(data):
	if players.has(data):
		players[data].queue_free()
		players.erase(data)
