extends Control

var totalPages
var currentPage = 0

func pageUpdater():
	totalPages = int(len(GlobalVariables.global_item_inventory)/12)

func updateInfoItem():
	for i in range(0, 12):
		if i < len(GlobalVariables.global_item_inventory) - (12*currentPage):
			var item_scene = load("res://Scenes/Objects/item.tscn")
			var item = item_scene.instantiate()
			add_child(item)
			print("added child")
			if i%2 == 0:
				item.position = Vector2(11, 28 + (20 * int(i/2)))
			else:
				item.position = Vector2(137, 28 + (20 * int(i/2)))
			var item_type = GlobalVariables.global_item_inventory[i][0]
			var item_id = GlobalVariables.global_item_inventory[i][1]
			if item_type == 0:
				item.get_child(0).text = str($BackgroundObjetsMagies.nonEquipmentItems[item_id][0])
				item.get_child(1).texture = load($BackgroundObjetsMagies.nonEquipmentItems[item_id][-1])
			else:
				item.get_child(0).text = str($BackgroundObjetsMagies.items[item_id][0])
				item.get_child(1).texture = load($BackgroundObjetsMagies.items[item_id][-1])
			item.get_child(0).focus_entered.connect(_on_button_focus_entered.bind(item.get_path(), item_type, item_id))
	updateFocus()
	$Button.grab_focus()

func updateFocus():
	var maxI = len(GlobalVariables.global_item_inventory) - (12*currentPage)
	if maxI > 12 and currentPage == 0:
		maxI = 12
	print(maxI)
	if maxI > 0:
		for i in range(0, 12):
			if i < maxI:
				print(i)
				if i%2 == 0 and i < maxI - 1:
					get_child(i+5).get_child(0).focus_neighbor_right = get_child(i+6).get_child(0).get_path()
				elif i%2 != 0:
					get_child(i+5).get_child(0).focus_neighbor_left = get_child(i+4).get_child(0).get_path()
					
				if i != 0 and i != 1:
					get_child(i+5).get_child(0).focus_neighbor_top = get_child(i+3).get_child(0).get_path()
				if i != maxI - 1 and i != maxI - 2:
					get_child(i+5).get_child(0).focus_neighbor_bottom = get_child(i+7).get_child(0).get_path()
		updatePageButtonFocus(maxI)

func updatePageButtonFocus(maxI):
	print("le max I" + str(maxI))
	if maxI >= 2:
		$Button.focus_neighbor_bottom = get_child(6).get_child(0).get_path()
		get_child(6).get_child(0).focus_neighbor_top = $Button.get_path()
	elif maxI >= 1:
		$Button.focus_neighbor_bottom = get_child(5).get_child(0).get_path()
		get_child(5).get_child(0).focus_neighbor_top = $Button.get_path()

func _on_button_focus_entered(extra_arg_0: NodePath, item_type: int, item_id: int) -> void:
	$HandCursor.global_position = Vector2(get_node(extra_arg_0).global_position.x - 3, get_node(extra_arg_0).global_position.y + 10)
	print(item_id)
	if item_type == 0:
		$Description.text = str($BackgroundObjetsMagies.nonEquipmentItems[item_id][1])
	else:
		$Description.text = "Cet objet n'a pas de description"
func _on_page_button_focus_entered(extra_arg_0: NodePath) -> void:
	$HandCursor.global_position = Vector2(get_node(extra_arg_0).global_position.x - 3, get_node(extra_arg_0).global_position.y + 10)
	$Description.text = ""
