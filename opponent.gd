extends CharacterBody2D
const SPEED = 500
var direction
@onready var player: CharacterBody2D = $"../Player"
@onready var ball: Node2D = $"../Ball"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction = ball.global_position - global_position
	var new_velocity = direction.normalized() * SPEED
	velocity.y = new_velocity.y
	move_and_slide()
