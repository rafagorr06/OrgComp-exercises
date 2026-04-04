#Ejercicio 7
li t0, 21
li t1, 0

bucle_bits:
    beq t0, x0, fin_bits
    andi t2, t0, 1
    add t1, t1, t2
    srli t0, t0, 1
    j bucle_bits

fin_bits:
    nop