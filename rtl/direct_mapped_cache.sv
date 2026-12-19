// Behavioral teaching cache: one 32-bit word per line, write-through.
module direct_mapped_cache #(
  parameter integer LINES = 16,
  parameter integer INDEX_BITS = 4
)(
  input logic clk, rst_n, req, we,
  input logic [31:0] addr, wdata,
  output logic ready, hit,
  output logic [31:0] rdata
);
  logic valid [0:LINES-1];
  logic [31:INDEX_BITS+2] tag [0:LINES-1];
  logic [31:0] line_data [0:LINES-1];
  logic [31:0] backing [0:255];
  logic [INDEX_BITS-1:0] index;
  logic [31:INDEX_BITS+2] addr_tag;
  integer i;
  assign index = addr[INDEX_BITS+1:2];
  assign addr_tag = addr[31:INDEX_BITS+2];

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      ready <= 0; hit <= 0; rdata <= 0;
      for (i=0;i<LINES;i=i+1) begin
        valid[i] <= 0; tag[i] <= 0; line_data[i] <= 0;
      end
      for (i=0;i<256;i=i+1) backing[i] <= 0;
    end else begin
      ready <= 0; hit <= 0;
      if (req) begin
        ready <= 1;
        if (valid[index] && tag[index] == addr_tag) begin
          hit <= 1;
          if (we) begin
            line_data[index] <= wdata;
            backing[addr[9:2]] <= wdata;
          end else rdata <= line_data[index];
        end else begin
          if (we) begin
            backing[addr[9:2]] <= wdata;
            line_data[index] <= wdata;
          end else begin
            line_data[index] <= backing[addr[9:2]];
            rdata <= backing[addr[9:2]];
          end
          tag[index] <= addr_tag;
          valid[index] <= 1;
        end
      end
    end
  end
endmodule
