module conf_app_mac#(parameter N=8)(
input [N-1:0]A,B,
input [1:0]mode,
input clk,rst,
output [2*N-1:0]W
);
wire [N-1:0]Ao,Bo;
wire [2*N-1:0]M, Y, X;
wire p_mode;

mode_sel m1(A,B,mode,Ao,Bo,p_mode);
multiplier m2(Ao,Bo,Y);
masker m3(Y,M);

assign X=p_mode?M:Y;
acc m4(clk,rst,X,W);

endmodule
