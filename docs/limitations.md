# Project limitations — read before submission

This is a modular educational starter project, not a fully verified production CPU.

1. The instruction set is a custom RISC-like subset, not RISC-V/MIPS compatible.
2. The core is a pipeline demonstration. The standalone hazard unit is not integrated
   into the core datapath.
3. Cache and TLB are independent simplified behavioral blocks, not a fully connected
   cache/MMU subsystem inside the core.
4. The TLB uses identity mapping on a miss; there is no page-table walker or permission logic.
5. There is no complete bus protocol, cache coherence, branch predictor, privilege framework,
   nested interrupt controller or exhaustive verification suite.
6. The supplied SVG is an illustrative pipeline schedule, not captured waveform data.
