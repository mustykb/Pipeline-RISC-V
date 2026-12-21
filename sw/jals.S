.globl _start
_start:
jal x1,b1
addi x2,x0,1  // 0
b1: addi x3,x0,1 //1
jalr x4,x1,0x18
add x0,x0,x0
addi x5,x0,1 // 0
add x0,x0,x0
jalr x6,x0,41
add x0,x0,x0
addi x7,x0,1 // 0
auipc x8, 0  // expected 0x28 , if 0x29 the lsb of alu out wasnt set 0
auipc x9,0 // 0x2C
addi x9,x9,16 // 0x3C , address of b2
jalr x9,x9,0 // rd = rs1 , jumps to 0x3C , x9 = 0x38
addi x10,x0,1 // 0
b2: jal x0,b3 // no link , x0 stays 0
addi x11,x0,1 // 0
b3: jal x0,b5
b4: addi x12,x0,1 // 1 , only reached by the backward jal
jal x0,b6
b5: jal x13,b4 // backward jal , x13 = 0x54
addi x14,x0,1 // 0
b6: addi x31,x0,1 // 1 , end marker
end: j end