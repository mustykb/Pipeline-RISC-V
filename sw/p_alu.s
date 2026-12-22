# R-type, lui, auipc
    addi x1, x0, -8
    addi x2, x0, 3
    nop
    nop
    nop
    sub  x3, x1, x2      # -11
    sra  x4, x1, x2      # -1
    srl  x5, x1, x2      # 0x1fffffff
    slt  x6, x1, x2      # 1 (signed)
    sltu x7, x1, x2      # 0 (unsigned)
    lui  x8, 0x12345     # 0x12345000
    auipc x9, 0x1        # 0x2c + 0x1000 = 0x102c
