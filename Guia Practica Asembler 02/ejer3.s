#Ejercicio 3

.text
.globl main
main:
    addi x5, x0, 1   
    addi x6, x0, 1  
    addi x7, x0, 4   

for_mult:
    bgt x6, x7, fin     
    mul x5, x5, x6 
    addi x6, x6, 1  
    j for_mult          

fin:
    nop