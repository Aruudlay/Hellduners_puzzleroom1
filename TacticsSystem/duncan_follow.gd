extends PathFollow3D

@export var speed = 1
var duncan_moving : bool = false

func _ready():
	#var duncan_path_follow = $"."
	TacticsMovement.connect("duncan_ismoving", Callable(self, "duncan_start_moving"))
	TacticsMovement.connect("duncan_isnotmoving", Callable(self, "duncan_stop_moving"))

func _process(delta):
	if duncan_moving:
		progress_ratio+= delta * speed
	
func duncan_start_moving():
	duncan_moving = true
	
func duncan_stop_moving():
	duncan_moving = false
