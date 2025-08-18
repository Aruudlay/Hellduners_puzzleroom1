extends PathFollow3D

@export var speed = 1
var una_moving : bool = false

func _ready():
	var _una_path_follow = $".."
	TacticsMovement.connect("una_ismoving", Callable(self, "una_start_moving"))
	TacticsMovement.connect("una_isnotmoving", Callable(self, "una_stop_moving"))

func _process(delta):
	if una_moving:
		progress_ratio+= delta * speed
	
func una_start_moving():
	una_moving = true
	
func una_stop_moving():
	una_moving = false
