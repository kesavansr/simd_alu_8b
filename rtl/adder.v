module adder(
    input [7:0] A,
    input [7:0] B,
    input sub,
    input D,
    input H,
    input O,
    output reg [7:0] add_result
);
    
    always @(*) begin
        add_result =  8'b0;
        if (D) begin
            // 8-bit operation (1 x 8-bit word)
            add_result = sub ? (A - B) : (A + B);
        end
        else if (H) begin
            // 2 x 4-bit packed SIMD operation
            add_result = sub ? { (A[7:4] - B[7:4]), (A[3:0] - B[3:0]) }
                             : { (A[7:4] + B[7:4]), (A[3:0] + B[3:0]) };
        end
        else if (O) begin
            // 4 x 2-bit packed SIMD operation
            add_result = sub ? { (A[7:6] - B[7:6]), (A[5:4] - B[5:4]), (A[3:2] - B[3:2]), (A[1:0] - B[1:0]) }
                             : { (A[7:6] + B[7:6]), (A[5:4] + B[5:4]), (A[3:2] + B[3:2]), (A[1:0] + B[1:0]) };
        end
        else begin
            // Default: 8-bit scalar operation
            add_result = sub ? (A - B) : (A + B);
        end

    end

endmodule