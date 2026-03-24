extends Node2D

# 引用子节点
@onready var apple_spawner = $AppleSpawner
@onready var score_label = $UI/ScoreLabel
@onready var lives_label = $UI/LivesLabel
@onready var game_over_layer = $GameOver

# 预加载苹果场景
var apple_scene = preload("res://Apple.tscn")

# 游戏状态变量
var score = 0
var lives = 3

func _ready():
	# 随机种子
	randomize()
	# 初始化显示
	update_score_display()
	update_lives_display()
	# 游戏结束界面不可见
	game_over_layer.visible = false
	$GameOver/RetryButton.process_mode = Node.PROCESS_MODE_ALWAYS

# 计时器回调：生成苹果
func _on_apple_spawner_timeout():
	var apple = apple_scene.instantiate()
	add_child(apple)
	# 随机水平位置，留出边界
	apple.position.x = randf_range(20, get_viewport_rect().size.x - 20)
	apple.position.y = -10
	# 连接苹果的信号
	apple.caught.connect(_on_apple_caught)
	apple.missed.connect(_on_apple_missed)

# 苹果被接住
func _on_apple_caught():
	score += 1
	update_score_display()

# 苹果漏掉
func _on_apple_missed():
	lives -= 1
	update_lives_display()
	if lives <= 0:
		game_over()

# 更新分数显示
func update_score_display():
	score_label.text = "分数: " + str(score)

# 更新生命显示（简单用文字，也可换成心形图片）
func update_lives_display():
	lives_label.text = "生命: " + str(lives)

# 游戏结束逻辑
func game_over():
	apple_spawner.stop()           # 停止生成苹果
	get_tree().paused = true       # 暂停游戏世界
	game_over_layer.visible = true  # 显示结束界面

# 重试按钮回调
func _on_retry_button_pressed():
	print("重试按钮被点击")
	get_tree().paused = false
	get_tree().reload_current_scene()
