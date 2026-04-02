#Ejercicio 5
li t0, -42
bge t0, x0, positivo
sub t1, x0, t0
j fin
positivo:
    addi t1, t0, 0
fin:
    nop