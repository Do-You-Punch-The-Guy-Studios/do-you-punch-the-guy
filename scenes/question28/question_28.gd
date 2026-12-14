extends Node

@onready var phoneReciever = $PhoneReciever
@onready var phoneBase = $PhoneBase
@onready var punchAudio = preload("res://shared/assets/sound/797925__artninja__tmnt_2012_brad_myers_inspired_punches_04072025.wav")
@onready var audioPlayer = $AudioStreamPlayer2D;
@onready var yesButton = $YesButton;
@onready var noButton = $NoButton;
@onready var phoneButton = $PhoneAFriend
@onready var fiftyButton = $FiftyFifty
@onready var parent = get_parent()
@onready var theGuyFaceSprite = $theAction/TheGuyface;
@onready var theGuyFacePunchedSprite = $theAction/TheGuyfacePunched;

func _ready() -> void:
	yesButton.pressed.connect(_yes_pressed);
	noButton.pressed.connect(_no_pressed);
	fiftyButton.pressed.connect(_fifty_pressed)
	phoneButton.pressed.connect(_phone_a_friend_pressed)
	
func _yes_pressed():
	parent._yes_pressed()
	yesButton.hide()
	noButton.hide()
	if not parent.isPunchDrink:
		await get_tree().create_timer(.25).timeout
		theGuyFaceSprite.hide();
		theGuyFacePunchedSprite.show();
		
	parent.gainOrLoseMoney(500000)

func _no_pressed():
	parent._no_pressed()
	yesButton.hide()
	noButton.hide()
	phoneButton.hide()
	fiftyButton.hide()
	
func _fifty_pressed():
	phoneButton.hide()
	fiftyButton.hide()
	
func _phone_a_friend_pressed():
	yesButton.hide()
	noButton.hide()
	phoneButton.hide()
	fiftyButton.hide()
	#modulate.a = 0.0
	var tween1 = create_tween()
	var tween2 = create_tween()
	var tween3 = create_tween()
	var tween4 = create_tween()
	var tween5 = create_tween()
	var tween6 = create_tween()
	tween1.tween_property(phoneReciever, "scale", Vector2(2.5, 2.5), 1.0).set_trans(Tween.TRANS_SINE)
	tween1.parallel().tween_property(phoneReciever, "modulate:a", 1.0, 1.0)
	tween2.tween_property(phoneBase, "scale", Vector2(2, 2), 1.0).set_trans(Tween.TRANS_SINE)
	tween2.parallel().tween_property(phoneBase, "modulate:a", 1.0, 1.0)
	tween3.tween_property(phoneReciever, "rotation", deg_to_rad(90), 0.5)
	tween3.parallel().tween_property(phoneReciever, "modulate:a", 1.0, 1.0)
	var target_x = phoneReciever.position.x + 175.0
	tween5.tween_property(phoneReciever, "position:x", target_x, 0.5)
	tween5.parallel().tween_property(phoneReciever, "modulate:a", 1.0, 1.0)
	tween4.tween_property(phoneBase, "position:y", 150.0, 0.5).as_relative()
	tween4.parallel().tween_property(phoneBase, "modulate:a", 1.0, 1.0)
	tween6.tween_property(phoneReciever, "position:y", 70.0, 0.5).as_relative()
	tween6.parallel().tween_property(phoneReciever, "modulate:a", 1.0, 1.0)
	await get_tree().create_timer(1).timeout
	parent._gameLoss()
