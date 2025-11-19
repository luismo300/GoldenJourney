extends CharacterBody2D

#sonido
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var paso_sonido: AudioStreamPlayer2D = $music_effect

#Fisica
@export var move_speed: float
@export var jump_speed: float
@export var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var gravity_default = gravity
var move_speed_default = move_speed
var jump_speed_default = jump_speed

#anima mov
var is_facing_right = true
var posicion_inicial_y: float



#
var puede_mover = true



@onready var callback = Callable(self, "_on_lose_recibida")


func _ready():
	add_to_group("Player")
	posicion_inicial_y = global_position.y
	
	
	aparecer_con_destello()
	#for control in get_tree().get_nodes_in_group("Control"):
		#control.connect("victoria", Callable(self, "_pausa"))
	if not GlobalControl.is_connected("lose", callback):
		GlobalControl.connect("lose", Callable(self, "_pausa"))
	var puerta = get_tree().get_current_scene().get_node("World/puerta_ganar")
	if puerta and not puerta.is_connected("victoriaFin", Callable(self, "_anima_entrar")):
		puerta.connect("victoriaFin", Callable(self, "_anima_entrar"))
	if puerta and not puerta.is_connected("victoriaFin3", Callable(self, "_anima_entrar")):
		puerta.connect("victoriaFin3", Callable(self, "_anima_entrar"))

	 
	


func _physics_process(delta):
	if not puede_mover:
		return
	_nadar()
	anima()
	jump(delta)
	move_x()
	flip()
	move_and_slide()
	

	
	
	
	

func jump(delta):
	if Input.is_action_pressed("jump"):
		if is_on_floor():
			velocity.y = -jump_speed
		elif nadaras:
			velocity.y = -jump_speed 
	if nadaras and velocity.y > 80:
		velocity.y = 80
		
	if not is_on_floor():	
		velocity.y += gravity * delta 
	
func add_jump_boost(fuerza):
	velocity.y = -fuerza
	
func add_run_boost(valor):
	velocity.x = valor
	await get_tree().create_timer(0.5).timeout  # duración del impulso
	velocity.x = 0
		
func move_x():
		# Movimiento lateral
	var direccion = Input.get_axis("move_left", "move_right")
	velocity.x = direccion * move_speed
	
func flip():
	if (is_facing_right and velocity.x <0) or (not is_facing_right and velocity.x > 0):
		anim.flip_h = not anim.flip_h
		is_facing_right = not is_facing_right
 
func anima():
	if velocity.x:
		anim.play("caminar")
		
		if not Musica.efecto_caminar.playing:
			Musica.reproducir_caminar()
	else:
		anim.play("reposo")
		Musica.efecto_caminar.stop()

#Nadar
var nadaras = false
var salir_agua = false
func _nadar():
	if nadaras:
		gravity = 98
		move_speed = 70
		jump_speed = 30
	if salir_agua:
		gravity = 980
		move_speed = 150
		jump_speed = 300
		

func _pausa():
	puede_mover = false
	anim.play("reposo")
	velocity = Vector2.ZERO
	
func _anima_entrar():
	print("Juego Fin")
	puede_mover = false
	anim.play("entrar")
	velocity = Vector2.ZERO
	var puerta = get_tree().get_current_scene().get_node("World/puerta_ganar")
	if puerta:
		global_position = puerta.global_position

	
#destello
var invulnerable = false
@onready var sprite = $AnimatedSprite2D
func aparecer_con_destello():
	invulnerable = true
	var parpadeos = 6  # número de veces que parpadea
	var tiempo = 0.1   # velocidad del parpadeo
	
	for i in range(parpadeos):
		sprite.visible = not sprite.visible
		await get_tree().create_timer(tiempo).timeout
		
	sprite.visible = true
	invulnerable = false
	

	
	
	
	
