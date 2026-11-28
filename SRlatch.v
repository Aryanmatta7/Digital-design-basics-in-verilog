module simple_SR_Latch (S, R, Q, Qbar);
   input S, R;
   output Q, Qbar;

   nand G1 (Q, R, Qbar), G2 (Qbar, S, Q);

endmodule