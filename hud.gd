extends CanvasLayer
signal game_start

func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass

func show_message(text):
	$MessageLabel.text = text
	$MessageLabel.show()
	$MessageTimer.start()
	
func show_game_over():
	show_message("GAME OVER")
	await $MessageTimer.timeout  #awiat等待直到指定信号发出
	
	await get_tree().create_timer(2).timeout #在场景树上创建一个临时的计时器
	show_message("ESACPE")
	await  $MessageTimer.timeout
	$StartButton.show()
	
func update_score(score):
	$ScoreLabel.text = str(score)

func _on_message_timer_timeout() -> void:
	$MessageLabel.hide()
	
func _on_start_button_pressed() -> void:
	$StartButton.hide()
	game_start.emit()
