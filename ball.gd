extends CharacterBody2D
const INITIAL_SPEED = 800
var speedX = 400
var speedY = 400
var directionX = -1
var directionY = 1
var modifier = 0
var screenSize: Vector2
var direction: Vector2
var speed: int = INITIAL_SPEED
var angle: float
var id: int
var node_ref = instance_from_id(36188456416)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screenSize = get_viewport_rect().size
	print(screenSize)
	position = Vector2(screenSize.x/2, screenSize.y/2)
	direction = get_random_direction()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var collision = move_and_collide(direction * speed * delta)
	if collision:
		if collision.get_collider_id() == 36188456416:
			if node_ref and node_ref is Node2D:
				var pos = node_ref.global_position
				var collisionPoint = collision.get_position()
				var relativeCollisionPoint = collisionPoint.y - pos.y
				print(relativeCollisionPoint)
				if relativeCollisionPoint > -140 and relativeCollisionPoint < -90:
					print(1)
				elif relativeCollisionPoint > 40 and relativeCollisionPoint < 100:
					print(3)
				else:
					print(2)
		direction = direction.bounce(collision.get_normal())
		
	#position.x += directionX * speedX * delta
	#position.y += directionY * speedY * delta

func get_random_direction() ->	Vector2:
	var new_direction = Vector2()
	new_direction.x = -1
	new_direction.y = randf_range(-1, 1)
	return new_direction.normalized()

func get_paddle_zone() -> int:
	
