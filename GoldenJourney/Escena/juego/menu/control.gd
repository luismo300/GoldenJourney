extends CanvasLayer

var contador = 0
var contadorTotal = 0
var total_monedas = 10  # número de monedas necesarias para ganar

@onready var label2 := $Control/Panel/Label2
@onready var total := $Control/Panel3/Label2

func set_label_contador(valor):
	if label2:
		label2.text = str(valor)
		
func set_label_contadorTotal(valor):
	if total:
		total.text = str(valor)

func reset_label_contadorTotal():
	total.text = str(GlobalControl.contadorTotal)
	print("Monedas Total restadas:", GlobalControl.contadorTotal)


		
var vida1 : Node = null
var vida2 : Node = null
var vida3 : Node = null
var vidas_restantes = 3

func _on_ready() -> void:
	add_to_group("Control")
	for moneda in get_tree().get_nodes_in_group("Monedas"):
		moneda.connect("moneditas", Callable(self, "handlemoneditas"))
	GlobalControl.contador= 0
	set_label_contador(GlobalControl.contador)
	set_label_contadorTotal(GlobalControl.contadorTotal)
	
	GlobalControl.vida3 = $Control/Panel2/Vida3
	GlobalControl.vida2 = $Control/Panel2/Vida2
	GlobalControl.vida1 = $Control/Panel2/Vida1

	_actualizar_vidas()
	reset_label_contadorTotal()
	
	#Translate
	TranslationServer.set_locale(Translate.current_language)
	# Actualizar todos los textos traducibles
	Translate._apply_translation()

	
	
	

	

signal victoria	
@onready  var puerta = $"../StaticBody2D/capa1/puerta"

func handlemoneditas():
	GlobalControl.contador += 1
	GlobalControl.contadorTotal +=1
	set_label_contador(GlobalControl.contador)
	set_label_contadorTotal(GlobalControl.contadorTotal)
	print("Monedas recogidas:", GlobalControl.contador)

	# Verifica si el jugador ya ganó
	if GlobalControl.contador >= total_monedas:
		emit_signal("victoria")
		if get_tree().current_scene.name == "Nivel3":
			$"../World/World/puerta".visible = false
			$"../World/World/puerta".collision_enabled = false
			
			

		
		
		



signal lose		
var inmortal = false
func morir():
	if inmortal:
		return
	if GlobalControl.vidas_restantes >= 1:
		GlobalControl.vidas_restantes -= 1
		GlobalControl.contadorTotal = GlobalControl.contadorTotal -GlobalControl.contador #Borra este codigo si no necesita rectablecer cada muerte
		_actualizar_vidas()
		
		Musica.reproducir_lose()
		if GlobalControl.vidas_restantes <= 0:
			GlobalControl.vidas_restantes = 3
			GlobalControl.contadorTotal = 0
			emit_signal("lose") 
			get_tree().paused = true
		else:
			get_tree().reload_current_scene()
		




func _actualizar_vidas():
	match GlobalControl.vidas_restantes:
		3:
			GlobalControl.vida1.visible = true
			GlobalControl.vida2.visible = true
			GlobalControl.vida3.visible = true
		2:
			GlobalControl.vida1.visible = true
			GlobalControl.vida2.visible = true
			GlobalControl.vida3.visible = false
		1:
			GlobalControl.vida1.visible = true
			GlobalControl.vida2.visible = false
			GlobalControl.vida3.visible = false
		0:
			GlobalControl.vida1.visible = false
			GlobalControl.vida2.visible = false
			GlobalControl.vida3.visible = false
		
	
	
	


func _on_exit_pressed() -> void:
	GlobalControl.vidas_restantes = 3
	GlobalControl.contadorTotal = 0
	Musica.cambiar_bgm(load("res://music/Música De Fondo Emotiva y Dramática  Música Instrumental - copia.mp3"))
	get_tree().change_scene_to_file("res://Escena/Menu/menu_principal/menu_del_juego.tscn")
