extends Node2D


@onready var beam=$Beam

func _ready():
	create_beam()
	beam.enabled=GameManager.flashlight_on
func _process(_delta):
	look_at(get_global_mouse_position())
	if Input.is_action_just_pressed("flashlight"):
		GameManager.flashlight_on=not GameManager.flashlight_on
		beam.enabled=GameManager.flashlight_on
func create_beam():
	var image=Image.create_empty(256,192,false,Image.FORMAT_RGBA8)
	for x in range(256):
		for y in range(192):
			var distance=x/256.0
			var width=4+distance*92.0
			var side=abs(y-96.0)
			var brightness=1.0-smoothstep(width*0.5,width,side)
			brightness*=1.0-smoothstep(0.35,1.0,distance)
			image.set_pixel(x,y,Color.WHITE*brightness)
	beam.texture=ImageTexture.create_from_image(image)
