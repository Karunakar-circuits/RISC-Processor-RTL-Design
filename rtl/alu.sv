module alu(
  input logic [3:0] op,
  input logic [31:0] a, b,
  output logic [31:0] y,
  output logic zero
);
  always_comb begin
    case (op)
      4'h1,4'h5: y = a + b;
      4'h2:      y = a - b;
      4'h3:      y = a & b;
      4'h4:      y = a | b;
      default:   y = 32'b0;
    endcase
    zero = (y == 0);
  end
endmodule
