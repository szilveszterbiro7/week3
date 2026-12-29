extends PointLight2D


@export var base_energy=0.9
@export var min_delay=0.5
@export var max_delay=2

func _ready():
	energy=base_energy
	flicker()
func flicker():
	while true:
		await get_tree().create_timer(randf_range(min_delay,max_delay)).timeout
		energy=base_energy*0.3
		await get_tree().create_timer(0.15).timeout
		energy=base_energy
