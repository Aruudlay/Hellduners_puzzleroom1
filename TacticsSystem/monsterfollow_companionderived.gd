extends CharacterBody3D

var monster_active = false
var SPEED = 60
#@export var target_distance: float = 1.0

@onready var nav_agent = $NavigationAgent3D

func _ready():
	TacticsMovement.connect("move_monster", Callable(self, "monster_isactive"))
	TacticsMovement.connect("stop_monster", Callable(self, "monster_isnotactive"))

func monster_isactive():
	print("Monster is active")
	monster_active = true

func monster_isnotactive():
	print("Monster is inactive")
	monster_active = false
	
func _physics_process(delta):
	if monster_active:
		var closest_partymember = get_closest_partymember()
		if closest_partymember:
			var partymember_position = closest_partymember.global_transform.origin
			nav_agent.set_target_position(partymember_position)

			var next_position = nav_agent.get_next_path_position()
			var direction = (next_position - global_transform.origin).normalized()
			var new_velocity = direction * SPEED
			nav_agent.set_velocity(new_velocity)
			
			look_at(closest_partymember.global_transform.origin, Vector3.UP)
			
			var current_location = global_transform.origin
			var next_location = nav_agent.get_next_path_position()
		
			velocity = new_velocity
			move_and_slide()

func update_target_location(target_location):
	nav_agent.target_position = target_location

func get_closest_partymember() -> Node3D:
	var closest: Node3D = null
	var shortest_distance := INF
	var my_position = global_transform.origin

	for partymember in get_tree().get_nodes_in_group("partymember"):
		if partymember is Node3D:
			var distance = my_position.distance_to(partymember.global_transform.origin)
			if distance < shortest_distance:
				shortest_distance = distance
				closest = partymember

	return closest
	

func _on_move_monster_button_pressed():
	TacticsMovement.move_monster.emit()
	print("Move monster button pressed")


func _on_hitbox_body_entered(body):
	if body.is_in_group("partymember"):
		print("Can hit player")
		TacticsMovement.stop_monster.emit()
		print("Monster stopped because in range")
		pass
#		#$MeshInstance3D/AnimationPlayer.play("Monster_Attack")

func _on_hitbox_body_exited(body):
	if body.is_in_group("partymember"):
		print("Hit player escaping")
		pass
