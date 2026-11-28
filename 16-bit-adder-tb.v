`timescale 1ns/1ns

module alutest;

reg  [15:0] X, Y;
wire [15:0] Z;

wire Zero, Carry, Sign, Parity, Overflow;

adder16_bit dut (X, Y, Z, Zero, Carry, Sign, Parity, Overflow);

initial 
   begin

    $dumpfile("adder16_bit.vcd");
    $dumpvars(0, alutest);
    $monitor($time, "X=%h, Y=%h, Z=%h, Zero=%b, Carry=%b, Sign=%b, Parity=%b, Overflow=%b", X, Y, Z, Zero, Carry, Sign, Parity, Overflow);

    #5 X = 16'h8fff; Y = 16'h8000;
    #5 X = 16'hfffe; Y = 16'h0002;
    #5 X = 16'hAAAA; Y = 16'h5555;

    #5 $finish;

   end

endmodule