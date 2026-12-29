extends Control

var shopItems = [11, 8, 3, 17, 21]
var gold = 0
# CANT SELL -> 0, CAN SELL ARMOR -> 1, CAN SELL WEAPONS -> 2
var canSell = 0

# Actions : 0 -> choosing buy/sell/quit, 1 -> choosing item, 2 -> confirmation
var menuActions = []
var chosenItem = 0

func loadShopItems(itemList):
	for i in range(1, 6):
		print("Gate 1")
		get_node("ItemBox" + str(i) + "/ItemName/Button").text = itemList[shopItems[i-1]][0]
		get_node("ItemBox" + str(i) + "/ItemName/Icon").texture = load(itemList[shopItems[i-1]][-1])
		get_node("ItemBox" + str(i) + "/ItemPrice").text = str(itemList[shopItems[i-1]][3]) + "G"

func _on_item_focus_entered(id):
	$Description.text = $Shopkeep.items[shopItems[id]][0]

func loadGold():
	gold = GlobalVariables.gold
	$Gold.text = str(gold) + "G"

func loadPurchaseMenu():
	menuActions.append(0)
	$ItemBox1/ItemName/Button.grab_focus()

func purchaseItemGlobal(itemList, itemID):
	var itemPrice = itemList[shopItems[itemID]][3]
	if itemPrice <= gold:
		gold -= itemPrice
		GlobalVariables.global_item_inventory.append(itemID)
		$Gold.text = str(gold) + "G"
	showSuccess("Merci pour votre achat!")

func showSuccess(text):
	$TextSuccess.text = text
	$TextSuccess.show()
	$ExchangeSuccess.start()

func sell_check():
	if canSell == 0:
		$ShopChoice/SellButton.visible = false
		$ShopChoice/BuyButton.position.x += 32
		$ShopChoice/QuitButton.position.x -= 32

func _on_item_button_pressed(id):
	chosenItem = id
	$ShopChoice.hide()
	$PurchaseConfirmation.show()
	$PurchaseConfirmation/BackButton.grab_focus()

func _on_global_purchase_pressed():
	$PurchaseConfirmation.hide()
	$HandCursor.position.x -= 43
	var itemList = $Shopkeep.items
	purchaseItemGlobal(itemList, chosenItem)

func _ready() -> void:
	var itemList = $Shopkeep.items
	sell_check()
	loadShopItems(itemList)
	loadGold()
	$ShopChoice/BuyButton.grab_focus()

func _on_button_focus_entered(extra_arg_0: NodePath) -> void:
	$HandCursor.global_position = Vector2(get_node(extra_arg_0).global_position.x - 10, get_node(extra_arg_0).global_position.y + 10)

func _on_buy_button_pressed() -> void:
	loadPurchaseMenu()


func _on_exchange_success_timeout() -> void:
	$TextSuccess.hide()
	$ShopChoice.show()
	$ShopChoice/BuyButton.grab_focus()
