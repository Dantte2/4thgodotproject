extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
    $door.connect("body_entered", self._on_Door_body_entered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
    pass


func _on_Door_body_entered(body):
    if body.is_in_group("player"):
        var spawn_point = $interior/PlayerSpawn
        body.global_position = spawn_point.global_position

        # Get player's Camera2D and zoom out
        var player_camera = body.get_node("Camera2D")
        if player_camera:
            player_camera.zoom = Vector2(0.8, 0.8)  # zoom out for interior

        print("Player teleported inside the interior and camera zoomed out")
