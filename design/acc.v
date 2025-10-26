module acc#(parameter N=8)(
    input clk,rst,      
    input [2*N-1:0]A, 
    output reg [2*N-1:0]Y
);
    always @(posedge clk) begin
        if (~rst)
            Y<={2*N{1'b0}};
        else
            Y<=Y+A;
    end
endmodule