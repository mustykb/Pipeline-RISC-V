.globl _start
_start:
addi  x0,  x0, 4        // x0 must stay 0
addi  x1,  x0, -1       // 0xFFFFFFFF
addi  x2,  x0, 3        // 0x00000003
add   x3,  x2, x1       // 0x00000002
add   x4,  x3, x3       // 0x00000004
lui   x5,  0x80000      // 0x80000000
addi  x6,  x0, 1        // 0x00000001
slt   x7,  x1, x6       // 0x00000001  -1 < 1 signed
sltu  x8,  x1, x6       // 0x00000000  0xFFFFFFFF < 1 unsigned? no
sll   x9,  x1, x6       // 0xFFFFFFFE
srl   x10, x1, x6       // 0x7FFFFFFF  zero comes in
sra   x11, x1, x6       // 0xFFFFFFFF  sign bit comes in
xor   x12, x5, x1       // 0x7FFFFFFF
and   x13, x12, x5      // 0x00000000
or    x14, x12, x5      // 0xFFFFFFFF
addi  x15, x5, 0x0AA    // 0x800000AA
slti  x16, x15, -1536   // 0x00000001  imm = 0xFFFFFA00, signed compare
sltiu x17, x15, -1536   // 0x00000001  imm = 0xFFFFFA00, unsigned compare
xori  x18, x2, 0x00D    // 0x0000000E
ori   x19, x2, 1        // 0x00000003
andi  x20, x6, -1373    // 0x00000001  imm = 0xFFFFFAA3
slli  x21, x2, 3        // 0x00000018
slli  x22, x2, 31       // 0x80000000
srli  x23, x1, 2        // 0x3FFFFFFF
srai  x24, x1, 3        // 0xFFFFFFFF
srai  x25, x4, 2        // 0x00000001
sub   x26, x6, x2       // 0xFFFFFFFE  1 - 3 = -2
srli  x27, x5, 31       // 0x00000001
srai  x28, x5, 31       // 0xFFFFFFFF
sltiu x29, x2, -1       // 0x00000001  imm = 0xFFFFFFFF, 3 < that unsigned
sub   x30, x5, x6       // 0x7FFFFFFF  wraps around
 // srl   x31, x5, x26      // 0x00000002  only low 5 bits of x26 (=30) are used
auipc x31, 0x6;         // 0x00006080
loop: j loop