#Ejercicio 9

.data
n:       .word 5         
res:     .word 0         

.text
.globl main
main:
    la x10, n
    lw x5, 0(x10)       # x5 = n
    addi x6, x0, 1      # x6 = acumulador total

    # --- Guardar n en la pila ---
    addi sp, sp, -4
    sw x5, 0(sp)

    addi x7, x0, 2      # x7 = multiplicador actual

bucle_factorial:
    lw x5, 0(sp)        # Recuperar n de la pila para comparar
    bgt x7, x5, guardar
    
    addi x8, x6, 0      # x8 = copia para sumar
    addi x9, x7, -1     # x9 = contador de sumas

sumas_sucesivas:
    beq x9, x0, proximo_numero
    add x6, x6, x8      
    addi x9, x9, -1     
    j sumas_sucesivas

proximo_numero:
    addi x7, x7, 1      
    j bucle_factorial

guardar:
    la x11, res
    sw x6, 0(x11)       
    addi sp, sp, 4      # Liberar espacio de la pila
    nop