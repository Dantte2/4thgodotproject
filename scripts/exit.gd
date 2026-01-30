extends Area2D

func _ready():
    connect("body_entered", Callable(self, "_on_exit_door_body_entered"))

func _on_exit_door_body_entered(body):
    if body.is_in_group("player"):
        var main_scene = get_tree().current_scene  # get currently active scene (main scene)
        
        if main_scene and main_scene.has_node("ExitSpawn"):
            var exit_spawn = main_scene.get_node("ExitSpawn")
            body.global_position = exit_spawn.global_position
            
            # Remove the interior node (assuming it's a child of main_scene)
            if main_scene.has_node("interior"):
                main_scene.get_node("interior").visible = true
            
            print("Player exited the interior and teleported outside")
        else:
            print("ExitSpawn or main scene not found!")
