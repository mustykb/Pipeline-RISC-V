# RV32I RISC-V Core (SystemVerilog)

A single-cycle RV32I core tested with a self-checking regression suite, now being extended into a 5-stage pipeline.

## Status

- **`main`**: single-cycle core. All directed tests pass.
- **`pipeline` branch**: 5-stage pipeline (IF / ID / EX / MEM / WB), in progress. It runs programs with NOP padding between dependent instructions. Hazard handling is next.

## Verification

The core testbench (`tb/sg_top_tb.sv`, Verilator) loads a program, runs it, compares all 32 registers against expected values, and exits with an error on any mismatch. `scripts/run.sh` assembles every test in `sw/` and runs the whole suite.

Directed tests:

- `prog`: smoke test
- `alu`: R/I-type arithmetic and logic, shifts, signed and unsigned compares, LUI, AUIPC
- `mem`: byte, half and word loads and stores, sign extension, byte offsets
- `branch`: all six branch types, taken and not taken, forward and backward
- `jals`: jal/jalr link value, odd jalr target, rd = rs1, rd = x0, backward jump

Bugs these tests catch, now fixed:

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