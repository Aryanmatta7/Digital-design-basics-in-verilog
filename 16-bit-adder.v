`include "adder4_bit.v"

module adder16_bit (X, Y, Z, Zero, Carry, Sign, Parity, Overflow);

  input  [15:0] X, Y;
  output [15:0] Z;
  output Zero, Carry, Sign, Parity, Overflow;

  wire [3:1] C;
 
  adder4_bit A1 (X[3:0],   Y[3:0],   C[1],  Z[3:0],   1'b0); 
  adder4_bit A2 (X[7:4],   Y[7:4],   C[2],  Z[7:4],   C[1]); 
  adder4_bit A3 (X[11:8],  Y[11:8],  C[3],  Z[11:8],  C[2]); 
  adder4_bit A4 (X[15:12], Y[15:12], Carry, Z[15:12], C[3]); 

  // assign {Carry, Z} = X + Y;
  assign Zero = ~|Z;
  assign Sign = Z[15];
  assign Parity = ~^Z;
  assign Overflow = (X[15] & Y[15] & ~Z[15]) | (~X[15] & ~Y[15]& Z[15]);

endmodule