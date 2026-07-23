module clk_div2 (clk_in, en, rst, clk_out);
  input wire clk_in;
  input wire en;
  input rst;
  output reg clk_out;
  
  always @(posedge clk_in or posedge rst)
  begin 
    if(rst)
      clk_out <= 1'b0;
    else if(en)
      clk_out <= ~clk_out;
  end
  
/*
  tff_async U(
  .clk(clk_in),
  .t(en),
  .out(clk_out),
  .rst(rst)
  );
*/

endmodule
      