extends CharacterBody2D

var velocidad = 50
	
func _physics_process(_delta: float) -> void:
	if $RayCast2D.is_colliding():
		$RayCast2D2.enabled = false
		$RayCast2D.enabled = true
		var body = $RayCast2D.get_collider()
		if body.is_in_group("LosPLayers"):
			$AnimatedSprite2D2.flip_h = true
			$AnimatedSprite2D2.play("attack")
			velocity.x = -velocidad
		
	else:
		$AnimatedSprite2D2.play("idle")
		velocity.x = 0
		$RayCast2D2.enabled = true
		$RayCast2D.enabled = true


	move_and_slide()
	detectar()


func physics_process(_delta: float) -> void:
	if $RayCast2D2.is_colliding():
		$RayCast2D2.enabled = true
		$RayCast2D.enabled = false
		var body = $RayCast2D2.get_collider()
		if body.is_in_group("LosPLayers"):
			$AnimatedSprite2D2.flip_h = false
			$AnimatedSprite2D2.play("attack")
			velocity.x = -velocidad
			
	else:
		$AnimatedSprite2D2.play("idle")
		velocity.x = 0
		$RayCast2D2.enabled = true
		$RayCast2D.enabled = true
		
		
	move_and_slide()
	detectar()
	


func dead():
	set_physics_process(false)
	$ProgressBar.value = 0.0
	$AnimatedSprite2D2.play("hurt")
	await $AnimatedSprite2D2.animation_finished
	queue_free()
	
func detectar():
	for i in get_slide_collision_count():
		var obj = get_slide_collision(i).get_collider()
		if obj.is_in_group("LosPlayers"):
			obj.damage(obj.global_position.x)
