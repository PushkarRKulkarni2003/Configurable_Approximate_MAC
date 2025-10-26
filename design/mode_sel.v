module mode_sel#(parameter N = 8)(
input [N-1:0]A,B,
input [1:0]mode,
output reg [N-1:0]Ao,Bo,
output reg p_mode
);
 
always@(*)
begin
case(mode)
        2'b00:
            begin
            Ao=A;
            Bo=B;
            p_mode=0;
        end
    2'b01:
        begin
            Ao=A;
            Bo=B;
            p_mode=1;
        end
    2'b10:
        begin
            Ao={A[N-1:1],1'b0};
            Bo=B;
            p_mode=0;
        end
    2'b11:
        begin
            Ao={A[N-1:1],1'b0};
            Bo={B[N-1:1],1'b0};
            p_mode=0;
        end  
    default:
        begin
            Ao=A;
            Bo=B;
            p_mode=0;
        end
    endcase
end
endmodule
