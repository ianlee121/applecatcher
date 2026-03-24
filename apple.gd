extends Area2D

var speed = 150

# 定义信号
signal caught
signal missed

func _ready():
	# 连接自身的 body_entered 信号（也可以在编辑器里手动连接，这里用代码连接更可靠）
	body_entered.connect(_on_body_entered)

func _physics_process(delta):
	# 向下移动
	position.y += speed * delta
	# 超出底部则发射 missed 信号并删除
	if position.y > get_viewport_rect().size.y:
		missed.emit()
		queue_free()

func _on_body_entered(body):
	# 与玩家碰撞时发射 caught 信号并删除
	if body.name == "Player":
		caught.emit()
		queue_free()
