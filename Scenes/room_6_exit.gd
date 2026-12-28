extends Area2D

@onready var dialogue_manager=get_node("../CanvasLayer")

var player_nearby=false

func _process(_delta):
	if player_nearby and Input.is_action_just_pressed("interact"):
		GameManager.from_room_6=true
		get_tree().change_scene_to_file("res://Scenes/corridor.tscn")
func _on_body_entered(body):
	if body.name=="Player":
		player_nearby=true
		dialogue_manager.show_prompt("[E] Return to Corridor")
func _on_body_exited(body):
	if body.name=="Player":
		player_nearby=false
		dialogue_manager.hide_prompt()
