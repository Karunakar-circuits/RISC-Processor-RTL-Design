// Educational fully associative TLB. Misses install an identity mapping.
module mmu_tlb #(
  parameter integer ENTRIES = 8
)(
  input logic clk, rst_n, req,
  input logic [31:0] vaddr,
  output logic hit,
  output logic [31:0] paddr,
  output logic page_fault
);
  logic valid [0:ENTRIES-1];
  logic [19:0] vpn [0:ENTRIES-1], ppn [0:ENTRIES-1];
  integer i, match_index;
  logic found;
  always_comb begin
    found = 0;
    match_index = 0;
    for (integer j=0;j<ENTRIES;j=j+1) begin
      if (valid[j] && vpn[j] == vaddr[31:12]) begin
        found = 1;
        match_index = j;
      end
    end
    hit = req && found;
    paddr = found ? {ppn[match_index],vaddr[11:0]} : vaddr;
    page_fault = 0;
  end
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      for (i=0;i<ENTRIES;i=i+1) begin
        valid[i] <= 0; vpn[i] <= 0; ppn[i] <= 0;
      end
    end else if (req && !found) begin
      valid[0] <= 1;
      vpn[0] <= vaddr[31:12];
      ppn[0] <= vaddr[31:12];
    end
  end
endmodule
