extends Area2D
signal hit #自定义碰撞信号
@export var speed = 400
var screen_size

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
		
	#检测玩家是否在移动
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		#$是引用符号，是get_node()的简写，下面相当于get_node("Ani……2D").paly()
		$AnimatedSprite2D.play()   #播放相应的动画
	else:
		$AnimatedSprite2D.stop()
		
	position += velocity * delta 
	#使用clamp()将position限制在屏幕内
	position = position.clamp(Vector2.ZERO,screen_size)
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false	#左右移动时动画在垂直方向是正的
		$AnimatedSprite2D.flip_h = velocity.x < 0  #向左移动时水平翻转
	if velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0 #y轴向下是正向


func _on_body_entered(body: Node2D) -> void:
	hide()   #玩家被击中后将会消失
	hit.emit()
	#set_deferred()用于在该帧结束时将某项属性设为指定值
	#hit信号发出后我们将碰撞禁用，避免hit信号重复发出
	$CollisionShape2D.set_deferred("disabled", true)

func start(pos):
	position = pos
	#将隐藏的玩家显示
	show()
	#重启碰撞
	$CollisionShape2D.disabled = false
	
