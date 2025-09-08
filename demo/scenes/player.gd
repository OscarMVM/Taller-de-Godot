extends CharacterBody2D

@export var speed = 400
@export var jump_force = 700
@export var gravity = 1200
var screen_size
var jumping = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# --- Control de Gravedad
	if not is_on_floor():
		self.velocity.y += gravity * delta
	
	# --- Movimiento horizontal ---
	var input_dir := Input.get_axis("move_left", "move_right")  # [-1, 0, 1]
	velocity.x = input_dir * speed
	
	# --- Salto ---
	if Input.is_action_just_pressed("jump") and is_on_floor():
		jumping = true
		velocity.y = -jump_force
	
	# --- Mover con física (actualiza colisiones y estado de suelo) ---
	move_and_slide()
	
	# --- Animaciones ---
	if jumping:
		$AnimatedSprite2D.animation = "jump"
		$AnimatedSprite2D.play()
		jumping = false
	elif is_on_floor():
		if velocity.x != 0:
			$AnimatedSprite2D.animation = "run"
		else:
			$AnimatedSprite2D.animation = "idle"
		$AnimatedSprite2D.play()
		
	$AnimatedSprite2D.flip_h = velocity.x < 0	
