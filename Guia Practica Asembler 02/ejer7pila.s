# Ejercicio 7
.data
numero:    .word -5
resultado: .word 0

.text
.globl main
main:
    la x10, numero
    lw x5, 0(x10)

    addi sp, sp, -4 #con pila
    sw x5, 0(sp)

    lw x6, 0(sp)
    addi sp, sp, 4

    beq x6, x0, es_cero
    blt x6, x0, es_negativo

es_positivo:
    addi x7, x0, 1
    j guardar
es_negativo:
    addi x7, x0, 2
    j guardar
es_cero:
    addi x7, x0, 0
guardar:
    la x10, resultado
    sw x7, 0(x10)
    nop