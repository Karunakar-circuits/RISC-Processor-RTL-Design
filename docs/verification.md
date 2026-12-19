# Verification

## Included smoke test
The testbench loads three arithmetic instructions, releases reset, clocks the core, and
presents an interrupt request. It prints completion markers and can optionally dump VCD.

## Suggested additional tests
- Register file: reset, x0 write suppression, read-after-write.
- ALU: ADD, SUB, AND, OR and zero flag.
- Hazard unit: EX/MEM forwarding and load-use stall.
- Cache: cold miss, repeated hit, conflict replacement and write-through.
- TLB: miss/refill, subsequent hit and reset invalidation.
- Interrupt controller: individual requests, priority and masking.
- Core: instruction progression and interrupt redirect.

Run the testbench locally and save the actual simulator output and VCD for submission.
