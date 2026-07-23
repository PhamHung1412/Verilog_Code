module lfsr_updown (clk, en, mode, out, rst);
  input clk, en, mode, rst;
  output reg [7:0] out;
  
  wire linear_fb1, linear_fb2; 
  
  assign linear_fb1 = (out[7] ^ out[5] ^ out[4] ^ out[3]);
  assign linear_fb2 = (out[0] ^ out[2] ^ out[3] ^ out[4]);
  
  always @(posedge clk or posedge rst)
  begin 
    if(rst)
      out <= 8'b1;
    else if(en)
      begin
      if(mode)
        out <= {linear_fb2, out[7:1]};
      else
        out <= {out[6:0], linear_fb1};
      end
  end
endmodule