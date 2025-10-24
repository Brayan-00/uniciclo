# Este programa se va a encargar de cargar multiples datos
# en la memoria de datos con el objetivo de que pueda aprovecharse
# para el funcionamiento de otros programas

# Se desea que los datos esten desordenados para que otros programas se encarguen de ordenarlos


.text
.global main

main: 
	addi t0, zero, 2	# t0 va a almacenar numeros pares
	addi t2, zero, 40	# t2 va a representar la cantidad de bytes por usar, 4 bytes por palabra = 10 palabras
	addi sp, sp, -40	# se reserva espacio en el stack
	add t3, sp, zero	# t3 guarda la posicion actual en el stack
	
loop:
	sw t0, 0(t3)		# Se guarda el numero par en la posicion actual del stack
	addi t1, t0, 3		# Se genera un numero impar
	sw t1, 4(t3)
	slli t0, t0, 1		# Se genera el siguiente numero par utilizando shift
	
	addi t3, t3, 8		# Se mueve el puntero del stack (2 palabras = 8 bytes)
	addi t2, t2, -8		# Se reduce el contador para la condicion de finalizacion
	
	bne t2, zero, loop
	
