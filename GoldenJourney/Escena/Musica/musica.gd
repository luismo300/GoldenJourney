extends AudioStreamPlayer2D


@onready var bgm = $bgm
@onready var efecto_boton = $efectos
@onready var efecto_lose = $lose
@onready var efecto_moneda = $moneda
@onready var efecto_caminar = $caminar
@onready var efecto_saltar = $saltar

@export var sonido_bgm: AudioStream
@export var sonido_click: AudioStream
@export var sonido_hover: AudioStream
@export var sonido_lose: AudioStream
@export var sonido_moneda: AudioStream
@export var sonido_caminar: AudioStream
@export var sonido_saltar: AudioStream

func _on_ready() -> void:
	var config = ConfigFile.new()
	var volumen = 1.0  # valor inicial siempre
	# Sobrescribimos el archivo de configuración al iniciar
	config.set_value("audio", "slider_value", volumen)
	config.save("user://config.cfg")
	
	# Cargar sonidos
	sonido_bgm = load("res://music/Música De Fondo Emotiva y Dramática  Música Instrumental - copia.mp3")
	sonido_click = load("res://music/mouse_clic.mp3")
	sonido_lose = load("res://music/efecto_lose.mp3")
	sonido_moneda = load("res://music/efecto_moneda.mp3")
	sonido_caminar = load("res://music/leather-movement-38737.mp3")
	sonido_saltar = load("res://music/efecto_saltar.mp3")
	
	# Aplicar volumen inicial
	bgm.volume_db = linear_to_db(volumen)
	reproducir_bgm()

	

func reproducir_bgm() -> void:
	if sonido_bgm:
		bgm.stream = sonido_bgm
		bgm.stream.set_loop(true)
		bgm.play()

		
func _exit_tree() -> void:
	if bgm.playing:
		bgm.stop()
				
func reproducir_click() -> void:
	if sonido_click:
		efecto_boton.stream = sonido_click
		efecto_boton.play()
		
func reproducir_hover() -> void:
	if sonido_hover:
		efecto_boton.stream = sonido_hover
		efecto_boton.play()
		
func reproducir_lose() -> void:
	if sonido_lose:
		efecto_lose.stream = sonido_lose
		efecto_lose.play()

func reproducir_moneda() -> void:
	if sonido_moneda:
		efecto_moneda.stream = sonido_moneda
		efecto_moneda.play()

func reproducir_caminar() -> void:
	if sonido_caminar:
		efecto_caminar.stream = sonido_caminar
		efecto_caminar.play()
		
func reproducir_saltar() -> void:
	if sonido_saltar:
		efecto_saltar.stream = sonido_saltar
		efecto_saltar.play()
		
		
func cambiar_bgm(nueva_musica: AudioStream):
	bgm.stop()
	bgm.stream = nueva_musica
	bgm.stream.set_loop(true)
	bgm.play()
		
