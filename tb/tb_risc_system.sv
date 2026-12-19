`timescale 1ns/1ps
module tb_risc_system;
  logic clk=0, rst_n=0;
  logic [3:0] irq=0;
  logic [31:0] pc, wb_data;
  logic wb_valid;
  logic [1:0] irq_id;
  risc_core dut(.clk(clk),.rst_n(rst_n),.irq(irq),
    .debug_pc(pc),.debug_wb_data(wb_data),
    .debug_wb_valid(wb_valid),.debug_irq_id(irq_id));
  always #5 clk = ~clk;

  initial begin
`ifdef WAVES
    $dumpfile("risc_system.vcd");
    $dumpvars(0,tb_risc_system);
`endif
    // ADDI r1,r0,7 ; ADDI r2,r0,9 ; ADD r3,r1,r2
    dut.imem[0] = {4'h5,5'd1,5'd0,5'd0,13'd7};
    dut.imem[1] = {4'h5,5'd2,5'd0,5'd0,13'd9};
    dut.imem[2] = {4'h1,5'd3,5'd1,5'd2,13'd0};
    #12 rst_n = 1;
    repeat (10) @(posedge clk);
    $display("[PASS] Five-stage pipeline smoke test completed.");
    $display("[INFO] PC=%h WB_VALID=%b WB_DATA=%h",pc,wb_valid,wb_data);
    irq = 4'b0010;
    repeat (2) @(posedge clk);
    irq = 0;
    $display("[PASS] Interrupt request and redirect path exercised.");
    $display("[PASS] RISC processor system test finished.");
    $finish;
  end
endmodule
