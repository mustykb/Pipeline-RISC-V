.globl _start
_start:
addi x1, x0, 0x40
addi x2, x0, 6
add  x3, x0, x2          // 6
beq  x1, x2, b1          // not taken
addi x4, x0, 1           // 1
b1: beq x3, x2, b2       // taken
add  x0, x0, x0
addi x5, x0, 1           // 0
b2: bne x4, x4, b3       // not taken
addi x6, x0, 1           // 1
b3: bne x4, x1, b4       // taken
add  x0, x0, x0
add  x0, x0, x0
addi x7, x0, 1           // 0
b4: add x8, x0, x0
loop1: blt x1, x2, b5    // not taken
addi x8, x8, 1
b5: blt x8, x3, loop1    // backward, loops until x8 = 6
bge  x3, x1, b6          // not taken
addi x9, x0, 1           // 1
b6: addi x10, x0, -256   // 0xFFFFFF00
bge  x1, x10, b7         // taken (signed: 64 >= -256)
addi x11, x0, 1          // 0
b7: bgeu x1, x10, b8     // not taken (unsigned: x10 is huge)
addi x12, x0, 1          // 1
b8: bgeu x10, x1, b9     // taken
addi x13, x0, 1          // 0
b9: bltu x1, x10, b10    // taken
addi x14, x0, 1          // 0
b10: bltu x10, x1, b11   // not taken
addi x15, x0, 1          // 1
b11: blt x10, x1, b12    // taken (signed: -256 < 64)
addi x16, x0, 1          // 0
b12: bge x3, x2, b13     // taken (equal)
addi x17, x0, 1          // 0
b13:addi x31, x0, 1      // 1
b14: j b14