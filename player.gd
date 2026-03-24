extends CharacterBody2D

var speed = 300

func _physics_process(delta):
	# 获取左右输入
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed
	move_and_slide()
	# 限制在屏幕水平边界内（假设玩家宽度约32像素，边界留16像素）
	var viewport_size = get_viewport_rect().size
	position.x = clamp(position.x, 16, viewport_size.x - 16)
