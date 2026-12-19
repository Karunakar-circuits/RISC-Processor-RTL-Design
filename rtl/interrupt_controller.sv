module interrupt_controller(
  input logic [3:0] irq, mask,
  output logic irq_valid,
  output logic [1:0] irq_id
);
  logic [3:0] active;
  always_comb begin
    active = irq & mask;
    irq_valid = |active;
    if (active[3])      irq_id = 2'd3;
    else if (active[2]) irq_id = 2'd2;
    else if (active[1]) irq_id = 2'd1;
    else                irq_id = 2'd0;
  end
endmodule
