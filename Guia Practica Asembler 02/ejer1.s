.data
v1: .word 10
v2: .word 2
s:  .word 0
r:  .word 0
m:  .word 0
d:  .word 0

.text
.globl main
main:
    addi sp, sp, -8
    addi x5, zero, 10
    sw x5, 4(sp)
    addi x6, zero, 2
    sw x6, 0(sp)

    lw x5, 4(sp)
    lw x6, 0(sp)

    add x7, x5, x6
    sub x8, x5, x6

    addi x9, x0, 0
    addi x10, x6, 0
mult:
    beq x10, x0, fin_m
    add x9, x9, x5
    addi x10, x10, -1
    j mult
fin_m:

    addi x11, x0, 0
    addi x12, x5, 0
div:
    blt x12, x6, fin_d
    sub x12, x12, x6
    addi x11, x11, 1
    j div
fin_d:

    la x13, s
    sw x7, 0(x13)
    la x13, r
    sw x8, 0(x13)
    la x13, m
    sw x9, 0(x13)
    la x13, d
    sw x11, 0(x13)

    addi sp, sp, 8