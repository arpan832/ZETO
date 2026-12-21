extends Area2D


# Called when the node enters the scene tree for the first time.


@export_multiline var halua: String = "Zito Log #01: The street seems empty, but the signal is coming from nearby."

func interact() -> String:
	return halua
