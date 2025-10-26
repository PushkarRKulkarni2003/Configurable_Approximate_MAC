module multiplier_tb#(parameter N=8);
    reg  [7:0] A, B;
    wire [15:0] Y;
    multiplier dut (.A(A),.B(B),.Y(Y));

    initial begin
    $dumpfile("multiplier.vcd");
    $dumpvars(0,multiplier_tb);
    end


    initial begin
        A = 8'd0; B = 8'd0; #10;
        A = 8'd5; B = 8'd9; #10;
        A = 8'd15; B = 8'd15; #10;
        A = 8'd100; B = 8'd25; #10;
        A = 8'd255; B = 8'd255; #10;
        $finish;
    end

endmodule
