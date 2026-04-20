extends RigidBody2D

func _ready() -> void:
	var mob_type = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	$AnimatedSprite2D.animation = mob_type.pick_random()  #随机选择一个动画
	$AnimatedSprite2D.play()



func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()   #帧结束时释放节点
