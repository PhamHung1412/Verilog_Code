module tff_sync(clk, t, q, rst);
  input clk, t, rst;
  output reg  q;
  
  always @(posedge clk)
  begin 
    if(rst)
      q <= 1'b0;
    else if (t)
      q <= ~q;
  end
endmodule
    

