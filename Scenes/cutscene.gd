extends Control


@export var pictures:Array[Texture2D]
@export var typing_speed=30
@export var next_scene:PackedScene

@onready var picture=$TextureRect
@onready var dialogue=$Dialogue
@onready var continue_label=$Continue

var current=0
var letters=0
var typing=false
var lines=["I made it out... It's finally over.",
"Wait... There's someone still inside.",
"The caretaker's key... I still have it.",
"I can't leave them here. I have to go back."]

func _ready():
	show_cutscene()
func show_cutscene():
	if current>=pictures.size() or current>=lines.size():
		if next_scene:
			get_tree().change_scene_to_packed(next_scene)
		else:
			get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
		return
	picture.texture=pictures[current]
	dialogue.text=lines[current]
	dialogue.visible_characters=0
	letters=0
	typing=true
	continue_label.hide()
func _process(delta):
	if typing:
		letters+=typing_speed*delta
		dialogue.visible_characters=int(letters)
		if letters>=dialogue.text.length():
			finish_typing()
func finish_typing():
	typing=false
	dialogue.visible_characters=-1
	continue_label.show()
func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode==KEY_ENTER or event.keycode==KEY_KP_ENTER:
			if typing:
				finish_typing()
			else:
				current+=1
				show_cutscene()
