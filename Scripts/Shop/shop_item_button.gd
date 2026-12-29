extends Button
@export var id = 0

func _ready() -> void:
	var main = get_parent().get_parent().get_parent()
	focus_entered.connect(main._on_button_focus_entered.bind(get_path()))
	pressed.connect(main._on_item_button_pressed.bind(id))
	focus_entered.connect(main._on_item_focus_entered.bind(id))
