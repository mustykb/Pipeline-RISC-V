# branch not taken
    addi x1, x0, 1
    nop
    nop
    nop
    bne  x1, x1, target
    nop
    nop
    addi x7, x0, 5       # must run
target:
    addi x8, x0, 3
