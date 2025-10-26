module masker_tb#(parameter N=8);
reg [2*N-1:0] A;
wire [2*N-1:0]Y;

masker dut(A,Y);

initial begin
    $dumpfile("masker.vcd");
    $dumpvars(0,masker_tb);
end

initial begin
    A=16'b1011_1111_1111_1111; #20;
    A=16'b1011_1111_1001_1111; #20;
    $finish;   

end

endmodule
