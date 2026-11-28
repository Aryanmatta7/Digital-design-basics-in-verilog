module mux2to1 (in, sel, out);

  input [1:0] in;
  input  sel;
  output out;
  wire t0, t1, t2;

  not G1 (t0, sel);
  and G2 (t1, in[0], t0);
  and G3 (t2, in[1], sel);
  
  or G4  (out, t1, t2);
    
endmodule