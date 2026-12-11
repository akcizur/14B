extends StaticBody3D

@export var destination := Vector3(-8.1, 0.08, 0.0)
@export var return_destination := Vector3(-3.8, 0.08, 0.0)
var inside := false

func interact(actor: CharacterBody3D) -> void:
    inside = not inside
    actor.global_position = return_destination if inside else destination
    actor.velocity = Vector3.ZERO
    var game := get_tree().current_scene
    if game and game.has_method("show_message"):
        game.show_message("Vstupní hala · E: použít dveře" if inside else "Main Street · E: vstoupit do domu")
