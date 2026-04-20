extends Node
@export var mob_scene: PackedScene
var score

func _ready() -> void:
	pass	

func _process(delta: float) -> void:
	pass

func game_over() -> void:
	$ScoreTimer.stop()  #停止计分
	$HUD.show_game_over()
	$MobTimer.stop()  #停止出怪

func start_game():
	score = 0
	$Player.start($StartPosition.position)
	$HUD.update_score(score)  #计分板清零
	get_tree().call_group("mobs","queue_frees")
	$StartTimer.start()


func _on_mob_timer_timeout() -> void:
	#将场景实例化为一个临时节点
	var mob = mob_scene.instantiate()
	
	#设置怪物出现的起点，在MobPath上随机取点
	var mob_spawm_path = $MobPath/MobSpawnLocation
	#progress属性是沿着路径走过的长度（以像素计）
	#progress_raito也类似，不过是以比例计算，比如取0.5时，选到的就是路径的中点
	mob_spawm_path.progress_ratio = randf()   
	mob.position = mob_spawm_path.position
	
	#设置怪物的行进方向,旋转弧度增加PI/2以保证怪物是向内生成的
	var direction = mob_spawm_path.rotation + PI/2
	#让怪物的行进方向有一定随机性
	direction += randf_range(-PI/4,PI/4)
	mob.rotation = direction
	
	#为怪物设置随机的速度
	var speed = randf_range(150,250)
	var velocity = Vector2.RIGHT * speed
	mob.linear_velocity = velocity.rotated(direction)
	
	#将临时实例添加到场景树上
	add_child(mob)
	
#开始出怪与计分
func _on_start_timer_timeout() -> void:
	$ScoreTimer.start()
	$MobTimer.start()

func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)

func _on_hud_game_start() -> void:
	start_game()
