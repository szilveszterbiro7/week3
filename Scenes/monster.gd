extends Node2D


@export var speed=400
@export var turn_delay=0.5

@onready var player=$"../Player"
@onready var dialogue=$"../CanvasLayer"

var direction=1
var waiting=false
var top=220
var bottom=1820
var caught=false

func _process(delta):
	if caught or dialogue.dialogue_active:
		return
	check_player()
	if waiting or caught:
		return
	position.y+=direction*speed*delta
	if position.y<=top:
		position.y=top
		turn_around()
	elif position.y>=bottom:
		position.y=bottom
		turn_around()
func turn_around():
	waiting=true
	await get_tree().create_timer(turn_delay).timeout
	direction*=-1
	waiting=false
	queue_redraw()
func vision_points():
	return PackedVector2Array([Vector2(-20,40*direction),Vector2(20,40*direction),Vector2(235,300*direction),Vector2(-235,300*direction)])
func _draw():
	draw_colored_polygon(vision_points(),Color(0.449, 0.0, 0.0, 0.59))
func check_player():
	if player.hiding:
		return
	if $Hitbox.overlaps_body(player):
		catch_player()
		return
	var pos=to_local(player.global_position)
	if Geometry2D.is_point_in_polygon(pos,vision_points()):
		catch_player()
func catch_player():
	caught=true
	dialogue.show_dialogue("You were caught...")
	await get_tree().create_timer(1.5).timeout
	get_tree().reload_current_scene()
