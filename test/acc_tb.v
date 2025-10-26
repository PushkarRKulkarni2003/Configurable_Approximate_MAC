module acc_tb#(parameter N=8);
reg clk,rst;
reg [2*N-1:0]A;
wire [2*N-1:0]Y;

acc dut(clk,rst,A,Y);
always begin
#5 clk=~clk;
end

initial begin
    $dumpfile("acc.vcd");
    $dumpvars(0,acc_tb);
end

initial begin
clk=1'b0; rst=1'b0; A=16'd255; #10;
rst=1'b1; A=16'd255; #10;
A=16'd25; #10;
A=16'd2; #10;
A=16'd5; #10;
A=16'd100; #10;
$finish;

end

endmodule
