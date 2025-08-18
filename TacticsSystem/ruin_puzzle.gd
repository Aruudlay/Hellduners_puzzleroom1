extends Node3D

@onready var una = $UnaPath/UnaFollow/Una
@onready var duncan = $DuncanPath/DuncanFollow/Duncan/Duncan
@onready var drew = $DrewPath/DrewFollow/Drew
@onready var linnaeus = $LinnaeusPath/LinnaeusFollow/Linnaeus

func _physics_process(delta):
	for partymember in get_tree().get_nodes_in_group("partymember"):
		if partymember is Node3D:
			get_tree().call_group("Monster", "update_target_location", partymember.global_transform.origin)

func _on_door_1_body_entered(body):
	if body.is_in_group("partymember"):
		$CanvasLayer/PanelContainer/VBoxContainer/Door1Button.show()

func _on_door_2_body_entered(body):
	if body.is_in_group("partymember"):
		$CanvasLayer/PanelContainer/VBoxContainer/Door2Button.show()

func _on_door_3_body_entered(body):
	if body.is_in_group("partymember"):
		$CanvasLayer/PanelContainer/VBoxContainer/Door3Button.show()

func _on_door_4_body_entered(body):
	if body.is_in_group("partymember"):
		$CanvasLayer/PanelContainer/VBoxContainer/Door4Button.show()
	
func _on_door_1_button_pressed():
	$Door1Location/Door1/Mesh/AnimationPlayer.play("Door_Open")
	$CanvasLayer/PanelContainer/VBoxContainer/Door1Button.hide()

func _on_door_2_button_pressed():
	$Door2Location/Door2/Mesh/AnimationPlayer.play("Door_Open")
	$CanvasLayer/PanelContainer/VBoxContainer/Door2Button.hide()

func _on_door_3_button_pressed():
	$Door3Location/Door3/Mesh/AnimationPlayer.play("Door_Open")
	$CanvasLayer/PanelContainer/VBoxContainer/Door3Button.hide()

func _on_door_4_button_pressed():
	$Door4Location/Door4/Mesh/AnimationPlayer.play("Door_Open")
	$CanvasLayer/PanelContainer/VBoxContainer/Door4Button.hide()

func _on_drew_first_position_body_entered(body):
	if body.is_in_group("drew"):
		TacticsMovement.drew_isnotmoving.emit()
		
func _on_una_first_position_body_entered(body):
	if body.is_in_group("una"):
		TacticsMovement.una_isnotmoving.emit()
		
func _on_duncan_first_position_body_entered(body):
	if body.is_in_group("duncan"):
		TacticsMovement.duncan_isnotmoving.emit()
		
func _on_linnaeus_first_position_body_entered(body):
	if body.is_in_group("linnaeus"):
		TacticsMovement.linnaeus_isnotmoving.emit()
		
func _on_door_1_animation_player_animation_finished(_anim_name):
	TacticsMovement.una_ismoving.emit()

func _on_door_2_animation_player_animation_finished(_anim_name):
	TacticsMovement.duncan_ismoving.emit()

func _on_door_3_animation_player_animation_finished(_anim_name):
	TacticsMovement.drew_ismoving.emit()

func _on_door_4_animation_player_animation_finished(_anim_name):
	TacticsMovement.linnaeus_ismoving.emit()


func _on_move_monster_button_pressed():
	pass # Replace with function body.
