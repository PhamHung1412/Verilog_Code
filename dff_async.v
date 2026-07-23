module dff_async(clk, d, q, rst);
  input clk, d, rst;
  output reg  q;
  
  always @(posedge clk or posedge rst)
  begin 
    if(rst)
      q <= 1'b0;
    else
      q <= d;
  end
endmodule
    