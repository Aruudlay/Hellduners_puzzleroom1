extends PathFollow3D

@export var speed = 1
var linnaeus_moving : bool = false

func _ready():
	#var linnaeus_path_follow = $"."
	TacticsMovement.connect("linnaeus_ismoving", Callable(self, "linnaeus_start_moving"))
	TacticsMovement.connect("linnaeus_isnotmoving", Callable(self, "linnaeus_stop_moving"))

func _process(delta):
	if linnaeus_moving:
		progress_ratio+= delta * speed
	
func linnaeus_start_moving():
	linnaeus_moving = true
	
func linnaeus_stop_moving():
	linnaeus_moving = false
