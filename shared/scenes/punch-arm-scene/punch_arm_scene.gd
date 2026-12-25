extends Node2D
@onready var powEffectSprite = $theAction/PowEffect;
@onready var punchAudio = preload("res://shared/assets/sound/797925__artninja__tmnt_2012_brad_myers_inspired_punches_04072025.wav")
@onready var audioPlayer = $AudioStreamPlayer2D;
@onready var punchArmLibrary = {
	"peachy": preload("res://shared/scenes/punch-arm-scene/assets/punch-arm.png"), 
	"cowPunchArm": preload("res://shared/scenes/punch-arm-scene/assets/cowPrintPunchArm.png"), 
	}
@onready var punchArm = $theAction/PunchArm;
@onready var parent = get_parent()

var defaultPunchArm = 'peachy'

func _ready():
	if parent.selectedPunchArm != defaultPunchArm:
		switchPunchArm(parent.selectedPunchArm)

func animatePunch(param: String = ""):
	var initialPosition: Vector2 = punchArm.position
	var initialScale: Vector2 = punchArm.scale
	var initialPowScale: Vector2 = powEffectSprite.scale
	
	var targetPosition := Vector2(initialPosition.x - 100, initialPosition.y - 250)
	var targetScale: Vector2 = initialScale
	var targetPowScale: Vector2 = initialPowScale
	
	if param == "punchTheBear":
		targetPosition = Vector2(initialPosition.x - 500, initialPosition.y - 190)
		targetScale = Vector2(1, 1)
		targetPowScale = initialPowScale * (targetScale.x / initialScale.x)

	var punchTween = create_tween().set_parallel(true)
	punchTween.tween_property(punchArm, "position", targetPosition, 0.15).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	punchTween.tween_property(punchArm, "scale", targetScale, 0.15).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	
	audioPlayer.stream = punchAudio
	audioPlayer.play()
	
	await get_tree().create_timer(0.25).timeout
	
	var fistTip: Marker2D = punchArm.get_node("FistTip")
	powEffectSprite.global_position = fistTip.global_position
	powEffectSprite.scale = targetPowScale
	powEffectSprite.show()
	
	await get_tree().create_timer(0.25).timeout
	powEffectSprite.hide()
	powEffectSprite.scale = initialPowScale
	await get_tree().create_timer(0.25).timeout
	
	var returnTween = create_tween().set_parallel(true)
	returnTween.tween_property(punchArm, "position", initialPosition, 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	returnTween.tween_property(punchArm, "scale", initialScale, 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)

	
func switchPunchArm(selectedPunchArm:String):
	var old_visual_size: Vector2 = punchArm.texture.get_size() * punchArm.scale
	punchArm.texture = punchArmLibrary[selectedPunchArm]
	punchArm.scale = old_visual_size / punchArmLibrary[selectedPunchArm].get_size()
