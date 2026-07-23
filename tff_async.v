module tff_async(clk, t, q, rst);
  input clk, t, rst;
  output reg  q;
  
  always @(posedge clk or posedge rst)
  begin 
    if(rst)
      q <= 1'b0;
    else if (t)
      q <= ~q;
  end
endmodule
    
