# Ejercicio 6
.data
    tope: .word 5
    
.text
.globl main
main:
    la x10, tope
    lw x5, 0(x10)
    
    addi x6, zero, 0

for:
    bge x6, x5, fin
    addi x6, x6, 1
    jal for

fin:
    nop