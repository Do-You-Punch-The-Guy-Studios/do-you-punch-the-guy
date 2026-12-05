extends Node2D

@onready var yesButton = $YesButton;
@onready var noButton = $NoButton;
@onready var taco = $Tacos;
@onready var theGuyFaceSprite = $theAction/TheGuyface;
@onready var theGuyFacePunchedSprite = $theAction/TheGuyfacePunched;
@onready var parent = get_parent()

func _ready():
	yesButton.pressed.connect(_yes_pressed);
	noButton.pressed.connect(_no_pressed);
	taco.pressed.connect(_taco_pressed)

func _yes_pressed():
	parent._yes_pressed()
	yesButton.hide()
	noButton.hide()
	taco.hide()
	if not parent.isPunchDrink:
		await get_tree().create_timer(.25).timeout
		theGuyFaceSprite.hide();
		theGuyFacePunchedSprite.show();
	
func _no_pressed():
	parent._no_pressed()
	yesButton.hide()
	noButton.hide()
	taco.hide()

func _taco_pressed():
	yesButton.hide()
	noButton.hide()
	taco.hide()
	parent._option_3_pressed("Tacos");
	parent.modifyInventory("add", "TACO");	
