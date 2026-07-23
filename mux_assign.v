module mux_assign( a, b, s, out);
  
  input a, b, s;
  output wire out;
  
  assign out = (s) ? b : a;

endmodule