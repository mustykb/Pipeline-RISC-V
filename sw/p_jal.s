# jump, link value, and no stuck jump afterwards
    jal  x9, target      # x9 = 4
    nop
    nop
    addi x10, x0, 99     # must be skipped
target:
    addi x11, x0, 5
    addi x12, x0, 6
