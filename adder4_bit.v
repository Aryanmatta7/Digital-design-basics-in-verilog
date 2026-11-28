`include "ripple_carry_adder2bit.v"

module adder4_bit (A, B, Cout, Sum, Cin);
input  [3:0] A, B;
input  Cin;
output [3:0] Sum;
output Cout;

wire [3:1] C;

ripple_carry_adder2bit R1 (A[0], B[0], C[1], Sum[0], 1'b0);
ripple_carry_adder2bit R2 (A[1], B[1], C[2], Sum[1], C[1]);
ripple_carry_adder2bit R3 (A[2], B[2], C[3], Sum[2], C[2]);
ripple_carry_adder2bit R4 (A[3], B[3], Cout, Sum[3], C[3]);

endmodule