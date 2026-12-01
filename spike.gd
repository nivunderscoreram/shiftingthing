extends CharacterBody2D

@export var speed = 100
@export var bounciness = 2
var direction = Vector2.RIGHT
var bounces = 0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation = direction.angle() + PI / 2

func _physics_process(delta: float) -> void:
	var collision := move_and_collide(direction * speed * delta)
	if collision:
		bounces += 1
		if bounces > bounciness:
			queue_free()
			return
		
		direction = direction.bounce(collision.get_normal()).normalized()
		rotation = direction.angle() + PI / 2
