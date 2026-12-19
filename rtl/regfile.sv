module regfile(
  input logic clk, rst_n, we,
  input logic [4:0] waddr, raddr1, raddr2,
  input logic [31:0] wdata,
  output logic [31:0] rdata1, rdata2
);
  logic [31:0] regs [0:31];
  integer i;
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      for (i=0;i<32;i=i+1) regs[i] <= 32'b0;
    end else if (we && waddr != 0) regs[waddr] <= wdata;
  end
  always_comb begin
    rdata1 = (raddr1 == 0) ? 32'b0 : regs[raddr1];
    rdata2 = (raddr2 == 0) ? 32'b0 : regs[raddr2];
  end
endmodule
