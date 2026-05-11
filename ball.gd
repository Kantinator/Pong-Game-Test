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
var nodeId: int
var node_ref
@onready var game_manager: Node2D = %"Game Manager"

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
		nodeId = collision.get_collider_id()
		print(nodeId)
		if nodeId == 36087793114 || nodeId == 36138124765:
			node_ref = instance_from_id(nodeId)
			if node_ref and node_ref is Node2D:
				#var pos = node_ref.global_position
				#var collisionPoint = collision.get_position()
				#var relativeCollisionPoint = collisionPoint.y - pos.y
				#var paddleZoneHit = get_paddle_zone(relativeCollisionPoint)
				#print(paddleZoneHit)
				speed += 100
		direction = direction.bounce(collision.get_normal())
	#position.x += directionX * speedX * delta
	#position.y += directionY * speedY * delta

func get_random_direction() ->	Vector2:
	var new_direction = Vector2()
	new_direction.x = -1
	new_direction.y = randf_range(-1, 1)
	return new_direction.normalized()

func get_paddle_zone(relCollPoint) -> int:
	if relCollPoint > -140 and relCollPoint < -90:
		return 1
	elif relCollPoint > 40 and relCollPoint < 100:
		return 2
	else:
		return 3

	
func _on_goal_left_body_entered(body: Node2D) -> void:
	await get_tree().create_timer(0.7).timeout
	screenSize = get_viewport_rect().size
	position = Vector2(screenSize.x/2, screenSize.y/2)
	direction = get_random_direction()
	game_manager.add_score_P1()

func _on_goal_right_body_entered(body: Node2D) -> void:
	await get_tree().create_timer(0.7).timeout
	screenSize = get_viewport_rect().size
	position = Vector2(screenSize.x/2, screenSize.y/2)
	direction = get_random_direction()
	game_manager.add_score_P2()
