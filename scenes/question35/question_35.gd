extends Node2D
#@onready var punchAudio = preload("res://shared/assets/sound/797925__artninja__tmnt_2012_brad_myers_inspired_punches_04072025.wav")
#@onready var audioPlayer = $AudioStreamPlayer2D;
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
	#await get_tree().create_timer(.25, true).timeout
	#var t = create_tween().set_parallel(true)
	#t.tween_property($GuyFist, "scale", Vector2(1,1), .5)	
	#await get_tree().create_timer(.25).timeout
	#audioPlayer.stream = punchAudio
	#audioPlayer.play()
	#await get_tree().create_timer(.25).timeout
	#$PowEffect.show();
	#await get_tree().create_timer(.25).timeout
	#$PowEffect.hide();
	#await get_tree().create_timer(.25).timeout
	#var t2 = create_tween().set_parallel(true)
	#t2.tween_property($GuyFist, "scale", Vector2(0,0), .5)
	#parent.setTimer(5)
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
