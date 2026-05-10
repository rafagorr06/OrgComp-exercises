#Ejercicio 5

.data
v1: .word 15
v2: .word 27
mayor: .word 0

.text
.globl main
main:
    la x10, v1
    lw x5, 0(x10)
    
    la x10, v2
    lw x6, 0(x10)

if:
    bge x5, x6, es_v1
    addi x7, x6, 0
    j guardar

es_v1:
    addi x7, x5, 0

guardar:
    la x10, mayor
    sw x7, 0(x10)
    nop