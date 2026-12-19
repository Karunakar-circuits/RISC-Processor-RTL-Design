package risc_pkg;
  typedef enum logic [3:0] {
    OP_NOP=4'h0, OP_ADD=4'h1, OP_SUB=4'h2, OP_AND=4'h3,
    OP_OR=4'h4, OP_ADDI=4'h5, OP_LW=4'h6, OP_SW=4'h7,
    OP_BEQ=4'h8, OP_MRET=4'h9
  } opcode_t;
endpackage
