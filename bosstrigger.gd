extends Area2D

const BOSS_SCENE = preload("res://scenes/boss.tscn")
@onready var spawn_point: Marker2D = $Marker2D
var boss_active := false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not boss_active:
		boss_active = true
		spawn_boss()
		%battlemusic.play()
		%ambience.stop()
		
func spawn_boss():
	var boss = BOSS_SCENE.instantiate()
	get_tree().current_scene.add_child(boss)
	boss.global_position = spawn_point.global_position
