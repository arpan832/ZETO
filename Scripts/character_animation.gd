extends CharacterBody2D

var direction: Vector2 = Vector2.ZERO
var speed: float = 480.0

@onready var anim: AnimatedSprite2D = $left_and_right_animation
@onready var interaction_zone: Area2D = $InteractionZone
@export var dialogue_ui: CanvasLayer

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left", "right", "front", "back")
	velocity = direction * speed
	move_and_slide()
	animation()
func animation() -> void:
	if direction != Vector2.ZERO:
		anim.flip_h = direction.x < 0
		if direction.x != 0:
			anim.play("left")
		elif direction.y > 0:
			anim.play("down")
		elif direction.y < 0:
			anim.play("up")
	else:
		anim.stop()
		anim.frame = 1
		
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		if dialogue_ui and dialogue_ui.panel.visible:
			dialogue_ui.hide_text()
			return

		var targets = interaction_zone.get_overlapping_areas()
		if targets.size() > 0 and targets[0].has_method("interact"):
			var story_text = targets[0].interact()
			if dialogue_ui:
				dialogue_ui.show_text(story_text)
