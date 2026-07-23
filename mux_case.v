module mux_case( a, b, s, out);
  
  input a, b, s;
  output reg out;
  
  always @(*) begin
    case(s)
    1'b0: out = a;
    1'b1: out = b;
    default: out = 1'b0; 
    endcase
  end

endmodule
