module lfsr (clk, en, out, rst);
  input clk, en, rst;
  output reg [7:0] out;
  
  wire linear_feedback; 
  
  assign linear_feedback = out[5] ^ out[2];
  
  always @(posedge clk or posedge rst)
  begin 
    if(rst)
      out <= 8'b1;
    else if(en) 
      out <= {out[6:0], linear_feedback};
  end
endmodule