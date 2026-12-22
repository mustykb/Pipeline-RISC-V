# store, load back, use the loaded value
    addi x1, x0, 42
    nop
    nop
    nop
    sw   x1, 0(x0)
    nop
    nop
    nop
    lw   x5, 0(x0)
    nop
    nop
    nop
    add  x6, x5, x5      # x6 = 84
