.text
.globl main
main:
    addi x11, x0, 10   # Límite de elementos
    
    addi x5, x0, 0     # F(0)
    addi x6, x0, 1     # F(1)
    
    # --- PUSH de los dos primeros valores ---
    addi sp, sp, -8
    sw x5, 4(sp)       # sp+4 tiene el 0
    sw x6, 0(sp)       # sp+0 tiene el 1
    
    addi x7, x0, 2     # Contador i = 2

bucle_fibo_pila:
    bge x7, x11, fin
    
    add x8, x5, x6     # F(i) = F(i-1) + F(i-2)
    
    # --- PUSH de cada nuevo valor calculado ---
    addi sp, sp, -4    # Hacemos espacio para un nuevo word
    sw x8, 0(sp)       # Guardamos el nuevo número en el tope de la pila
    
    # Actualizar para la siguiente vuelta
    addi x5, x6, 0     
    addi x6, x8, 0
    
    addi x7, x7, 1
    j bucle_fibo_pila

fin:
    nop                # Al final, la pila contiene los 10 números