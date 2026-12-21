extends CanvasLayer

@onready var panel: Panel = $Panel
@onready var text_label: Label = $Panel/Label

func show_text(new_text: String) -> void:
	text_label.text = new_text
	panel.visible = true

func hide_text() -> void:
	panel.visible = false
