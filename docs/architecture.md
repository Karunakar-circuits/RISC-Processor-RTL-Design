# Architecture overview

## Pipeline
The core contains IF, ID, EX, MEM and WB pipeline registers/stages. IF fetches from the
instruction array; ID reads the register file; EX uses the ALU; MEM and WB carry results
through the remaining pipeline registers. The hazard unit is a separate reusable block.

## Cache
The direct-mapped cache has a valid bit, tag and one 32-bit word per line. It models
write-through behavior and a small backing array. It is not a burst-capable SoC cache.

## MMU / TLB
The TLB is an eight-entry fully associative VPN-to-PPN lookup. A miss installs an
identity mapping. A real MMU needs a page-table walker, access permissions and faults.

## Interrupts
Four interrupt inputs are masked and priority encoded; source 3 has the highest priority.
The demonstration core saves PC to `mepc` and redirects to address `0x100`.
