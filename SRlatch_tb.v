`timescale 1ps/1ps

module SRlatchtest;

reg S, R;
wire Q, Qbar;

simple_SR_Latch dut (S, R, Q, Qbar);

initial 
   begin

    $dumpfile("SRlatch.vcd");
    $dumpvars(0, SRlatchtest);
    $monitor($time, "S=%b, R=%b, Q=%b, Qbar=%b", S, R, Q, Qbar);

       S = 1'b0; R = 1'b1;
    #5 S = 1'b1; R = 1'b1;
    #5 S = 1'b1; R = 1'b0;
    #5 S = 1'b1; R = 1'b1;
    #5 S = 1'b0; R = 1'b0;
    #5 S = 1'b1; R = 1'b1;
    $finish;

   end
endmodule