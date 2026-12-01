extends Area2D
@onready var bosstrigger: Area2D = %bosstrigger

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		await get_tree().create_timer(1.0).timeout
		body.death()
		
		get_tree().call_group("boss", "queue_free")
		
		if bosstrigger:
			bosstrigger.boss_active = false
