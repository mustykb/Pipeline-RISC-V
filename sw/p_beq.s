# taken branch
    addi x1, x0, 1
    nop
    nop
    nop
    beq  x1, x1, target
    nop
    nop
    addi x7, x0, 99      # must be skipped
target:
    addi x8, x0, 3
