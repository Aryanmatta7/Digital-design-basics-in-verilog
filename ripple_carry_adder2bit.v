module ripple_carry_adder2bit (A, B, Cout, Sum, Cin);

input A, B;
input Cin;
output Cout;
output Sum;

assign {Cout, Sum} = A + B + Cin;

endmodule