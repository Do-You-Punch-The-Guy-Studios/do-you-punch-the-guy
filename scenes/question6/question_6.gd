extends Node2D

@onready var yesButton = $YesButton;
@onready var noButton = $NoButton;
@onready var theGuyFaceSprite = $theAction/TheGuyface;
@onready var theGuyFacePunchedSprite = $theAction/TheGuyfacePunched;
@onready var parent = get_parent()

func _ready():
	yesButton.pressed.connect(_yes_pressed);
	noButton.pressed.connect(_no_pressed);

func _yes_pressed():
	if parent.isPunchDrink != true:
		parent._yes_pressed()
		yesButton.hide()
		noButton.hide()
		await get_tree().create_timer(.25).timeout
		theGuyFaceSprite.hide();
		theGuyFacePunchedSprite.show();
	
func _no_pressed():
	parent._no_pressed()
	parent._gameLoss()
	yesButton.hide()
	noButton.hide()

	
