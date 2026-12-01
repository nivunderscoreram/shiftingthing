extends Area2D

@onready var detination: Marker2D = $Marker2Da


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and detination:
		body.global_position = detination.global_position
