extends CharacterBody2D

var velocidad = 130
var salto = 200
var gravedad = 400

var hit = false 

func _physics_process(_delta):
	
	velocity.y += gravedad*_delta
	
	if !hit:
		if Input.is_action_pressed("Right"):
			$Detector.position.x = 24.667
			$Detector.position.y = -0
			velocity.x = velocidad
		
		elif Input.is_action_pressed("Left"):
			$Detector.position.x = -24.667
			$Detector.position.y = -0
			velocity.x = -velocidad
			
		else:
			velocity.x = 0
		
		
		if is_on_floor():
			if Input.is_action_just_pressed("salto"):
				velocity.y = -salto
		animaciones()
	
	
	
	
	move_and_slide()
	detectar_enemigos()

func _input(_event):
	if Input.is_action_just_pressed("Attack") and is_on_floor():
		set_physics_process(false)
		$AnimationPlayer.play("attack")
		await $AnimationPlayer.animation_finished
		set_physics_process(true)
	
	else:
		if Input.is_action_just_pressed("SuperTaco") and is_on_floor():
			set_physics_process(false)
			$AnimationPlayer.play("SuperAttack")
			await $AnimationPlayer.animation_finished
			set_physics_process(true)



func animaciones():
	if is_on_floor():
		if velocity.x > 0:
			$Sprite2D.flip_h = false
			$AnimationPlayer.play("run")
		elif velocity.x < 0:
			$Sprite2D.flip_h = true
			$AnimationPlayer.play("run")
		else:
			$AnimationPlayer.play("idle")
	
	else:
		if velocity.y < 0:
			$AnimationPlayer.play("jump")
			
		elif velocity.y > 0:
			$AnimationPlayer.play("fall")


func damage(pos_EnemieX):
	hit = true
	if global_position.x < pos_EnemieX:
		velocity = Vector2(-100, -100)
	else:
		velocity = Vector2(100, -100)
	
	
	
	$AnimationPlayer.play("Ouch")
	await $AnimationPlayer.animation_finished
	velocity = Vector2(0, 0)
	hit = false
	
	
func detectar_enemigos():
	for i in get_slide_collision_count():
		var obj = get_slide_collision(i).get_collider()
		if obj.is_in_group("LosEnemies"):
			damage(obj.global_position.x)


func _on_detector_body_entered(body):
	if body.is_in_group("LosEnemies"):
		body.dead()
