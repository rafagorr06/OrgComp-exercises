#Ejercicio 4
li t0, 4
li t1, 3
li t2, 0
loop:
    beq t1, x0, fin   
    add t2, t2, t0    
    addi t1, t1, -1   
    j loop            
fin:
    nop

