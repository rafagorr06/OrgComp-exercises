# Ejercicio 8

.data
num1: .word 5
num2: .word 10
mayor: .word 0

.text
.globl main
main:
    la x5, num1
    lw x5, 0(x5)
    
    la x6, num2
    lw x6, 0(x6)
    
    jal ra, subrut
    
    la x10, mayor
    sw x7, 0(x10)
    jal fin
    
subrut:
    bge x5, x6, es_mayor
    add x7, zero, x6
    ret
    
es_mayor:
    add x7, zero, x5
    ret

fin:
    nop