#Ejercicio 4

.data
numero: .word 10

.text
.globl main
main:
    la x10, numero
    lw x5, 0(x10)

while:
    beq x5, x0, fin
    addi x5, x5, -1
    j while

fin:
    nop