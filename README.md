# RISC Processor RTL Design — Educational Project Kit

A modular SystemVerilog starter project covering a five-stage pipeline, hazard detection and
forwarding logic, a direct-mapped cache model, a small TLB/MMU model, and interrupt handling.

> **Scope:** This is an educational custom RISC-like prototype, not a production CPU and not
> binary-compatible with RISC-V or MIPS. The cache and TLB are simplified behavioral models.
> The standalone hazard unit is included for extension and block-level testing; it is not fully
> integrated into the core datapath. Read `docs/limitations.md` before describing the project.

## Included files
- `rtl/risc_pkg.sv` — custom opcode definitions
- `rtl/alu.sv` — arithmetic and logic unit
- `rtl/regfile.sv` — 32 × 32-bit register file, x0 hardwired to zero
- `rtl/hazard_unit.sv` — forwarding and load-use stall logic
- `rtl/direct_mapped_cache.sv` — behavioral word cache
- `rtl/mmu_tlb.sv` — small fully associative TLB
- `rtl/interrupt_controller.sv` — four-source priority interrupt controller
- `rtl/risc_core.sv` — five-stage pipeline demonstration core
- `tb/tb_risc_system.sv` — smoke testbench
- `docs/` — architecture, ISA, verification and limitations
- `sim/` — expected test markers and illustrative pipeline diagram
- `scripts/` — simulator helper scripts

## Tools
Icarus Verilog with SystemVerilog support, Questa/ModelSim, or Verilator. GTKWave is optional.

## Run with Icarus Verilog
```bash
iverilog -g2012 -o simv rtl/*.sv tb/tb_risc_system.sv
vvp simv
```

Generate a VCD waveform:
```bash
iverilog -g2012 -DWAVES -o simv rtl/*.sv tb/tb_risc_system.sv
vvp simv
gtkwave risc_system.vcd
```

Verilator lint:
```bash
verilator --lint-only --timing -Wall rtl/*.sv tb/tb_risc_system.sv
```

`sim/expected_results.txt` contains expected testbench message markers, not a fabricated
simulator transcript. Generate and save your own simulator log and VCD when validating.
