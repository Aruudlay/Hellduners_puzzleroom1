extends PathFollow3D

@export var speed = 1
var drew_moving : bool = false

func _ready():
	#var drew_path_follow = $"."
	TacticsMovement.connect("drew_ismoving", Callable(self, "drew_start_moving"))
	TacticsMovement.connect("drew_isnotmoving", Callable(self, "drew_stop_moving"))

func _process(delta):
	if drew_moving:
		progress_ratio+= delta * speed
	
func drew_start_moving():
	drew_moving = true
	
func drew_stop_moving():
	drew_moving = false
