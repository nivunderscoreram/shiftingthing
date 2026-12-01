extends CharacterBody2D

const SPIKES = preload("res://scenes/spike.tscn")

@export var speed = 300.0
@export var jump_velocity = -400.0
@export var health = 3
@export var attackable = false
@export var tiring = 3
var attacks = 0
var tired = false
var not_invincible = true
@onready var spike: Marker2D = $spikespawn


func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	move_and_slide()

func attack(spikes: int = 4, space: float = 12.0, delay: float = 0.20):
	
	if tired or health <= 0:
		return
	
	while not is_on_floor():
		$AnimatedSprite2D.play("idle")
		await get_tree().physics_frame
		
	var origin := spike.global_position
	
	if is_on_floor():
		$AnimatedSprite2D.play("staffslamattack")
	await $AnimatedSprite2D.frame_changed
	$AnimatedSprite2D.play("idle")
	
	
	for i in range(spikes):
		if is_queued_for_deletion() or tired:
			return
		
		var offset = space * (i + 1)
		var spread_x = 0.5 + (i * 0.25)
		var right = SPIKES.instantiate()
		right.direction = Vector2(spread_x, 0).normalized()
		get_tree().current_scene.add_child(right)
		right.global_position = origin + Vector2(offset, -30)
		
		var left = SPIKES.instantiate()
		left.direction = Vector2(-spread_x, 0).normalized()
		get_tree().current_scene.add_child(left)
		left.global_position = origin + Vector2(-offset, -30)
	
		await get_tree().create_timer(delay).timeout
	
	attacks += 1
	if attacks >= tiring:
		tire()
	
func tire():
	tired = true
	$attacktimer.stop()
	$jumptimer.stop()
	$AnimatedSprite2D.play("tired")
	$tiringtimer.start()



func _on_area_2d_body_entered(body: Node2D) -> void:
	if attackable == true and not_invincible == true and body.is_in_group("player"):
		if health > 0:
			$AnimatedSprite2D.play("hurt")
			health -= 1
			not_invincible = false
			$invincibletimer.start()
			%hurttimer.start()
			if tired:
				$tiringtimer.stop()
				_on_tiringtimer_timeout()
			if health <= 0:
				health = 0
				$attacktimer.stop()
				$jumptimer.stop()
				$AnimatedSprite2D.play("death")

func _on_hurttimer_timeout() -> void:
	if health > 0:
		$AnimatedSprite2D.play("idle")
	%hurttimer.stop()


func _on_jumptimer_timeout() -> void:
	if tired or health <= 0:
		return
	
	if is_on_floor():
		velocity.y = jump_velocity
		var direction := randf_range(-5.0, 5.0)
		if direction:
			velocity.x = direction * speed
			
			
			attack()
			$attacktimer.start()
		else:
			velocity.x = move_toward(velocity.x, 0, speed)
			


func _on_attacktimer_timeout() -> void:
	attack()


func _on_tiringtimer_timeout() -> void:
	tired = false
	attacks = 0
	if health > 0:
		if %hurttimer.is_stopped():
			$AnimatedSprite2D.play("idle")
		$attacktimer.start()
		$jumptimer.start()


func _on_invincibletimer_timeout() -> void:
	not_invincible = true
