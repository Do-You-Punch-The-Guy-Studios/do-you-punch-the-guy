extends Node2D

@onready var yesButton = $YesButton;
@onready var noButton = $NoButton;
@onready var parent = get_parent()
@onready var theGuyFaceSprite = $theAction/TheGuyface;
@onready var theGuyFacePunchedSprite = $theAction/TheGuyfacePunched;

func _ready() -> void:
	parent.modifyInventory("add","COFFEE")
	parent.modifyInventory("add","BEER")
	parent.modifyInventory("add","RUTABAGA")
	parent.modifyInventory("add","HOLYGRAIL")
	parent.modifyInventory("add","GUY")
	parent.modifyInventory("add","PUNCH")
	parent.modifyInventory("add","TACO")


	yesButton.pressed.connect(_yes_pressed);
	noButton.pressed.connect(_no_pressed);
	
func _yes_pressed():
	parent._yes_pressed()
	yesButton.hide()
	noButton.hide()
	if not parent.isPunchDrink:
		await get_tree().create_timer(.25).timeout
		theGuyFaceSprite.hide();
		theGuyFacePunchedSprite.show();
		
func _no_pressed():
	parent._no_pressed()
	yesButton.hide()
	noButton.hide()
