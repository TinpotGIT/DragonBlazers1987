extends Button

@export var info : Array = [0, 0, 0]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	updateFocus()
	
func updateFocus():
	var main = get_parent().get_parent()
	focus_entered.disconnect(main._on_button_focus_entered)
	focus_entered.connect(main._on_button_focus_entered.bind(get_path(), info))
