extends Node2D


@onready var player=$Player
@onready var dialogue=$CanvasLayer
@onready var safe=$CanvasLayer/Safe
@onready var display=$CanvasLayer/Safe/Display

var letter_read=false
var key_returned=false
var safe_code=""
var book_order=[0,1,2,3]
var book_x=[106,211,938,1043]
var book_colors=["Red","Blue","Green","Yellow"]
var book_texts=["Only one guest signed out that night.","I heard two voices in the empty room.","Three knocks woke me at midnight.","All four clocks stopped at once."]
var entered=""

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
	book(100,112,"ed3434")
	book(205,112,"3478ed")
	book(932,112,"35cf62")
	book(1037,112,"f5d442")
	rect(396,170,360,144,"291917")
	rect(404,178,344,128,"684132")
	rect(412,186,328,112,"81533c")
	rect(396,298,360,16,"38221c")
	rect(554,210,48,62,"b8a58b")
	rect(550,206,48,62,"e4d4b5")
	for i in range(5):
		rect(558,216+i*8,32,3,"806d59")
	rect(496,624,160,24,"291917")
	rect(616,196,104,82,"171a20")
	rect(621,201,94,72,"525964")
	rect(627,207,82,60,"20232b")
	if not key_returned:
		rect(630,210,76,54,"3b424d")
		rect(641,229,22,10,"c79c54")
		rect(678,224,16,24,"161920")
		rect(681,227,10,5,"ec574d")
	if key_returned:
		draw_circle(Vector2(640,230),10,Color("d5a452"))
		draw_circle(Vector2(640,230),5,Color("3c2317ff"))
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
	book_order.shuffle()
	for i in range(4):
		safe_code+=str(randi_range(1,9))
	print(safe_code)
	safe.hide()
	for key in["1","2","3","4","5","6","7","8","9","Clear","Close","Unlock"]:
		var button=Button.new()
		button.text=key
		button.custom_minimum_size=Vector2(100,60)
		button.pressed.connect(press_key.bind(key))
		$CanvasLayer/Safe/Keys.add_child(button)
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
	if safe.visible:
		if Input.is_action_just_pressed("ui_cancel"):
			close_safe()
		return
	if dialogue.dialogue_active or key_returned:
		return
	var id=near_book()
	var pressed=Input.is_action_just_pressed("interact")
	if near_desk() and player.position.x>615:
		dialogue.show_prompt("[E] Use Safe")
		if pressed:
			dialogue.hide_prompt()
			player.set_physics_process(false)
			player.stop_movement()
			entered=""
			display.text="----"
			safe.show()
	elif near_desk():
		dialogue.show_prompt("[E] Read Letter")
		if pressed:
			dialogue.show_prompt("[E] Read Letter")
			letter_read=true
			dialogue.show_dialogue("Leave my key inside the safe.\nFour striped books hold the digits.\nThe stories reveal their order.")
	elif id!=-1:
		dialogue.show_prompt("[E] Read "+book_colors[id]+" Book")
		if pressed:
			var index=book_order[id]
			dialogue.show_dialogue(book_texts[index]+"\nOn the cover: "+safe_code[index])
	else:
		dialogue.hide_prompt()
func return_key():
	key_returned=true
	GameManager.has_key=false
	dialogue.hide_prompt()
	queue_redraw()
func book(x,y,color):
	rect(x,y,12,34,color)
	rect(x,y+5,12,3,"e8c891")
	rect(x,y+26,12,3,"e8c891")
func near_book():
	var pos=player.position
	if pos.y<250:
		for i in range(4):
			if abs(pos.x-book_x[i])<50:
				return i
	return -1
func close_safe():
	safe.hide()
	player.set_physics_process(true)
func press_key(key):
	if key=="Close":
		close_safe()
		return
	elif key=="Clear":
		entered=""
	elif key=="Unlock":
		if entered==safe_code:
			close_safe()
			return_key()
			dialogue.show_dialogue("The safe opens. I put the key inside.")
		else:
			entered=""
			display.text="Wrong code"
		return
	elif entered.length()<4:
		entered+=key
	display.text=entered.rpad(4,"-")
