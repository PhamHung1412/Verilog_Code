module counter_8bit (clk, en, out, rst);
  input clk, en, rst;
  output reg [7:0] out;
  
  always @(posedge clk or posedge rst)
  begin 
    if(rst)
      out <= 8'b0;
    else if(en) 
      out <= out + 1;
  end
endmodule