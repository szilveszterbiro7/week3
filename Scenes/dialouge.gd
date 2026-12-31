extends CanvasLayer

@onready var panel=$Panel
@onready var dialogue_label=$Panel/MarginContainer/Label
@onready var prompt=$Interaction
@onready var tabletop=get_node_or_null("../Tabletop")
@onready var keycard_popup=$KeycardPopup

var dialogue_active=false
var can_close=false
var prompt_text=""

func _ready():
	prompt.modulate.a=0
	panel.hide()
	keycard_popup.hide()
func show_dialogue(message: String):
	dialogue_label.text=message
	panel.show()
	dialogue_active=true
	can_close=false
func hide_dialogue():
	panel.hide()
	keycard_popup.hide()
	dialogue_active=false
func _process(delta):
	var inspecting=tabletop!=null and tabletop.inspect_active
	if prompt_text!="" and not dialogue_active and not inspecting:
		prompt.text=prompt_text
		prompt.modulate.a=move_toward(prompt.modulate.a,1,delta*6)
	else:
		prompt.modulate.a=move_toward(prompt.modulate.a,0,delta*6)
	if dialogue_active:
		if not Input.is_action_pressed("interact"):
			can_close = true
		if can_close and Input.is_action_just_pressed("interact"):
			call_deferred("hide_dialogue")
func show_prompt(message):
	prompt_text=message
func hide_prompt():
	prompt_text=""
func show_keycard():
	keycard_popup.show()
	dialogue_active=true
	can_close=false
