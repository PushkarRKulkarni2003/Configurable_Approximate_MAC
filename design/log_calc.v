module log_calc (
    input  [7:0] data_in,
    output reg [2:0] trun
);

always @(*) begin
    casez(data_in)
        8'b1???????: trun = 3'd5;
        8'b01??????: trun = 3'd4;
        8'b001?????: trun = 3'd3;
        8'b0001????: trun = 3'd2;
        8'b00001???: trun = 3'd1;
        8'b000001??: trun = 3'd0;
        8'b0000001?: trun = 3'd0;
        8'b00000001: trun = 3'd0;
        default: begin
            trun  = 3'd0;
        end
    endcase
end
endmodule
