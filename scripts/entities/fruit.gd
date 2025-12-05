
#este script define el comportamiento de un objeto del juego
#este scpt es el cerebro o manual de intstrucciones de una FRUTA 

#extends Area2D significa que=> este manual(scpt) es para un obj de tipo Area2Do
#GODOT sabe que ahora cotrolara obj de tip Area2D (como mi fruta)
extends  Area2D

# Señal que emitirá cuando sea cortada
signal fruit_cut(value: String, was_correct: bool)

#-- Seleccion: CONFIGURACION(propiedades @export)---
#las variables con @export aparecen en el inspector de godot
#esto nos permite crar variantes de frutas(rapidas, lentas,con difentes letras(uestrocasoo)
#SIN TOCAR EL CODIGO . es modularidad pura


# BUENA PRÁCTICA: Usar @export para datos que pueden variar, hace el código flexible.


# @export var launch_power: Vector2 = Vector2(0, -400)
# PROPÓSITOS: Define la fuerza inicial del lanzamiento (velocidad en X e Y).
# ANALOGÍA: Es como la potencia y ángulo con la que lanzas una pelota hacia arriba.
# Vector2(0, -400) significa: "0 en horizontal, -400 en vertical (hacia arriba)".
# POR QUÉ UN VECTOR2: Porque en 2D necesitamos dos valores (x, y) para la dirección.

# (Por ahora las comentamos. Las descomentare en el próximo paso).
# @export var fruit_value: String = "A"
@export var launch_power: Vector2 = Vector2(0, -950)

# --- SECCIÓN: ESTADO INTERNO (VARIABLES) ---
# Estas son variables PRIVADAS. Solo esta fruta las usa y modifica.

var velocity:Vector2 = Vector2.ZERO # #la velocidad actual de la fruta en cada momento
var graviity: float = 980.0 #la fuerza de la gravedad que jala hacia abajo
var is_cut:bool = false # el "interruptor" que recuerda si YA esta cortada
#es BUENA PRACTICA: is_cut => evita que la fruta se corte mas de 2  veces por un bug
 
# ============================================================
# FUNCIÓN: _ready()
# PROPÓSITO: Se ejecuta UNA SOLA VEZ, AUTOMÁTICAMENTE, cuando la fruta APARECE en el juego.
# FLUJO LÓGICO: "Al nacer, haz esto..."
# ============================================================

func _ready() -> void:
	# 1. Inicializamos la velocidad con la feuerza de lanzamiento.
	velocity = launch_power#Vector2(0,-400)#por ahora sera una velocidad fia, luego usare launch_power
	
	#2.(para depueracion) Usare un print
	print("DEBUG: Una fruta ha sido creada en la pantalla ")
	#cuando: solo durante el desarrolo luego quietare este print
	#porque: para saber que el codigo llego hasta aqui.
	
	# ============================================================
# FUNCIÓN: _physics_process(delta)
# PROPÓSITO: Godot la llama 60 veces por segundo (en el ciclo de FÍSICA).
#             Aquí actualizamos el MOVIMIENTO.
# PARÁMETRO: 'delta' -> Tiempo en segundos desde el último frame.
# CONCEPTO CLAVE: Usar 'delta' hace que el movimiento sea SMOOTH e independiente del framerate.
# ANALOGÍA: Es como el motor que actualiza la posición del dron cada milisegundo.
# ============================================================
func _physics_process(delta: float) -> void:
	#1. APLICAR GRAVEDAD : Aumentamos la velocidad hacia abajo
	# Formula de fisica : Velocidad Nueva = Velocidad actual +(aceleracion * tiempo)
	velocity.y += graviity * delta
	
	 # 2. APLICAR MOVIMIENTO: Cambiamos la posición basándonos en la velocidad.
	#    Fórmula de física: Posición Nueva = Posición Actual + (Velocidad * Tiempo)
	position += velocity * delta
	
	#3. nota hacer esto luego => aqui añadire: si se sale de la pantalla por abajo ,se pierde una vidaa
	
	# ============================================================
# FUNCIÓN: _on_input_event(viewport, event, shape_idx)
# PROPÓSITO: Godot la llama AUTOMÁTICAMENTE cuando el jugador interactúa (click/toque) con ESTE Area2D.
# FLUJO LÓGICO: "Si el jugador me toca, entonces...".
# CONEXIÓN: Esta función debe estar CONECTADA a la señal 'input_event' del nodo (lo haremos luego).
# ============================================================

func _on_input_event(viewport, event, shape_idx):
	#1. VERIFICAR EL TIPO DE EVENTO: ¿fue un click/tap?
	if event is InputEventMouseButton and event.pressed:
		#2. SI SÍ , procesar el corte
		_process_cut()
		#nota: es buena practica: Llamar a una fn separada (_process_cut) mantiene el codde ordeado

# ============================================================
# FUNCIÓN: _process_cut()
# PROPÓSITO: Contiene toda la lógica de lo que significa "cortar" una fruta.
# POR QUÉ UNA FUNCIÓN APARTE: Para mantener _on_input_event limpia y porque quizás
# la fruta se pueda cortar de otra forma (ej: con un power-up).
func _process_cut()-> void:
	#1. CHEQUE DE SEGURIDAD: ¿Ya estaba cortada ? si sí , salir
		if is_cut:
			return #solo nos salimos de esta condicional
		
		
		#2 CAMBIAR ESTADO: Activamos e "interruptor" para que no se corte otra vez
		is_cut = true #se cambio el estado del interrruptor
		
		#nuea modificacion 1.1 emitir señal
		#emit_signal("fruit_cut", fruit_value, is_correct)
		fruit_cut.emit(fruit_value, is_correct)
		#2.2 DEbug para ver en consola
		print("Cortada ", fruit_value,"| Correcta: ", is_correct)
		#3 ACCION PRINCIPAL: Hacer que la fruta desaparezca de juego.
		queue_free()#esto elimina el node
		#concepto : queue_free, o destruye al instante , sino que le dice a godot:
		#"En el proxim o ciclo seguro, elimina este nodo y todos sus hijos"
		# es mas "SEGURO" que free()
		
		#4.(NOTA de FEACTURE FUTURA)COMUNICACION: aqui diremos(la fruta): "oigan, me  cortaron" => usando una señal 
		#para e debug jaaaaja
		print("DEBUG: ¡UNA fruta fue cortada!") 

#Propiedades educativas 
#@export perite cambiar estos valores DESDE EL EDITOR
@export var fruit_value: String = "A" #la letra o numero que muestra esta fruta

@export var is_correct: bool = false #Es la respuesta correcta a que el jugador deber cortar
