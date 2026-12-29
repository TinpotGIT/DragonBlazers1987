extends Button

func _ready() -> void:
	var main = get_parent()
	focus_entered.connect(main._on_page_button_focus_entered.bind(get_path()))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if has_focus():
		if Input.is_action_just_pressed("ui_right"):
			get_parent().currentPage += 1
			text = "P." + str(get_parent().currentPage)
			get_tree().call_group("instanced_items", "queue_free")
			get_parent().updateInfoItem()
		elif get_parent().currentPage != 0 and Input.is_action_just_pressed("ui_left"):
			get_parent().currentPage -= 1
			text = "P." + str(get_parent().currentPage)
			get_tree().call_group("instanced_items", "queue_free")
			get_parent().updateInfoItem()
