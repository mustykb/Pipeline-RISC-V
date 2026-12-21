.globl _start
_start:
lui  x2, 0xCF00F
addi x2, x2, 0x7FF
addi x2, x2, 0x701      // x2 = 0xCF00FF00
addi x3, x0, 0x200

sw   x2, 0(x0)          // word at 0x000
lw   x8, 0(x0)          // 0xCF00FF00
sw   x2, 4(x3)          // word at 0x204
lw   x9, 4(x3)          // 0xCF00FF00
addi x3, x3, 4          // x3 = 0x204

lb   x4, 1(x3)          // 0xFFFFFFFF
lh   x5, 2(x3)          // 0xFFFFCF00
lhu  x7, 2(x3)          // 0x0000CF00

addi x11, x0, 0x7FF     // x11 = 0x000007FF
sb   x11, 12(x3)        // byte at 0x210
lw   x12, 12(x3)        // 0x000000FF
sh   x2, 16(x3)         // half at 0x214
lw   x13, 16(x3)        // 0x0000FF00

sb   x11, 0(x3)         // byte 0 of word at 0x204
lw   x21, 0(x3)         // 0xCF00FFFF

sw   x2, 28(x3)         // word at 0x220
sb   x11, 31(x3)        // byte 3 -> 0x223
lw   x22, 28(x3)        // 0xFF00FF00

sw   x2, 32(x3)         // word at 0x224
sh   x11, 34(x3)        // upper half -> 0x226
lw   x23, 32(x3)        // 0x07FFFF00

lh   x24, 0(x3)         // 0xFFFFFFFF  lower half, offset 0
lh   x25, 34(x3)        // 0x000007FF  upper half 0x07FF, byte below is 0xFF
lb   x26, 0(x3)         // 0xFFFFFFFF  byte at offset 0

loop: j loop