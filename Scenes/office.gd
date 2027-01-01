extends Node2D


@onready var player=$Player
@onready var dialogue=$CanvasLayer

var letter_read=false
var key_returned=false

func rect(x,y,w,h,color):
	draw_rect(Rect2(x,y,w,h),Color(color))
func _draw():
	rect(-500,-500,2200,1800,"100d12")
	rect(0,0,1152,648,"594039")
	for i in range(18):
		rect(0,i*36,1152,3,"392b28")
	rect(0,0,1152,110,"38252a")
	rect(0,106,1152,8,"21171a")
	rect(0,0,32,648,"21171a")
	rect(1120,0,32,648,"21171a")
	rect(356,260,440,340,"21171a")
	rect(368,272,416,316,"812d38")
	rect(380,284,392,292,"b28a50")
	rect(384,288,384,284,"702431")
	bookshelf(60,20)
	bookshelf(892,20)
	rect(396,170,360,144,"291917")
	rect(404,178,344,128,"684132")
	rect(412,186,328,112,"81533c")
	rect(396,298,360,16,"38221c")
	rect(554,210,48,62,"b8a58b")
	rect(550,206,48,62,"e4d4b5")
	for i in range(5):
		rect(558,216+i*8,32,3,"806d59")
	rect(496,624,160,24,"291917")
	if key_returned:
		draw_circle(Vector2(640,230),10,Color("d5a452"))
		draw_circle(Vector2(640,230),5,Color("81533c"))
		rect(648,227,35,6,"d5a452")
		rect(670,230,5,12,"d5a452")
		rect(679,230,5,9,"d5a452")
func bookshelf(x,y):
	rect(x,y,200,140,"291917")
	rect(x+6,y+6,188,128,"493027")
	var colors=["753536","354b42","394462","987044","683e30"]
	for row in range(3):
		for i in range(12):
			var h=24+(i*7+row*3)%12
			var color=colors[(i+row)%5]
			rect(x+10+i*15,y+42+row*42-h,12,h,color)
		rect(x+6,y+42+row*42,188,6,"81533c")
func _ready():
	$Player/Camera2D.enabled=false
	wall(16,324,32,648)
	wall(1136,324,32,648)
	wall(576,55,1152,110)
	wall(576,648,1152,32)
	wall(576,242,360,144)
	wall(160,90,200,140)
	wall(992,90,200,140)
func wall(x,y,w,h):
	var body=StaticBody2D.new()
	var collision=CollisionShape2D.new()
	var shape=RectangleShape2D.new()
	shape.size=Vector2(w,h)
	collision.shape=shape
	body.position=Vector2(x,y)
	body.add_child(collision)
	add_child(body)
func near_desk():
	var pos=player.position
	return abs(pos.x-576)<150 and pos.y>=314 and pos.y<400
func _process(_delta):
	if dialogue.dialogue_active or key_returned:
		return
	if near_desk():
		if not letter_read:
			dialogue.show_prompt("[E] Read Letter")
		else:
			dialogue.show_prompt("[E] Return Key")
		if Input.is_action_just_pressed("interact"):
			if not letter_read:
				letter_read=true
				dialogue.show_dialogue("You've come so far...\nLeave the caretaker's key on the desk.\nOnly then can I leave.")
			else:
				return_key()
	else:
		dialogue.hide_prompt()
func return_key():
	key_returned=true
	GameManager.has_key=false
	dialogue.hide_prompt()
	queue_redraw()
