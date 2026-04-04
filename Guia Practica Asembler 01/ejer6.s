#Ejercicio 6
li t0, 8
li t1, 12
li t2, 0

bge t0, t1, t0_mayor
addi t2, t1, 0
j fin

t0_mayor:
    add t2, t0, x0
fin:
    nop     