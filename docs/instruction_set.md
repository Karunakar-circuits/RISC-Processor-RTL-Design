# Custom instruction encoding

This teaching ISA is not binary-compatible with RISC-V or MIPS.

| Bits | Field |
|---|---|
| 31:28 | opcode |
| 27:23 | destination register |
| 22:18 | source register 1 |
| 17:13 | source register 2 |
| 12:0 | signed immediate |

| Opcode | Instruction | Meaning |
|---|---|---|
| 0 | NOP | no operation |
| 1 | ADD | rd = rs1 + rs2 |
| 2 | SUB | rd = rs1 - rs2 |
| 3 | AND | rd = rs1 & rs2 |
| 4 | OR | rd = rs1 OR rs2 |
| 5 | ADDI | rd = rs1 + sign-extended immediate |
| 6 | LW | load-word extension point |
| 7 | SW | store-word extension point |
| 8 | BEQ | branch-equal extension point |
| 9 | MRET | interrupt-return extension point |
