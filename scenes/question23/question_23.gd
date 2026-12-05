extends Node2D

@onready var yesButton = $YesButton;
@onready var noButton = $NoButton;
@onready var shop = $shop;
@onready var theGuyFaceSprite = $theAction/TheGuyface;
@onready var theGuyFacePunchedSprite = $theAction/TheGuyfacePunched;
@onready var parent = get_parent()

func _ready():
	parent.gainOrLoseMoney(2)
	doLightswitchRave()
	yesButton.pressed.connect(_yes_pressed);
	noButton.pressed.connect(_no_pressed);
	shop.pressed.connect(_shop_pressed);
	parent.modifyInventory("add","TACO")

func _yes_pressed():
	parent._yes_pressed()
	yesButton.hide()
	noButton.hide()
	shop.hide()
	await get_tree().create_timer(.25).timeout
	theGuyFaceSprite.hide();
	theGuyFacePunchedSprite.show();
	
func _no_pressed():
	parent._no_pressed()
	yesButton.hide()
	noButton.hide()
	shop.hide()

func _shop_pressed():
	parent._option_3_pressed("shop")
	yesButton.hide()
	noButton.hide()
	shop.hide()
	parent.openShop({"BEER": 1, "PUNCH": 1, "ICECREAM":1, "RUTABAGA":1, "TACO":1, "GUY": 1, })

func doLightswitchRave() -> void:
	var colors: Array[Color] = [
	Color("#000000"),
	Color("#FED689"),
	Color("#88FF89"),
	Color("#83FCFE"),
	Color("#8BB5FE"),
	Color("#D78CFF"),
	Color("#FF8CFF")
]
	var tween := create_tween().set_loops() 
	for i in range(colors.size()):
		tween.tween_callback(func(): $background.color = colors[i])
		tween.tween_interval(.1)
	for i in range(colors.size() - 2, 0, -1):
		tween.tween_callback(func(): $background.color = colors[i])
		tween.tween_interval(.1)
