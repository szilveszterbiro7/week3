extends Node2D

@onready var player=$"../Player"
@onready var dialogue=$"../CanvasLayer"

var keycard_closet=randi_range(0,7)
var has_keycard=false

func rect(x,y,w,h,color):
	draw_rect(Rect2(x,y,w,h),Color(color))
func _draw():
	rect(-500,-500,2200,3000,"100d12")
	rect(200,100,752,1840,"39252a")
	for i in range(46):
		rect(200,100+i*40,752,3,"26191d")
	rect(336,128,480,1792,"554039")
	for i in range(56):
		rect(336,128+i*32,480,2,"392b28")
	rect(432,128,288,1792,"611e28")
	rect(444,128,264,1792,"832d35")
	rect(452,128,4,1792,"bf9050")
	rect(696,128,4,1792,"bf9050")
	rect(328,128,8,1792,"21171a")
	rect(816,128,8,1792,"21171a")
	for i in range(4):
		var y=280+i*448
		closet(224,y)
		closet(816,y)
	rect(496,16,160,112,"21161a")
	rect(504,24,144,104,"54332a")
	rect(516,34,120,82,"40251f")
	rect(622,76,10,10,"d5a452")
	rect(496,1920,160,24,"39251e")
func closet(x,y):
	rect(x,y,112,144,"211518")
	rect(x+4,y+4,104,136,"694535")
	rect(x+10,y+10,44,124,"523126")
	rect(x+58,y+10,44,124,"523126")
	for i in range(3):
		rect(x+17,y+20+i*8,30,4,"2b1c19")
		rect(x+65,y+20+i*8,30,4,"2b1c19")
	rect(x+43,y+70,7,12,"c69a55")
	rect(x+62,y+70,7,12,"c69a55")
	rect(x+16,y+96,32,28,"45271f")
	rect(x+64,y+96,32,28,"45271f")
func _ready():
	wall(316,1024,40,1792)
	wall(836,1024,40,1792)
	wall(576,108,480,40)
	wall(576,1940,480,40)
	dialogue.show_dialogue.call_deferred("Something is patrolling the corridor...\nFind the office keycard hidden in one of the closets.\nPress E to continue.")
func _process(_delta):
	if dialogue.dialogue_active:
		return
	var closet_id=near_closet()
	if player.hiding:
		dialogue.show_prompt("[E] Leave Closet")
	elif closet_id!=-1:
		dialogue.show_prompt("[E] Hide")
	elif near_door():
		if has_keycard:
			dialogue.show_prompt("[E] Enter Office")
		else:
			dialogue.show_prompt("[E] Locked Door")
	else:
		dialogue.hide_prompt()
	if Input.is_action_just_pressed("interact"):
		if player.hiding:
			player.toggle_hiding()
		elif closet_id!=-1:
			player.toggle_hiding()
			if closet_id==keycard_closet and not has_keycard:
				has_keycard=true
				dialogue.show_keycard()
		elif near_door():
			if has_keycard:
				get_tree().change_scene_to_file("res://Scenes/office.tscn")
			else:
				dialogue.show_dialogue("The door is locked. I need a keycard.")
func wall(x,y,w,h):
	var body=StaticBody2D.new()
	var collision=CollisionShape2D.new()
	var shape=RectangleShape2D.new()
	shape.size=Vector2(w,h)
	collision.shape=shape
	body.position=Vector2(x,y)
	body.add_child(collision)
	add_child(body)
func near_closet():
	var pos=player.position
	for i in range(4):
		var y=352+i*448
		if abs(pos.y-y)<80:
			if pos.x<430:
				return i*2
			elif pos.x>722:
				return i*2+1
	return -1
func near_door():
	var pos=player.position
	return abs(pos.x-576)<100 and pos.y<220
