extends CanvasLayer

signal restart_requested

func _ready():
	$Button.pressed.connect(_on_restart_requested)

func _on_restart_requested():
	restart_requested.emit()
