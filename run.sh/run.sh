#!/bin/bash
mkdir -p build/sg_top
verilator --binary -Wall -Wno-fatal --top-module sg_top_tb --Mdir build/sg_top rtl/pkg/state_pkg.sv rtl/*.sv tb/sg_top_tb.sv > build/verilator.log 2>&1 || { echo "BUILD FAILED, see build/verilator.log"; exit 1; }

fail=0
for src in sw/*.S; do
  t=$(basename "$src" .S)
  riscv-none-elf-gcc -march=rv32i -mabi=ilp32 -nostdlib -Ttext=0 -o sw/$t.elf sw/$t.S || { echo "$t: ASM FAILED"; fail=1; continue; }
  riscv-none-elf-objcopy -O binary sw/$t.elf sw/$t.bin
  od -An -tx4 -w4 -v sw/$t.bin > sw/$t.hex
  if ./build/sg_top/Vsg_top_tb +prog=sw/$t.hex +exp=sw/$t.exp > build/$t.log 2>&1; then
    echo "$t: PASS"
  else
    echo "$t: FAIL, see build/$t.log"
    fail=1
  fi
done
exit $fail