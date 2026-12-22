# jump to an odd address: bit 0 must be cleared
    addi x1, x0, 33
    nop
    nop
    nop
    jalr x10, 0(x1)      # goes to 32, x10 = 20
    nop
    nop
    addi x11, x0, 99     # must be skipped
    addi x12, x0, 7      # address 32
    auipc x13, 0         # x13 = 36
