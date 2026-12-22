# RV32I RISC-V Core (SystemVerilog)

Two RV32I cores: a single-cycle core with a self-checking regression suite, and a 5-stage pipeline built from it.

## Status

- **Single-cycle** (`rtl/sg_top.sv`): all directed tests pass.
- **5-stage pipeline** (`rtl/pipeline_top.sv`, IF / ID / EX / MEM / WB): passes 7 directed tests with NOPs between dependent instructions and after branches and jumps. Branches resolve in EX. Hazard handling in hardware is next.

## Verification

The core testbench (`tb/sg_top_tb.sv`, Verilator) loads a program, runs it, compares all 32 registers against expected values, and exits with an error on any mismatch. `scripts/run.sh` assembles every test in `sw/` and runs the whole suite.

Directed tests:

- `prog`: smoke test
- `alu`: R/I-type arithmetic and logic, shifts, signed and unsigned compares, LUI, AUIPC
- `mem`: byte, half and word loads and stores, sign extension, byte offsets
- `branch`: all six branch types, taken and not taken, forward and backward
- `jals`: jal/jalr link value, odd jalr target, rd = rs1, rd = x0, backward jump

Pipeline tests (`sw/p_*.s`, run with `tb/pipe_top_tb.sv`): independent writes, ALU operations, store/load, taken and not-taken branch, jal, and jalr to an odd address.

Bugs the single-cycle tests caught, now fixed:

- LUI produced `0xfff80000` instead of `0x80000000` (U-type immediate)
- `lb` and `lh` sign-extended from the wrong bit
- branch target was computed from rs1 instead of PC

## Running

```
./scripts/run.sh
```

Needs Verilator and a RISC-V GCC toolchain (`riscv-none-elf-gcc`).

## Next

1. Forwarding (EX/MEM and MEM/WB into EX)
2. Load-use stall and branch/jump flush
3. `lbu` test, then random instruction testing against a reference model (Spike)
4. Synthesis and place-and-route with OpenLane on Sky130