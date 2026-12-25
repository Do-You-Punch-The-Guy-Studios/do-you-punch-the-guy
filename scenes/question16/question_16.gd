extends Node2D
@onready var rutabaga = $ScrollContainer/VBoxContainer/Rutabaga
@onready var yesButton = $YesButton;
@onready var noButton = $NoButton;
@onready var parent = get_parent()
@onready var theGuyFaceSprite = $theAction/TheGuyface;
@onready var theGuyFacePunchedSprite = $theAction/TheGuyfacePunched;
		
func _ready():
	parent.setTimer(12)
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
	rutabaga.hide()
	parent._no_pressed()
	yesButton.hide()
	noButton.hide()
	
func on_scrollbar_input(value):
	var max_scroll_value = $ScrollContainer.scroll_vertical.max_value
	var container_height = $ScrollContainer.size.y
	if value >= max_scroll_value - container_height - 5:
		parent.modifyInventory('add', 'RUTABAGA')
	
