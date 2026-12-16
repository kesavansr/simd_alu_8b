module alu(
    input clk,
    input rst,
    input [1:0] load_sel,
    input [7:0] input_data,
    output reg [7:0] out_data
  );

  reg [7:0] input_a;
  reg [7:0] input_b;
  reg [2:0] opcode;
  reg [1:0] bit_sel;

  wire D = (bit_sel == 2'b01);
  wire H = (bit_sel == 2'b10);
  wire O = (bit_sel == 2'b11);
  wire sub = (opcode == 3'b010);

  wire [7:0] addr;
  reg [7:0] result;

  // Latch the operands and instruction only in the corresponding load cycle.
  always @(posedge clk) begin
    if (rst) begin
      input_a <= 8'b0;
      input_b <= 8'b0;
      opcode <= 3'b0;
      bit_sel <= 2'b0;
      out_data <= 8'b0;
    end
    else begin
      case (load_sel)
        2'b01: input_a <= input_data;
        2'b10: input_b <= input_data;
        2'b11: begin
          opcode <= input_data[2:0];
          bit_sel <= input_data[4:3];
        end
        2'b00: out_data <= result;
      endcase
    end
  end

  adder add(
    .A(input_a),
    .B(input_b),
    .add_result(addr),
    .sub(sub),
    .D(D),
    .H(H),
    .O(O)
  );

  // Compute continuously; the clocked block below registers the result.
  always @(*) begin
    case (opcode)
      3'b000: result = 8'b0;
      3'b001, 3'b010: result = addr;
      3'b011: result = input_a & input_b;
      3'b100: result = input_a | input_b;
      3'b101: result = ~(input_a & input_b);
      3'b110: result = ~(input_a | input_b);
      3'b111: result = ~input_a;
      default: result = 8'b0;
    endcase
  end
endmodule
