extends CharacterBody2D

const SPEED = 250

@onready var anim_sprite: AnimatedSprite2D = $AnimatedSprite2D

var state: String = "idle"         
var direction: String = "down"     
var is_attacking: bool = false     

func _physics_process(delta: float) -> void:
    handle_input()
    play_animation()
    move_and_slide()


func handle_input():
    # Disable movement while attacking
    if is_attacking:
        velocity = Vector2.ZERO
        return

    var input_vector = Vector2(
        Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
        Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
    ).normalized()

    # Check for attack first
    if Input.is_action_just_pressed("attack"):
        state = "attack"
        is_attacking = true
        velocity = Vector2.ZERO
        return

    # Handle movement
    if input_vector != Vector2.ZERO:
        state = "walk"
        velocity = input_vector * SPEED

        # Update direction based on dominant axis
        if abs(input_vector.x) > abs(input_vector.y):
            direction = "right" if input_vector.x > 0 else "left"
        else:
            direction = "down" if input_vector.y > 0 else "up"
    else:
        state = "idle"
        velocity = Vector2.ZERO


func play_animation():
    var anim_name = state + "_" + direction

    if anim_sprite.animation != anim_name:
        anim_sprite.play(anim_name)

    # If we just started an attack, connect to animation finished
    if state == "attack" and !anim_sprite.is_playing():
        anim_sprite.play(anim_name)

    if state == "attack" and not anim_sprite.animation_finished.is_connected(_on_attack_finished):
        anim_sprite.animation_finished.connect(_on_attack_finished)


func _on_attack_finished():
    # Attack animation is done
    is_attacking = false
    state = "idle"
    anim_sprite.animation_finished.disconnect(_on_attack_finished)
