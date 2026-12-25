extends Node

var selectedPunchArm = 'peachy'
var currentQuestionIndex = 0;
var currentQuestion: Variant;
var nextQuestionIndex  = 1;
var questionIndexes: Array = [];
var rng = RandomNumberGenerator.new();
var questionInfo = {};
var skip = true;
var isPunchDrink = false;
var theShopInstance;
var choices = [
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
	false, false, false, false, false, false, false, false, false, false, false,
];
@onready var audioPlayer = $AudioStreamPlayer2D;
@onready var nextButton = $NextButton;
@onready var leaveButton = $leave;
@onready var punchArmScene = $PunchArmScene;
@onready var timerText = $TimerText;
@onready var timer = $Timer;
@onready var inventory = $PlayerInventory;
@onready var sipAudio = preload("res://shared/assets/sound/Sip.wav")
@onready var theShop = preload("res://shared/scenes/shop/theShop.tscn");
@onready var youLoseScene = preload("res://shared/scenes/you-loose-scene/you-lose-scene.tscn")
@onready var questionScenes = {
	"question1":preload("res://scenes/question1/question1.tscn"), 
	"question2":preload("res://scenes/question2/question2.tscn"), 
	"question3":preload("res://scenes/question3/question3.tscn"),
	"question4":preload("res://scenes/question4/question4.tscn"),
	"question5":preload("res://scenes/question5/question5.tscn"),
	"question6":preload("res://scenes/question6/question6.tscn"),
	"question7":preload("res://scenes/question7/question7.tscn"),
	"question8":preload("res://scenes/question8/question8.tscn"),
	"question9":preload("res://scenes/question9/question9.tscn"),
	"question10":preload("res://scenes/question10/question10.tscn"),
	"question11":preload("res://scenes/question11/question11.tscn"),
	"question12":preload("res://scenes/question12/question12.tscn"),
	"question13":preload("res://scenes/question13/question13.tscn"),
	"question14":preload("res://scenes/question14/question14.tscn"),
	"question15":preload("res://scenes/question15/question15.tscn"),
	"question16":preload("res://scenes/question16/question16.tscn"),
	"question17":preload("res://scenes/question17/question17.tscn"),
	"question18":preload("res://scenes/question18/question18.tscn"),
	"question19":preload("res://scenes/question19/question19.tscn"),
	"question20":preload("res://scenes/question20/question20.tscn"),
	"question21":preload("res://scenes/question21/question21.tscn"),
	"question22":preload("res://scenes/question22/question22.tscn"),
	"question23":preload("res://scenes/question23/question23.tscn"),
	"question24":preload("res://scenes/question24/question24.tscn"),
	"question25":preload("res://scenes/question25/question25.tscn"),
	"question26":preload("res://scenes/question26/question26.tscn"),
	"question27":preload("res://scenes/question27/question27.tscn"),
	"question28":preload("res://scenes/question28/question28.tscn"),
	"question29":preload("res://scenes/question29/question29.tscn"),
	"question30":preload("res://scenes/question30/question30.tscn"),
	"question31":preload("res://scenes/question31/question31.tscn"),
	"question32":preload("res://scenes/question32/question32.tscn"),
	"question33":preload("res://scenes/question33/question33.tscn"),
	"question34":preload("res://scenes/question34/question34.tscn"),
	"question35":preload("res://scenes/question35/question35.tscn"),
	"question36":preload("res://scenes/question36/question36.tscn"),
	"question37":preload("res://scenes/question37/question37.tscn"),

	};
	
func _process(_delta):
	if(timerText && timerText.visible):
		timerText.text = "%02d:%02d" % timeLeft()

func _ready():
	nextQuestionIndex = FadeTransitionScene.startingLevel
	setPunchArmSkin(selectedPunchArm)
	timer.timeout.connect(_on_timer_timeout)
	leaveButton.pressed.connect(closeShop);
	nextButton.pressed.connect(_nextButtonPressed);
	rng.randomize()

	for i in range(2, 32):
		questionIndexes.append(i);
		#Account for Unhinged Questions and the grail Here
	
	questionIndexes.shuffle();
	changeQuestion();
	
func changeQuestion() -> void:
	hideTimer()
	
	if is_instance_valid(currentQuestion):
		self.remove_child(currentQuestion)
		currentQuestion.queue_free()
		currentQuestion = null
	
	skip = false

	if questionIndexes.is_empty():
		print("All numbers have been used!")
	#currentQuestionIndex = 35;
	currentQuestionIndex = nextQuestionIndex	
	Unlockables.unlock_level(currentQuestionIndex)

	nextQuestionIndex = questionIndexes.back()
	questionIndexes.pop_back()
	
	
	currentQuestion = questionScenes["question" + str(currentQuestionIndex)].instantiate()
	self.add_child(currentQuestion)
	nextButton.move_to_front()

func fadeOnChangeQuestion():
	FadeTransitionScene.change_scene("", changeQuestion, 0.25)


func _yes_pressed(optionalParam: String = '') -> void:
	hideTimer()
	var was_punch_drink: bool = isPunchDrink
	if not was_punch_drink:
		punchArmScene.animatePunch(optionalParam)
	else:
		audioPlayer.stream = sipAudio
		audioPlayer.play()
		inventory.updateInventory("remove", "PUNCH")
	await get_tree().create_timer(0.25).timeout
	if was_punch_drink:
		inventory.unPunch()
	choices[currentQuestionIndex] = "yes"
	nextButton.show()

	
func _no_pressed():
	hideTimer()
	choices[currentQuestionIndex]='no'
	nextButton.show()
	
func _option_3_pressed(option3String):
	hideTimer()
	choices[currentQuestionIndex]=option3String
	nextButton.show()
	
func _nextButtonPressed():
	nextButton.hide()
	fadeOnChangeQuestion()
	
func setPunchArmSkin(punchArmSkin: String):
	punchArmScene.switchPunchArm(punchArmSkin)

	
func openShop(shopContents: Dictionary):
	punchArmScene.hide();
	leaveButton.show();
	for label in find_children("Question", "Label", true, false):
		label.hide()
	theShopInstance = theShop.instantiate()
	theShopInstance.stock = shopContents
	self.add_child(theShopInstance);
	inventory.showTooltips();
	
func sellToShop(itemName: String):
	theShopInstance.updateShop("add", itemName)

	
func closeShop():
	leaveButton.hide();
	punchArmScene.show();
	for label in find_children("Question", "Label", true, false):
		label.show()
	self.remove_child(theShopInstance)
	inventory.hideTooltips();
	
func modifyInventory(addOrRemove: String, itemName: String):
		inventory.updateInventory(addOrRemove, itemName);
	
func gainOrLoseMoney(amount: int):
	inventory.gainOrLoseMoney(amount);

func loseAllMoney():
	inventory.loseAllMoney();
	
func _gameLoss(params = ""):
	nextButton.hide();
	var youLoseInstance = youLoseScene.instantiate()
	if (currentQuestionIndex == 19):
		params = "noFist"
	youLoseInstance.params = params
	self.add_child(youLoseInstance)	

func setTimer(numberOfSeconds):
	timer.wait_time = numberOfSeconds
	timer.one_shot = true
	timerText.show()
	timer.start()
	
func hideTimer():
	timer.stop()
	timerText.hide()

func timeLeft():
	var time_left = timer.time_left;
	var minute = floor(time_left / 60)
	var seconds = int(time_left) % 60
	return [minute, seconds]
	
func _on_timer_timeout():
	for button in find_children("*", "BaseButton", true, false):
		button.hide()
	_gameLoss()

 
