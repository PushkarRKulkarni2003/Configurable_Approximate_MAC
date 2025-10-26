module log_calc_tb;
    reg  [7:0] data_in;
    wire [2:0] trun;

    log_calc uut (
        .data_in(data_in),
        .trun(trun));

    initial begin
    $dumpfile("log_calc.vcd");
    $dumpvars(0,log_calc_tb);
    end

    initial begin
        $display("------ PRIORITY ENCODER TEST START ------");
        data_in = 8'd4; #10;
        data_in = 8'd8; #10;
        data_in = 8'd16; #10;  // multiple bits, highest = bit 2
        data_in = 8'd32; #10;  // bit 5 is highest
        data_in = 8'd64; #10;  // bit 6 is highest
        data_in = 8'd128; #10;  // bit 7 has top priority
        $display("------ PRIORITY ENCODER TEST END ------");
        $finish;
    end

endmodule