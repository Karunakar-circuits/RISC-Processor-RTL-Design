module hazard_unit(
  input logic [4:0] id_rs1, id_rs2, ex_rd, mem_rd,
  input logic ex_regwrite, mem_regwrite, ex_memread,
  input logic id_uses_rs1, id_uses_rs2,
  output logic stall,
  output logic forward_a_ex, forward_b_ex,
  output logic forward_a_mem, forward_b_mem
);
  always_comb begin
    stall = ex_memread && (ex_rd != 0) &&
      ((id_uses_rs1 && ex_rd == id_rs1) || (id_uses_rs2 && ex_rd == id_rs2));
    forward_a_ex = ex_regwrite && (ex_rd != 0) && (ex_rd == id_rs1);
    forward_b_ex = ex_regwrite && (ex_rd != 0) && (ex_rd == id_rs2);
    forward_a_mem = mem_regwrite && (mem_rd != 0) && (mem_rd == id_rs1) && !forward_a_ex;
    forward_b_mem = mem_regwrite && (mem_rd != 0) && (mem_rd == id_rs2) && !forward_b_ex;
  end
endmodule
