extends Node

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var active_boss = get_tree().get_first_node_in_group("boss")
	if is_instance_valid(active_boss):
		active_boss.attackable = (%player.character == "dagger")
	if %player.character == "frog":
		%mantilemap.hide()
		%frogtilemap.show()
	else:
		%mantilemap.show()
		%frogtilemap.hide()
