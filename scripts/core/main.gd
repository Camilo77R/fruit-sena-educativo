# ============================================================
# ARCHIVO: scripts/core/main.gd
# OBJETIVO: Ser el "director de orquesta" del juego. Gestiona la lógica de alto nivel.
# CONCEPTO: Esta es la escena raíz (nivel) donde todo ocurre.
# ============================================================

extends  Node2D

# --- SECCIÓN: CARGAR RECURSOS (preload) ---
# 'preload' carga la escena fruit.tscn en memoria AL INICIAR el juego.
# POR QUÉ: Para poder crear (instanciar) copias de ella rápidamente después.
# ANALOGÍA: Es como tener el plano de la fruta (fruit.tscn) a mano en tu mesa de trabajo.
var fruit_scene = preload("res://scenes/entities/Fruit.tscn")

#palabra objetivo para el jugador(por ahora la hare fija)
var target_word: String = 'GATO'
var current_letter_index: int = 0 #para saber que letra toca cortar


# ============================================================
# FUNCIÓN: _ready()
# PROPÓSITO: Se ejecuta al cargar esta escena (Main). Inicializa cosas.
# ============================================================
func _ready() -> void:
	#unn simple mensaje para saber que el juego inicio
	print("=== JUEGO EDUCATIVO INICIADO ===")
	print("=== objetivo: Cortar la palabra === GATO")
	
	#niciar el temporizador para generar frutas 
	$Timer.start(1.5)# genera cada 1.5 segundos
		
	#nota => aqui iniciare la musica, cargare la UI...etc...
	
func _on_timer_timeout() -> void:
	#simplemento llamamos a spawn_fruit
	spawn_fruit()


# ============================================================
# FUNCIÓN: spawn_fruit()
# PROPÓSITO: Contiene los pasos para crear UNA fruta y ponerla en el mundo.
# BUENA PRÁCTICA: Una función debe hacer una cosa claramente definida.
# POR QUÉ SEPARADA: Para poder generar frutas desde otros lugares (ej: un power-up).
# ============================================================
func spawn_fruit()-> void:
	#paso 1 : INSTANCIAR. Crear una copia(instancia) de la escena
	var new_fruit = fruit_scene.instantiate()
	#CONCEPTO: 'instantiate()' es como fotocopiar el plan. 'new_fruit' es la copia fisicaa
	
	#decidir que letra ponerle 
	var fruit_value: String
	var is_correct: bool =false
	
	#Logica simple sera que el 70% percent de la letra correcta , 30% percent de la letra incorrecta
	if current_letter_index < target_word.length() and randf() < 0.7:
		#letra correcta(la que encesita el jugador ahora)
		fruit_value = target_word[current_letter_index]
		is_correct = true
	else:
		#letra incorrecta (distractor)
		fruit_value = get_random_letter()
		is_correct = false
	
	# Asignar valores a la fruta (necesitamos funciones setter, las haremos después)
	# new_fruit.set_value(fruit_value, is_correct)
	
	# Por ahora, asignar directamente (solo para prueba)
	new_fruit.fruit_value = fruit_value
	new_fruit.is_correct = is_correct
	
	
	
	#paso 2: POSCICIONAR. le damos la posicion inicial en la pantalla
	#quiero en este caso aparezca abajo(fuera de la pantalla) y en un lugar aleatrorio X
	var viewport_size = get_viewport().get_visible_rect().size
	new_fruit.position = Vector2( 
			randf_range(50, viewport_size.x - 50),#poscion aleatoria en x , alejada de bordess
			viewport_size.y + 20 #posicion Y: justo debao del borde inferior
		)
	# ANÁLISIS DE randf_range(50, viewport_size.x - 50):
	# - Evita que la fruta aparezca demasiado cerca del borde izquierdo (<50) o derecho.
	# - Esto es un detalle de USABILIDAD/EXPERIENCIA. Las frutas en el borde son difíciles de cortar.
	
	# PASO 3: (FUTURO) CONFIGURAR. Aquí asignaremos el fruit_value ("A", "7") y launch_power.
	# new_fruit.fruit_value = "A" # (Por ahora no, porque la variable está comentada).
	
	# PASO 4: AGREGAR AL MUNDO. Hacer que la fruta sea parte de esta escena (Main).
	add_child(new_fruit)
	#CONCEPTO: 'add_child()' le dice a Godot: Este es un nuevo node(new_fruit) ahora es tuyo(main)
	#encargate de procesarlo, dibujarlo y llamas a sus funciones 
	
	#Paso 5:(DEBUG) para evr si se creo la nueva fruta
	print("Fruta generada en: ", new_fruit.position)
	


func get_random_letter()-> String:
	var alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	return alphabet[randi() % alphabet.length()]


#nueva FUNCION: se ejecuta cuando cualquier fruta es cortada
func _on_fruit_cut(value: String, was_correct: bool) -> void:
	print("=== EVENTO: Fruta cortada ===")
	print("Valor: ", value)
	print("Era correcta: ", was_correct)
	
	if was_correct and value == target_word[current_letter_index]:
		print("✅ ¡BIEN! Cortaste la letra correcta en orden.")
		current_letter_index += 1
		
		if current_letter_index >= target_word.length():
			print("🎉 ¡FELICIDADES! COMPLETASTE LA PALABRA: ", target_word)
			# Aquí luego daremos puntos y pasaremos a nueva palabra
	else:
		print("❌ ¡UPS! Esa no era la letra correcta.")
		# Aquí luego quitare una vida
