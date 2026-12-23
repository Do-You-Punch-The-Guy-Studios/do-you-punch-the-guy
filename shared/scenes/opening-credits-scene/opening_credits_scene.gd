extends Node2D

@onready var logo = $Logo
@onready var logoSmall = $LogosMALL
@onready var studios = $Studios
@onready var theGuyFace = $TheGuyface
@onready var theGuyBody = $TheGuyBody
@onready var quitButton = $Quit
@onready var doYouPunch = $ADoYouPunchTheGuyGame
@onready var punchAudio = preload("res://shared/assets/sound/797925__artninja__tmnt_2012_brad_myers_inspired_punches_04072025.wav")
@onready var audioPlayer = $AudioStreamPlayer2D;
@onready var logoAnimationPlayer = $Logo/LogoAnimationPlayer
@onready var gameAnimationPlayer = $ADoYouPunchTheGuyGame/GameAnimationPlayer
@onready var studiosAnimationPlayer = $Studios/StudiosAnimationPlayer
@onready var powEffect = $PowEffect
@onready var newGameButton = $newGameButton
@onready var blingButton = $Bling
@onready var levelSelectButton = $LevelSelectButton
@onready var achievementsButton = $AchevementsButton

func _ready() -> void:
	newGameButton.pressed.connect(_newGame)
	quitButton.pressed.connect(_quitGame)
	levelSelectButton.pressed.connect(_levelSelect)
	achievementsButton.pressed.connect(_achevements)
	blingButton.pressed.connect(_unlockables)
	play_intro_sequence()

func play_intro_sequence() -> void:
	studios.modulate.a = 0.0
	studios.show()
	var studio_in = create_tween()
	studio_in.tween_property(studios, "modulate:a", 1.0, 0.4)
	await studio_in.finished
	await get_tree().create_timer(0.8).timeout
	
	var studio_out = create_tween()
	studio_out.tween_property(studios, "modulate:a", 0.0, 0.4)
	await studio_out.finished
	studios.hide()
	
	doYouPunch.modulate.a = 0.0
	doYouPunch.show()
	var sub_in = create_tween()
	sub_in.tween_property(doYouPunch, "modulate:a", 1.0, 0.25)
	await sub_in.finished
	await get_tree().create_timer(1.3).timeout
	
	var sub_out = create_tween()
	sub_out.tween_property(doYouPunch, "modulate:a", 0.0, 0.25)
	await sub_out.finished
	doYouPunch.hide()
	
	powEffect.hide()
	logo.modulate.a = 0.0
	logo.scale = Vector2(1.8, 1.8)
	logo.show()
	
	var title_tween = create_tween().set_parallel(true)
	title_tween.tween_property(logo, "modulate:a", 1.0, 0.14).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_IN)
	title_tween.tween_property(logo, "scale", Vector2.ONE, 0.14).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_IN)
	
	await title_tween.finished
	powEffect.show()
	audioPlayer.stream = punchAudio
	audioPlayer.play()	
	await get_tree().create_timer(0.3).timeout
	powEffect.hide()
	await get_tree().create_timer(1.2).timeout
	displayMenu()

func displayMenu() -> void:
	logoSmall.hide()
	var target_pos = logoSmall.position - Vector2(80, 0) # Subtract from X to move further left
	
	var dock_tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	dock_tween.tween_property(logo, "position", target_pos, 0.45)
	dock_tween.tween_property(logo, "scale", Vector2(0.65, 0.65), 0.45)
		
	var menu_nodes = [theGuyBody, theGuyFace, newGameButton, blingButton, quitButton, achievementsButton, levelSelectButton]
	for node in menu_nodes:
		node.modulate.a = 0.0
		node.show()
		dock_tween.tween_property(node, "modulate:a", 1.0, 0.45)

func _newGame() -> void:
	FadeTransitionScene.change_scene("res://shared/scenes/the-guy-root-scene/the-guy-root-scene.tscn")
	
func _quitGame() -> void:
	get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
	get_tree().quit()
	
func _levelSelect():
	FadeTransitionScene.change_scene("res://shared/scenes/the-guy-root-scene/the-guy-root-scene.tscn")
	
func _achevements():
	FadeTransitionScene.change_scene("res://shared/scenes/the-guy-root-scene/the-guy-root-scene.tscn")

func _unlockables():
	FadeTransitionScene.change_scene("res://shared/scenes/the-guy-root-scene/the-guy-root-scene.tscn")
