extends Control

var shopItems = [11, 8, 3, 17, 21]
var gold = 0
# CANT SELL -> 0, CAN SELL ARMOR -> 1, CAN SELL WEAPONS -> 2
var canSell = 0

# Actions : 0 -> choosing buy/sell/quit, 1 -> choosing item, 2 -> confirmation
var menuActions = []
var chosenItem = 0

# Mode : BUY -> 0, SELL -> 1
var currentMode = 0

func loadShopItems(itemList):
	for i in range(1, 6):
		print("Gate 1")
		get_node("ItemBox" + str(i) + "/ItemName/Button").text = itemList[shopItems[i-1]][0]
		get_node("ItemBox" + str(i) + "/ItemName/Icon").texture = load(itemList[shopItems[i-1]][-1])
		get_node("ItemBox" + str(i) + "/ItemPrice").text = str(itemList[shopItems[i-1]][3]) + "G"

func loadWeapons(itemList):
	for i in range(1, 6):
		print("Gate 1")
		get_node("ItemBox" + str(i) + "/ItemName/Button").text = itemList[shopItems[i-1]][0]
		get_node("ItemBox" + str(i) + "/ItemName/Icon").texture = load(itemList[shopItems[i-1]][-1])
		get_node("ItemBox" + str(i) + "/ItemPrice").text = str(itemList[shopItems[i-1]][3]) + "G"

func loadArmor(itemList):
	for i in range(1, 6):
		print("Gate 1")
		get_node("ItemBox" + str(i) + "/ItemName/Button").text = itemList[shopItems[i-1]][0]
		get_node("ItemBox" + str(i) + "/ItemName/Icon").texture = load(itemList[shopItems[i-1]][-1])
		get_node("ItemBox" + str(i) + "/ItemPrice").text = str(itemList[shopItems[i-1]][3]) + "G"

func loadGold():
	gold = GlobalVariables.gold
	$Gold.text = str(gold) + "G"

func loadPurchaseMenu():
	menuActions.append(0)
	$ItemBox1/ItemName/Button.grab_focus()
	currentMode = 0

func purchaseItem(itemList, itemID):
	var itemPrice = itemList[shopItems[itemID]][3]
	if itemPrice <= gold:
		gold -= itemPrice
		GlobalVariables.global_item_inventory.append(itemID)

func loadAction(actionID):
	match actionID:
		1:
			loadPurchaseMenu()

func _ready() -> void:
	var itemList = $Shopkeep.items
	$BuyButton.grab_focus()
	loadShopItems(itemList)
	loadGold()

func _on_button_focus_entered(extra_arg_0: NodePath) -> void:
	$HandCursor.global_position = Vector2(get_node(extra_arg_0).global_position.x - 10, get_node(extra_arg_0).global_position.y + 10)

func _on_buy_button_pressed() -> void:
	loadAction(1)
