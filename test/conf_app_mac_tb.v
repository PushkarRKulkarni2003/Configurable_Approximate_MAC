module conf_app_mac_tb#(parameter N=8);
reg clk,rst;
reg [N-1:0]A,B;
reg [1:0]mode;
wire [2*N-1:0]W;

conf_app_mac dut(A,B,mode,clk,rst,W);

always begin
#5 clk=~clk;
end

initial begin
    $dumpfile("conf_app_mac.vcd");
    $dumpvars(0,conf_app_mac_tb);
end

initial begin
        clk=1'b0; rst=1'b0; #10;
        rst=1'b1; 
        A = 8'd10; B = 8'd10; mode=2'b00; #10;
        #150;
       // A = 16'd255; B = 16'd255; mode=2'b10; #10;
       // A = 16'd255; B = 16'd255; mode=2'b11; #10;
        $finish();
        end

endmodule
