extends CharacterBody2D

var velocidad = 50

func _ready() -> void:
	$AnimatedSprite2D2.play("idle")
	$AnimatedSprite2D2.flip_h = true
	
func _physics_process(_delta: float) -> void:
	if $RayCast2XD.is_colliding():
		var body = $RayCast2XD.get_collider()
		if body.is_in_group("LosPLayers"):
			$AnimatedSprite2D2.play("attack")
			velocity.x = velocidad
		
	else:
		$AnimatedSprite2D2.play("idle")
		velocity.x = 0
	
	move_and_slide()
	detectar()


func dead():
	set_physics_process(false)
	$AnimatedSprite2D2.play("hurt")
	await $AnimatedSprite2D2.animation_finished
	queue_free()
	
func detectar():
	for i in get_slide_collision_count():
		var obj = get_slide_collision(i).get_collider()
		if obj.is_in_group("LosPlayers"):
			obj.damage(obj.global_position.x)
