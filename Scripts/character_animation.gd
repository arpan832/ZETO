extends AnimatedSprite2D

var direction: Vector2 = Vector2(0,0)
var speed : int = 8
# Called when the node enters the scene tree for the first time.
func _physics_process(_delta: float) -> void:
	direction =  Input.get_vector("left","right","front","back")
	position += direction*speed
	animation()

func animation():
	if direction:
		$".".flip_h = direction.x < 0
		if direction.x != 0 :
			$".".play("left")
		else:
			if direction.y>0:
				$".".play("down")
			if direction.y<0:
				$".".play("up")
	else:
		$".".stop()
		$".".frame = 1 
