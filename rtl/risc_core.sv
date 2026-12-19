// Compact five-stage pipeline demonstration using a custom RISC-like encoding.
module risc_core(
  input logic clk, rst_n,
  input logic [3:0] irq,
  output logic [31:0] debug_pc, debug_wb_data,
  output logic debug_wb_valid,
  output logic [1:0] debug_irq_id
);
  import risc_pkg::*;
  logic [31:0] imem [0:255];
  logic [31:0] pc, if_id_instr, if_id_pc;
  logic [31:0] id_ex_instr, id_ex_pc, id_ex_a, id_ex_b, id_ex_imm;
  logic [31:0] ex_mem_instr, ex_mem_result, ex_mem_store;
  logic [31:0] mem_wb_instr, mem_wb_result;
  logic [31:0] rs1_data, rs2_data, alu_result, wb_data, alu_b;
  logic [4:0] rs1, rs2, rd;
  logic [3:0] opcode;
  logic [31:0] mepc;
  logic irq_valid;
  logic [1:0] irq_id;
  logic zero_unused;

  assign debug_pc = pc;
  assign debug_irq_id = irq_id;
  assign opcode = id_ex_instr[31:28];
  assign rs1 = if_id_instr[22:18];
  assign rs2 = if_id_instr[17:13];
  assign rd = mem_wb_instr[27:23];
  assign alu_b = (opcode == OP_ADDI || opcode == OP_LW || opcode == OP_SW)
               ? id_ex_imm : id_ex_b;

  interrupt_controller ic(.irq(irq),.mask(4'hf),
    .irq_valid(irq_valid),.irq_id(irq_id));
  regfile rf(.clk(clk),.rst_n(rst_n),.we(debug_wb_valid),
    .waddr(rd),.wdata(wb_data),.raddr1(rs1),.raddr2(rs2),
    .rdata1(rs1_data),.rdata2(rs2_data));
  alu alu0(.op(opcode),.a(id_ex_a),.b(alu_b),.y(alu_result),.zero(zero_unused));

  always_comb begin
    debug_wb_valid = (mem_wb_instr[31:28] == OP_ADD ||
                      mem_wb_instr[31:28] == OP_SUB ||
                      mem_wb_instr[31:28] == OP_AND ||
                      mem_wb_instr[31:28] == OP_OR  ||
                      mem_wb_instr[31:28] == OP_ADDI);
    wb_data = mem_wb_result;
    debug_wb_data = wb_data;
  end

  initial begin
    for (integer k=0;k<256;k=k+1) imem[k] = 32'b0;
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      pc <= 0; if_id_instr <= 0; if_id_pc <= 0;
      id_ex_instr <= 0; id_ex_pc <= 0; id_ex_a <= 0; id_ex_b <= 0; id_ex_imm <= 0;
      ex_mem_instr <= 0; ex_mem_result <= 0; ex_mem_store <= 0;
      mem_wb_instr <= 0; mem_wb_result <= 0; mepc <= 0;
    end else if (irq_valid) begin
      mepc <= pc;
      pc <= 32'h00000100;
      if_id_instr <= 0;
      id_ex_instr <= 0;
    end else begin
      if (id_ex_instr[31:28] == OP_MRET) pc <= mepc;
      else pc <= pc + 4;
      if_id_instr <= imem[pc[9:2]];
      if_id_pc <= pc;
      id_ex_instr <= if_id_instr;
      id_ex_pc <= if_id_pc;
      id_ex_a <= rs1_data;
      id_ex_b <= rs2_data;
      id_ex_imm <= {{19{if_id_instr[12]}},if_id_instr[12:0]};
      ex_mem_instr <= id_ex_instr;
      ex_mem_result <= alu_result;
      ex_mem_store <= id_ex_b;
      mem_wb_instr <= ex_mem_instr;
      mem_wb_result <= ex_mem_result;
    end
  end
endmodule
