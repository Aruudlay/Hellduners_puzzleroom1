extends Area3D


func _on_body_entered(body):
	if body.is_in_group("monster"):
		TacticsMovement.stop_monster.emit()
		TacticsMovement.monster_isnotsearching.emit()
