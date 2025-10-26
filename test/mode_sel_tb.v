module mode_sel_tb#(parameter N = 8);
 
  reg  [N-1:0] A, B;
  reg  [1:0]   mode;
  wire [N-1:0] Ao, Bo;
  wire         p_mode;

  // DUT
  mode_sel #(.N(N)) dut (
    .A(A),
    .B(B),
    .mode(mode),
    .Ao(Ao),
    .Bo(Bo),
    .p_mode(p_mode)
  );


  initial begin
    $dumpfile("mode_sel.vcd");
    $dumpvars(0,mode_sel_tb);
  end

  initial begin
    
    // Test Mode 00 (Exact)
    A = 8'b1001_0111; B = 8'b0011_1101; mode = 2'b00; #10;

    // Test Mode 01 (Safe Approx: P0 Forced Later)
    mode = 2'b01; #10;

    // Test Mode 10 (Mask A LSB)
    mode = 2'b10; #10;

    // Test Mode 11 (Mask Both LSBs)
    mode = 2'b11; #10;

    $finish;
  end

endmodule
