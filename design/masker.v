module masker#(parameter N=8)(
input [2*N-1:0] A,
output [2*N-1:0]Y);

wire [2:0]m_bits;
log_calc m1(N,m_bits);

wire [2*N-1:0] mask;
assign mask = ({(2*N){1'b1}}) << m_bits; // 1s with m_bits LSBs zero
assign Y = A & mask;

endmodule
