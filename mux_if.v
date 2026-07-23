module mux_if( a, b, s, out);
  
  input a, b, s;
  output reg out;
  
  always @(*) begin
    if(s) out = b;
    else  out = a;
  end

endmodule
