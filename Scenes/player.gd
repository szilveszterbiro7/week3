extends CharacterBody2D


@export var speed=400

@onready var animated_sprite=$AnimatedSprite2D
@onready var tabletop=get_node_or_null("../Tabletop")
@onready var dialogue=get_node_or_null("../CanvasLayer")

var hiding=false

func _ready():
	if get_parent().name=="Corridor" and GameManager.from_room_6:
		position=Vector2(341,110)
		GameManager.from_room_6=false
func _physics_process(_delta):
	if hiding:
		stop_movement()
		return
	if dialogue and dialogue.dialogue_active:
		stop_movement()
		return
	if tabletop and tabletop.inspect_active:
		stop_movement()
		return
	var direction=Input.get_vector("left","right","up","down")
	velocity=direction*speed
	if direction==Vector2.ZERO:
		animated_sprite.play("idle")
	else:
		animated_sprite.play("walk")
	move_and_slide()
func stop_movement():
	velocity=Vector2.ZERO
	animated_sprite.play("idle")
func toggle_hiding():
	hiding=not hiding
	animated_sprite.visible=not hiding
	$PlayerLight.visible=not hiding
	$Flashlight.visible=not hiding
	$Flashlight.set_process(not hiding)
