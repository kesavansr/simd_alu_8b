`timescale 1ns/1ps

module tb_alu;
  reg clk;
  reg rst;
  reg [1:0] load_sel;
  reg [7:0] input_data;
  wire [7:0] out_data;


  alu uut(.clk(clk), .rst(rst),
          .load_sel(load_sel), .input_data(input_data),
          .out_data(out_data));



  initial
  begin
    clk = 0;
    rst = 1;
    forever #50 clk = ~clk;
  end

  initial
  begin
    $dumpfile ("runs/RUN/results/prelay_sim/simd_out.vcd");
    $dumpvars (0, tb_alu);
    //$monitor("%0t: load_sel=%2b | input_data=%8b | out_data=%8b | opcode = %3b | bit_sel= %2b",$time, load_sel, input_data, out_data, uut.opcode, uut.bit_sel);
    
    @(posedge clk); rst = 0; load_sel = 2'b01; input_data = 8'b01010111;
    #1; $display("time: %2t | load_sel = %2b | input_a = %8b",$time, load_sel, uut.input_a);
    
    @(posedge clk); load_sel = 2'b10; input_data = 8'b01110110;
    #1; $display("time: %2t | load_sel = %2b | input_b = %8b",$time, load_sel, uut.input_b);
    
    @(posedge clk); load_sel = 2'b11; input_data = 8'b00010010; // opcode 001(ADD), D mode
    #1; $display("time: %2t | load_sel = %2b | opcode = %3b | bit_sel = %2b",$time, load_sel, uut.opcode, uut.bit_sel);
    
    @(posedge clk); load_sel = 2'b00;
    #1; $display("time: %2t | add = %8b | out_data = %8b",$time, uut.addr, out_data);
    /* @(posedge clk); load_sel = 2'b11; input_data = 8'b00001001; // opcode 001, D mode
    @(posedge clk); load_sel = 2'b00; */
    

  #500 $finish;
  end
endmodule
